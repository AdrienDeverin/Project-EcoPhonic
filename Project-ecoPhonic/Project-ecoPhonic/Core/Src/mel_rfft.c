//#include "mel_rfft.h"
//#include "arm_math.h"
//#include "arm_const_structs.h"
//#include "arm_common_tables.h"
//#include <math.h>
//#include <string.h>
//
//// Déclaration concrète ici pour éviter d'exposer la struct dans le .h
//static arm_rfft_fast_instance_f32 RFFT_S;
//
//// ---------- outils ----------
//#ifndef M_PIf
//#define M_PIf 3.14159265358979323846f
//#endif
//
//static float hz_to_mel(float f) { return 2595.0f * log10f(1.0f + f / 700.0f); }
//static float mel_to_hz(float m) { return 700.0f * (powf(10.0f, m / 2595.0f) - 1.0f); }
//
//static void make_hann(float* w, int N) {
//  for (int n = 0; n < N; ++n) {
//    // fenêtre Hann périodique (comme en STFT)
//    w[n] = 0.5f - 0.5f * arm_cos_f32(2.0f * M_PIf * (float)n / (float)N);
//  }
//}
//
//static uint16_t clamp_u16(int v, uint16_t lo, uint16_t hi) {
//  if (v < (int)lo) return lo;
//  if (v > (int)hi) return hi;
//  return (uint16_t)v;
//}
//
//static void build_mel_triangles_sparse(MelRfftCtx* ctx) {
//  const uint16_t K = ctx->nfft_half;   // 257
//  const float fs = ctx->fs;
//  const uint16_t N = ctx->fft_size;    // 512
//  const int M = ctx->n_mel;
//
//  float mmin = hz_to_mel(ctx->fmin_hz);
//  float mmax = hz_to_mel(ctx->fmax_hz);
//  float mel_step = (mmax - mmin) / (float)(M + 1);
//
//  for (int m = 0; m < M; ++m) {
//    float mL = mmin + (float)(m + 0) * mel_step;
//    float mC = mmin + (float)(m + 1) * mel_step;
//    float mR = mmin + (float)(m + 2) * mel_step;
//
//    float fL = mel_to_hz(mL);
//    float fC = mel_to_hz(mC);
//    float fR = mel_to_hz(mR);
//
//    int kL_i = (int)floorf((fL * N) / fs + 0.5f);
//    int kC_i = (int)floorf((fC * N) / fs + 0.5f);
//    int kR_i = (int)floorf((fR * N) / fs + 0.5f);
//
//    uint16_t kL = clamp_u16(kL_i, 0, K - 1);
//    uint16_t kC = clamp_u16(kC_i, 0, K - 1);
//    uint16_t kR = clamp_u16(kR_i, 0, K - 1);
//
//    // Assurer l’ordre strict kL < kC < kR
//    if (kL >= kC) kL = (kC > 0) ? (uint16_t)(kC - 1) : 0;
//    if (kC <= kL) kC = (kL + 1 < K) ? (uint16_t)(kL + 1) : (uint16_t)(kL + 1);
//    if (kR <= kC) kR = (kC + 1 < K) ? (uint16_t)(kC + 1) : (uint16_t)(kC + 1);
//    if (kR >= K)  kR = (uint16_t)(K - 1);
//
//    ctx->tri_left[m]   = kL;
//    ctx->tri_center[m] = kC;
//    ctx->tri_right[m]  = kR;
//  }
//}
//
//
//void melrfft_init(MelRfftCtx* ctx, float fs, uint16_t fft_size,
//                  uint16_t n_mel, float fmin_hz, float fmax_hz)
//{
//  memset(ctx, 0, sizeof(*ctx));
//  ctx->fs = fs;
//  ctx->fft_size = fft_size;
//  ctx->nfft_half = (fft_size / 2) + 1;
//  ctx->n_mel = n_mel;
//  ctx->fmin_hz = fmin_hz;
//  ctx->fmax_hz = fmax_hz;
//
//  make_hann(ctx->hann, fft_size);
//  build_mel_triangles_sparse(ctx);
//
//  // Init RFFT rapide CMSIS
//  arm_rfft_fast_init_f32(&RFFT_S, fft_size);
//  ctx->rfft_inst_ptr = &RFFT_S;
//}
//
//// ATTENTION: mise en page de sortie arm_rfft_fast_f32 (N = FFT_SIZE):
//// out[0] = Re[0], out[1] = Re[N/2],
//// pour k = 1..N/2-1: out[2*k+0] = Re[k], out[2*k+1] = Im[k].
//void melrfft_compute(const MelRfftCtx* ctx, const float* x_time,
//                     float* mel_out, int log_mel)
//{
//  const uint16_t N = ctx->fft_size;     // 512
//  const uint16_t K = ctx->nfft_half;    // 257
//
//  // 1) Fenêtrage + copie dans buffer temp
//  static float time_buf[FFT_SIZE];
//  for (uint16_t n = 0; n < N; ++n) {
//    time_buf[n] = x_time[n] * ctx->hann[n];
//  }
//
//  // 2) RFFT rapide
//  static float rfft_out[FFT_SIZE]; // longueur N
//  arm_rfft_fast_f32(ctx->rfft_inst_ptr, time_buf, rfft_out, 0 /*forward*/);
//
//  // 3) Puissance pour les bins réels 0..N/2
//  // DC (k=0) et Nyquist (k=N/2) sont réels
//  static float pwr[FFT_SIZE/2 + 1];
//  pwr[0]     = rfft_out[0] * rfft_out[0];
//  pwr[K-1]   = rfft_out[1] * rfft_out[1];
//  for (uint16_t k = 1; k <= (K - 2); ++k) {
//    float re = rfft_out[2*k + 0];
//    float im = rfft_out[2*k + 1];
//    pwr[k] = re*re + im*im;
//  }
//
//  // 4) Projection sur triangles Mel (sans matrice dense)
//  for (uint16_t m = 0; m < ctx->n_mel; ++m) {
//    uint16_t kL = ctx->tri_left[m];
//    uint16_t kC = ctx->tri_center[m];
//    uint16_t kR = ctx->tri_right[m];
//
//    float acc = 0.0f;
//
//    // montée: kL..kC
//    float denomL = (float)(kC - kL);
//    if (denomL < 1.0f) denomL = 1.0f;
//    for (uint16_t k = kL; k <= kC && k < K; ++k) {
//      float w = (k <= kL) ? 0.0f : ((float)(k - kL) / denomL);
//      acc += pwr[k] * w;
//    }
//
//    // descente: kC..kR
//    float denomR = (float)(kR - kC);
//    if (denomR < 1.0f) denomR = 1.0f;
//    for (uint16_t k = (uint16_t)(kC+1); k <= kR && k < K; ++k) {
//      float w = ((float)(kR - k)) / denomR;
//      acc += pwr[k] * w;
//    }
//
//    mel_out[m] = log_mel ? log10f(acc + 1e-10f) : acc;
//  }
//}
