
#include <math.h>
#include <string.h>
#include "arm_math.h"
#include "arm_const_structs.h"
#include "arm_common_tables.h"
#include "stm32f413h_discovery_lcd.h"
#include "mel_fft_adrien.h"
#include "audio_sample.h"
#include "main.h"

// ============================================================================
// Variables globales (statiques, privées à ce fichier)
// ============================================================================

static arm_rfft_fast_instance_f32 RFFT_S;
static MelRfftCtx g_ctx;
static int g_ctx_initialized = 0;
static float g_frame_pad[DEFAULT_FFT_SIZE]; // TAILLE MAX DU BUFFER FFT (contient l'échantillon audio pour fft)

// ============================================================================
// Fonctions utilitaires privées
// ============================================================================


// Conversion Mel <-> Hz (formule Slaney, par défaut dans librosa)
static inline float hz_to_mel(float hz) {
    return 2595.0f * log10f(1.0f + hz / 700.0f);
}

static inline float mel_to_hz(float mel) {
    return 700.0f * (powf(10.0f, mel / 2595.0f) - 1.0f);
}

static inline uint16_t clamp_u16(int val, int vmin, int vmax) {
    if (val < vmin) return (uint16_t)vmin;
    if (val > vmax) return (uint16_t)vmax;
    return (uint16_t)val;
}

// ============================================================================
// Fenêtre de Hann PÉRIODIQUE (fftbins=True dans librosa)
// ============================================================================
static void make_hann_periodic(float* hann_wind, uint16_t N) {
    // Fenêtre périodique: pour k=0..N-1, w[k] = 0.5 * (1 - cos(2*pi*k/N))
    // (librosa utilise scipy.signal.get_window avec fftbins=True)
    const float pi2_over_N = 2.0f * M_PI / (float)N;
    for (uint16_t k = 0; k < N; ++k) {
    	hann_wind[k] = 0.5f * (1.0f - arm_cos_f32(pi2_over_N * (float)k));
    }
}

// ============================================================================
// Construction des triangles Mel avec normalisation Slaney
// ============================================================================
static void build_mel_triangles_slaney(MelRfftCtx* ctx) {
    const uint16_t K = ctx->nfft_half;   // 257
    const float fs = ctx->fs;
    const uint16_t N = ctx->fft_size;    // 512
    const int M = ctx->n_mel;

    float mmin = hz_to_mel(ctx->fmin_hz);
    float mmax = hz_to_mel(ctx->fmax_hz);
    float mel_step = (mmax - mmin) / (float)(M + 1);

    // Calcul des fréquences Mel des M+2 points (bords des triangles)
    float mel_f[M + 2];
    for (int i = 0; i < M + 2; ++i) {
        mel_f[i] = mmin + (float)i * mel_step;
    }

    for (int m = 0; m < M; ++m) {
        float fL = mel_to_hz(mel_f[m]);
        float fC = mel_to_hz(mel_f[m + 1]);
        float fR = mel_to_hz(mel_f[m + 2]);

        // Indices FFT: k = floor(f * N / fs) sans arrondi
        // (librosa utilise les fréquences FFT exactes)
        int kL_i = (int)floorf((fL * N) / fs);
        int kC_i = (int)floorf((fC * N) / fs);
        int kR_i = (int)floorf((fR * N) / fs);

        uint16_t kL = clamp_u16(kL_i, 0, K - 1);
        uint16_t kC = clamp_u16(kC_i, 0, K - 1);
        uint16_t kR = clamp_u16(kR_i, 0, K - 1);

        // Assurer l'ordre strict kL < kC < kR
        if (kL >= kC) kL = (kC > 0) ? (uint16_t)(kC - 1) : 0;
        if (kC <= kL) kC = (kL + 1 < K) ? (uint16_t)(kL + 1) : (uint16_t)(kL + 1);
        if (kR <= kC) kR = (kC + 1 < K) ? (uint16_t)(kC + 1) : (uint16_t)(kC + 1);
        if (kR >= K)  kR = (uint16_t)(K - 1);

        ctx->tri_left[m]   = kL;
        ctx->tri_center[m] = kC;
        ctx->tri_right[m]  = kR;

        // Normalisation Slaney: 2.0 / (f_right - f_left)
        // Énergie approximativement constante par canal
        ctx->slaney_norm[m] = 2.0f / (fR - fL);
    }
}

// ============================================================================
// FONCTIONS PUBLIQUES
// ============================================================================

/**
 * @brief Initialisation du contexte Mel-RFFT
 * @param ctx Pointeur vers le contexte à initialiser
 * @param fs Fréquence d'échantillonnage (Hz)
 * @param fft_size Taille de la FFT (doit être une puissance de 2)
 * @param n_mel Nombre de bins Mel
 * @param fmin_hz Fréquence minimale (Hz)
 * @param fmax_hz Fréquence maximale (Hz)
 */
