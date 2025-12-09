//#pragma once
//#include <stdint.h>
//
//#ifndef FFT_SIZE
//#define FFT_SIZE 512
//#endif
//
//#ifndef SAMPLE_FS
//#define SAMPLE_FS 16000.0f
//#endif
//
//#define MEL_BINS 64
//
//#ifdef __cplusplus
//extern "C" {
//#endif
//
//typedef struct {
//  float fs;                  // Hz
//  uint16_t fft_size;         // 512
//  uint16_t nfft_half;        // fft_size/2 + 1 (=257)
//  uint16_t n_mel;            // 64
//  float fmin_hz;             // 0.0f
//  float fmax_hz;             // fs/2
//
//  // fenêtre Hann
//  float hann[FFT_SIZE];
//
//  // Triangles Mel stockés en format "sparse" (indices + rien d’autre)
//  // Pour chaque bande m, on mémorise indices des sommets (gauche, centre, droite)
//  uint16_t tri_left[MEL_BINS];
//  uint16_t tri_center[MEL_BINS];
//  uint16_t tri_right[MEL_BINS];
//
//  // Contexte CMSIS RFFT
//  // (arm_rfft_fast_init_f32 remplit cette structure)
//  struct arm_rfft_fast_instance_f32 *rfft_inst_ptr; // fwd declaration via pointeur
//} MelRfftCtx;
//
//// Initialise (fenêtre + triangles Mel + RFFT)
//void melrfft_init(MelRfftCtx* ctx, float fs, uint16_t fft_size,
//                  uint16_t n_mel, float fmin_hz, float fmax_hz);
//
//// Calcule 64 Mel à partir d’un frame temps (512 floats).
//// Si log_mel != 0, applique log10(1e-10 + x).
//void melrfft_compute(const MelRfftCtx* ctx, const float* x_time,
//                     float* mel_out, int log_mel);
//
//#ifdef __cplusplus
//}
//#endif
