#ifndef MEL_RFFT_H
#define MEL_RFFT_H

#include <stdint.h>
#include "arm_math.h"

#ifdef __cplusplus
extern "C" {
#endif

// Configuration
//#define FFT_SIZE 512
//#define MEL_BINS 64
//#define AUDIO_SAMPLE_RATE 36000
//#define AUDIO_SAMPLE_DURATION 3.0f
//#define AUDIO_SAMPLE_LENGTH 108000

#define DEFAULT_AUDIO_SAMPLE_DURATION  3.00f
#define DEFAULT_FFT_SIZE               512
#define DEFAULT_MAX_FFT_SIZE 		   1024
#define DEFAULT_N_MELS 				   64
#define DEFAULT_MAX_N_MELS			   64
/**
 * @brief Contexte pour le calcul du Mel-spectrogram
 *
 * Contient tous les paramètres et buffers nécessaires pour le calcul
 * du Mel-spectrogram aligné avec librosa (normalisation Slaney).
 */
typedef struct {
    float fs;
    uint16_t fft_size;
    uint16_t nfft_half;
    uint16_t n_mel;
    float fmin_hz;
    float fmax_hz;

    float hann[DEFAULT_MAX_FFT_SIZE];
    uint16_t tri_left[DEFAULT_MAX_N_MELS];
    uint16_t tri_center[DEFAULT_MAX_N_MELS];
    uint16_t tri_right[DEFAULT_MAX_N_MELS];
    float slaney_norm[DEFAULT_MAX_N_MELS];

    arm_rfft_fast_instance_f32* rfft_inst_ptr;
} MelRfftCtx;



/**
 * @brief Initialise le contexte Mel-RFFT
 *
 * Prépare tous les paramètres nécessaires pour le calcul du Mel-spectrogram :
 * - Fenêtre de Hann périodique (fftbins=True)
 * - Filtres triangulaires Mel avec normalisation Slaney
 * - Instance CMSIS-DSP pour la RFFT
 *
 * @param ctx Pointeur vers le contexte à initialiser
 * @param fs Fréquence d'échantillonnage en Hz (ex: 16000)
 * @param fft_size Taille de la FFT, doit être une puissance de 2 (ex: 512)
 * @param n_mel Nombre de bins Mel souhaités (ex: 64)
 * @param fmin_hz Fréquence minimale à analyser en Hz (ex: 0.0)
 * @param fmax_hz Fréquence maximale à analyser en Hz (ex: 8000.0)
 *
 * @note Cette fonction doit être appelée une fois avant tout appel à melrfft_compute
 */
void melrfft_init(MelRfftCtx* ctx, float fs, uint16_t fft_size,
                  uint16_t n_mel, float fmin_hz, float fmax_hz);


/**
 * @brief Calcule le Mel-spectrogram d'une frame temporelle
 *
 * Pipeline de traitement :
 * 1. Fenêtrage de Hann périodique
 * 2. RFFT (CMSIS-DSP arm_rfft_fast_f32)
 * 3. Calcul du spectre de puissance
 * 4. Projection sur les filtres Mel triangulaires
 * 5. Normalisation Slaney (énergie constante par canal)
 * 6. Conversion en log10 (optionnel)
 *
 * @param ctx Contexte Mel-RFFT initialisé
 * @param x_time Signal temporel d'entrée (longueur = ctx->fft_size)
 * @param mel_out Buffer de sortie pour les bins Mel (longueur = ctx->n_mel)
 * @param log_mel Si 1: retourne log10(power), si 0: retourne power linéaire
 *
 * @note x_time et mel_out ne doivent pas se chevaucher
 */
void melrfft_compute(const MelRfftCtx* ctx, const float* x_time,
                     float* mel_out, int log_mel);

/**
 * @brief Calcule une frame Mel depuis un index dans le buffer audio global
 *
 * Fonction wrapper pratique qui :
 * - Initialise automatiquement le contexte global au premier appel
 * - Gère le zero-padding en fin de signal
 * - Retourne directement les valeurs en log10(power)
 *
 * @param start_idx_buffer Index de départ dans audio_sample_data
 * @return Pointeur vers un tableau statique de MEL_BINS valeurs (log-power)
 *
 * @warning Le buffer retourné est statique et sera écrasé au prochain appel
 * @note Nécessite que audio_sample_data soit déclaré ailleurs dans le projet
 */
float* do_fft(int start_idx_buffer);

/**
 * @brief Construit un Mel-spectrogram complet sur N frames (= fq_sampling * duration)
 * @note Le plancher en dB est fixé à -80 dB
 */
int build_logmel_spec(int start_idx, float duration, uint32_t fq_sampling,
		uint16_t n_mels, int n_fft, float* out_spec, uint32_t out_spec_len);

#ifdef __cplusplus
}
#endif

#endif // MEL_RFFT_H