void melrfft_init(MelRfftCtx* ctx, float fs, uint16_t fft_size,
                  uint16_t n_mel, float fmin_hz, float fmax_hz)
{
    memset(ctx, 0, sizeof(*ctx));
    ctx->fs = fs;
    if (fft_size < DEFAULT_MAX_FFT_SIZE){
    	ctx->fft_size = fft_size;
    } else {
    	ctx->fft_size = DEFAULT_MAX_FFT_SIZE;
    }
    ctx->nfft_half = (fft_size / 2) + 1;
    ctx->n_mel = n_mel;
    ctx->fmin_hz = fmin_hz;
    ctx->fmax_hz = fmax_hz;

    // Fenêtre de Hann périodique (comme librosa avec fftbins=True)
    make_hann_periodic(ctx->hann, fft_size);

    // Triangles Mel avec normalisation Slaney
    build_mel_triangles_slaney(ctx);

    // Init RFFT rapide CMSIS
    arm_rfft_fast_init_f32(&RFFT_S, fft_size);
    ctx->rfft_inst_ptr = &RFFT_S;
}

/**
 * @brief Calcul du Mel-spectrogram pour une frame temporelle
 * @param ctx Contexte Mel-RFFT initialisé
 * @param x_time Signal temporel d'entrée (longueur = fft_size)
 * @param mel_out Sortie: bins Mel (longueur = n_mel)
 * @param log_mel Si 1, retourne log10(power), sinon power linéaire
 */
void melrfft_compute(const MelRfftCtx* ctx, const float* x_time,
                     float* mel_out, int log_mel)
{
    const uint16_t N = ctx->fft_size;     // taille réelle de la FFT
    const uint16_t K = ctx->nfft_half;    // N/2 + 1

    // Buffers statiques dimensionnés au maximum autorisé
    static float time_buf[DEFAULT_MAX_FFT_SIZE];
    static float rfft_out[DEFAULT_MAX_FFT_SIZE];
    static float pwr[(DEFAULT_MAX_FFT_SIZE / 2) + 1];

    // Fenêtrage Hann
    for (uint16_t n = 0; n < N; ++n) {
        time_buf[n] = x_time[n] * ctx->hann[n];
    }

    // RFFT rapide CMSIS
    arm_rfft_fast_f32(ctx->rfft_inst_ptr, time_buf, rfft_out, 0);

    // Puissance |X[k]|^2 pour k = 0..N/2 (packing CMSIS)
    pwr[0]   = rfft_out[0] * rfft_out[0];   // DC
    pwr[K-1] = rfft_out[1] * rfft_out[1];   // Nyquist

    for (uint16_t k = 1; k <= (K - 2); ++k) {
        float re = rfft_out[2U * k];
        float im = rfft_out[(2U * k) + 1U];
        pwr[k] = (re * re) + (im * im);
    }

    // Projection Mel (triangles + normalisation Slaney)
    const float epsilon = 1e-10f;

    for (uint16_t m = 0; m < ctx->n_mel; ++m) {
        uint16_t kL = ctx->tri_left[m];
        uint16_t kC = ctx->tri_center[m];
        uint16_t kR = ctx->tri_right[m];

        float acc = 0.0f;

        // Montée: kL -> kC
        float denomL = (float)(kC - kL);
        if (denomL <= 0.0f) denomL = 1.0f;
        for (uint16_t k = kL; (k <= kC) && (k < K); ++k) {
            float w = (k <= kL) ? 0.0f : ((float)(k - kL) / denomL);
            acc += pwr[k] * w;
        }

        // Descente: kC -> kR
        float denomR = (float)(kR - kC);
        if (denomR <= 0.0f) denomR = 1.0f;
        for (uint16_t k = (uint16_t)(kC + 1U); (k <= kR) && (k < K); ++k) {
            float w = (float)(kR - k) / denomR;
            acc += pwr[k] * w;
        }

        // Normalisation Slaney
        acc *= ctx->slaney_norm[m];

        // Sortie : power ou log10(power)
        mel_out[m] = log_mel ? log10f(acc + epsilon) : acc;
    }
}


/**
 * @brief Fonction wrapper pour calculer une frame FFT depuis un index du buffer audio
 * @param start_idx_buffer Index de départ dans audio_sample_data
 * @return Pointeur vers un tableau statique de MEL_BINS valeurs (log-power)
 */
float* do_fft(int start_idx_buffer)
{
    // Init lazy avec les valeurs par défaut
    if (!g_ctx_initialized) {
        melrfft_init(&g_ctx,
                     AUDIO_SAMPLE_RATE,
                     DEFAULT_FFT_SIZE,
                     DEFAULT_N_MELS,
                     0.0f, AUDIO_SAMPLE_RATE * 0.5f);
        g_ctx_initialized = 1;
    }

    const uint16_t N = g_ctx.fft_size;
    const uint16_t M = g_ctx.n_mel;

    static float mel_array[DEFAULT_MAX_N_MELS];
    if (M > DEFAULT_MAX_N_MELS) {
        return NULL;
    }

    // --- Buffer audio circulaire ---
    // On remet l'index dans [0..BUFFER_AUDIO_LENGTH-1]
    uint32_t start = ((uint32_t)start_idx_buffer) % BUFFER_AUDIO_LENGTH;

    // Nombre d'échantillons contigus disponibles jusqu'à la fin du buffer
    uint32_t contiguous = BUFFER_AUDIO_LENGTH - start;

    if (contiguous >= N) {
        // Lecture directe sans copie
        const float* ptr = &audio_sample_data[start];
        melrfft_compute(&g_ctx, ptr, mel_array, /*log_mel=*/1);
    } else {
        // Wrap: on copie la fin puis le début du buffer
        memcpy(g_frame_pad, &audio_sample_data[start], contiguous * sizeof(float));
        uint32_t remain = (uint32_t)N - contiguous;
        memcpy(&g_frame_pad[contiguous], &audio_sample_data[0], remain * sizeof(float));
        melrfft_compute(&g_ctx, g_frame_pad, mel_array, /*log_mel=*/1);
    }
    return mel_array;
}


/**
 * @brief Construction du log-mel spectrogram complet (aligné avec librosa)
 * @param start_idx Index de départ dans le buffer audio
 */
int build_logmel_spec( int start_idx,
		float duration,
		uint32_t fq_sampling,   /* nombre de frames par seconde (colones du spectrogramme) */
		uint16_t n_mels, int n_fft,
		float* out_spec   /* buffer d'au moins (frames_target * n_mels) floats */,
		uint32_t out_spec_len)
{

	BSP_LCD_SetBackColor(LCD_COLOR_WHITE);
	BSP_LCD_SetTextColor(LCD_COLOR_BLUE);
	BSP_LCD_DisplayStringAt(0, HEADBAND_HEIGHT + 20, (uint8_t *)"Loading test data...", CENTER_MODE);

    // Sécurité basique
    if (n_mels == 0 || fq_sampling == 0 || duration <= 0.0f) { return 0;}
    if (n_mels > DEFAULT_MAX_N_MELS) {return -1;}
    if ((uint16_t)n_fft > DEFAULT_MAX_FFT_SIZE) { return -2;}
    if ((n_fft & (n_fft - 1)) != 0) return -4; // (optionnel) n_fft puissance de 2

    // Hop (avancée en échantillons entre frames)
    int hop = (int)lrintf((float)AUDIO_SAMPLE_RATE / (float)fq_sampling);;
    if (hop < 1) hop = 1;
    const uint32_t frames_target = (uint32_t)lrintf(fq_sampling * duration);
    if (out_spec_len < frames_target * (uint32_t)n_mels) {
        return -5;  // Erreur : buffer trop petit
    }

    // Init (ou re-init) du contexte global si nécessaire
    if (!g_ctx_initialized ||
        g_ctx.fft_size != (uint16_t)n_fft ||
        g_ctx.n_mel   != n_mels ||
        fabsf(g_ctx.fs - (float)AUDIO_SAMPLE_RATE) > 0.5f)   // marge de sécu
    {
        melrfft_init(&g_ctx, (float)AUDIO_SAMPLE_RATE, (uint16_t)n_fft, n_mels, 0.0f, 0.5f * (float)AUDIO_SAMPLE_RATE);
        g_ctx_initialized = 1;
    }

    // Balayage des frames : do_fft() retourne déjà log10(power)
    float max_log = -120.0f; // très bas pour l'init

    for (uint32_t t = 0; t < frames_target; ++t) {
        int idx = start_idx + (int)(t * hop);

        // mel_log pointe sur un buffer statique interne rempli par do_fft()
        float* mel_log = do_fft(idx);
        if (!mel_log) {
            return -3;
        }

        // Copie immédiate dans out_spec et mise à jour du max
        float* row_out = &out_spec[t * n_mels];
        for (uint16_t m = 0; m < n_mels; ++m) {
            float v = mel_log[m];       // v = log10(power)
            row_out[m] = v;
            if (v > max_log) max_log = v;
        }
    }

    // 4) Conversion en dB relatifs: 10 * (log10(S) - log10(S_ref))
    //    Ici S_ref = max(S) donc on a 10 * (v - max_log)
    const float floor_db = -80.0f;

    for (uint32_t t = 0; t < frames_target; ++t) {
        float* row_out = &out_spec[t * n_mels];
        for (uint16_t m = 0; m < n_mels; ++m) {
            float db = 10.0f * (row_out[m] - max_log);
            row_out[m] = (db < floor_db) ? floor_db : db;
        }
    }

	BSP_LCD_SetTextColor(LCD_COLOR_GREEN);
	BSP_LCD_DisplayStringAt(0, HEADBAND_HEIGHT + 40, (uint8_t *)"Data loaded !", CENTER_MODE);

    return 0;
}

