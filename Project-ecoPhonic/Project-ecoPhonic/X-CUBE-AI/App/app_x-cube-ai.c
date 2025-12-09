
/**
  ******************************************************************************
  * @file    app_x-cube-ai.c
  * @author  X-CUBE-AI C code generator
  * @brief   AI program body
  ******************************************************************************
  * @attention
  *
  * Copyright (c) 2025 STMicroelectronics.
  * All rights reserved.
  *
  * This software is licensed under terms that can be found in the LICENSE file
  * in the root directory of this software component.
  * If no LICENSE file comes with this software, it is provided AS-IS.
  *
  ******************************************************************************
  */

 /*
  * Description
  *   v1.0 - Minimum template to show how to use the Embedded Client API
  *          model. Only one input and one output is supported. All
  *          memory resources are allocated statically (AI_NETWORK_XX, defines
  *          are used).
  *          Re-target of the printf function is out-of-scope.
  *   v2.0 - add multiple IO and/or multiple heap support
  *
  *   For more information, see the embeded documentation:
  *
  *       [1] %X_CUBE_AI_DIR%/Documentation/index.html
  *
  *   X_CUBE_AI_DIR indicates the location where the X-CUBE-AI pack is installed
  *   typical : C:\Users\[user_name]\STM32Cube\Repository\STMicroelectronics\X-CUBE-AI\7.1.0
  */

#ifdef __cplusplus
 extern "C" {
#endif

/* Includes ------------------------------------------------------------------*/

#if defined ( __ICCARM__ )
#elif defined ( __CC_ARM ) || ( __GNUC__ )
#endif

/* System headers */
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
#include <inttypes.h>
#include <string.h>

#include "app_x-cube-ai.h"
#include "main.h"
#include "ai_datatypes_defines.h"
#include "ecophonic.h"
#include "ecophonic_data.h"

/* USER CODE BEGIN includes */
#include "fft_input_data.h"
#define INPUT_FLOAT_COUNT   (1*300*64)   // 19200
#define INPUT_BYTE_COUNT    (INPUT_FLOAT_COUNT * sizeof(float))

static const char* class_names[10] = {
     "TuMe",
     "CoCo",
     "CyCa",
     "AlAr",
     "CoPa",
     "CaCa",
     "FrCo",
     "HiRu",
     "LuMe",
     "ErRu"
};

/* USER CODE END includes */

/* IO buffers ----------------------------------------------------------------*/

#if !defined(AI_ECOPHONIC_INPUTS_IN_ACTIVATIONS)
AI_ALIGNED(4) ai_i8 data_in_1[AI_ECOPHONIC_IN_1_SIZE_BYTES];
ai_i8* data_ins[AI_ECOPHONIC_IN_NUM] = {
data_in_1
};
#else
ai_i8* data_ins[AI_ECOPHONIC_IN_NUM] = {
NULL
};
#endif

#if !defined(AI_ECOPHONIC_OUTPUTS_IN_ACTIVATIONS)
AI_ALIGNED(4) ai_i8 data_out_1[AI_ECOPHONIC_OUT_1_SIZE_BYTES];
ai_i8* data_outs[AI_ECOPHONIC_OUT_NUM] = {
data_out_1
};
#else
ai_i8* data_outs[AI_ECOPHONIC_OUT_NUM] = {
NULL
};
#endif

/* Activations buffers -------------------------------------------------------*/

AI_ALIGNED(32)
static uint8_t pool0[AI_ECOPHONIC_DATA_ACTIVATION_1_SIZE];

ai_handle data_activations0[] = {pool0};

/* AI objects ----------------------------------------------------------------*/

static ai_handle ecophonic = AI_HANDLE_NULL;

static ai_buffer* ai_input;
static ai_buffer* ai_output;

static void ai_log_err(const ai_error err, const char *fct)
{
  /* USER CODE BEGIN log */
  if (fct)
    printf("TEMPLATE - Error (%s) - type=0x%02x code=0x%02x\r\n", fct,
        err.type, err.code);
  else
    printf("TEMPLATE - Error - type=0x%02x code=0x%02x\r\n", err.type, err.code);

  do {} while (1);
  /* USER CODE END log */
}

static int ai_boostrap(ai_handle *act_addr)
{
  ai_error err;

  /* Create and initialize an instance of the model */
  err = ai_ecophonic_create_and_init(&ecophonic, act_addr, NULL);
  if (err.type != AI_ERROR_NONE) {
    ai_log_err(err, "ai_ecophonic_create_and_init");
    return -1;
  }

  ai_input = ai_ecophonic_inputs_get(ecophonic, NULL);
  ai_output = ai_ecophonic_outputs_get(ecophonic, NULL);

#if defined(AI_ECOPHONIC_INPUTS_IN_ACTIVATIONS)
  /*  In the case where "--allocate-inputs" option is used, memory buffer can be
   *  used from the activations buffer. This is not mandatory.
   */
  for (int idx=0; idx < AI_ECOPHONIC_IN_NUM; idx++) {
	data_ins[idx] = ai_input[idx].data;
  }
#else
  for (int idx=0; idx < AI_ECOPHONIC_IN_NUM; idx++) {
	  ai_input[idx].data = data_ins[idx];
  }
#endif

#if defined(AI_ECOPHONIC_OUTPUTS_IN_ACTIVATIONS)
  /*  In the case where "--allocate-outputs" option is used, memory buffer can be
   *  used from the activations buffer. This is no mandatory.
   */
  for (int idx=0; idx < AI_ECOPHONIC_OUT_NUM; idx++) {
	data_outs[idx] = ai_output[idx].data;
  }
#else
  for (int idx=0; idx < AI_ECOPHONIC_OUT_NUM; idx++) {
	ai_output[idx].data = data_outs[idx];
  }
#endif

  return 0;
}

static int ai_run(void)
{
  ai_i32 batch;

  batch = ai_ecophonic_run(ecophonic, ai_input, ai_output);
  if (batch != 1) {
    ai_log_err(ai_ecophonic_get_error(ecophonic),
        "ai_ecophonic_run");
    return -1;
  }

  return 0;
}



/* USER CODE BEGIN 2 */

uint32_t start_time;
uint32_t end_time;

int load_precomputed_data(ai_i8* data_ins[])
{
    if (!data_ins || !data_ins[0]) {
        return -1;   // sécurité si init non fait
    }

    const float* src_floats = &fft_input_data[0][0][0][0];

    // On copie 19200 floats = 76800 octets
    memcpy(data_ins[0], src_floats, AI_ECOPHONIC_IN_1_SIZE_BYTES);

    return 0;
}


void affichage_result(ai_i8* data_outs[], uint32_t start_time)
{
    // Récupérer le buffer de sortie (float)
    float* out = (float*)data_outs[0];

    // Trouver la classe avec la plus grande probabilité
    int best_idx = 0;
    float best_val = out[0];
    float current_value = 0;
    for (int i = 1; i < AI_ECOPHONIC_OUT_1_CHANNEL; i++) {
    	current_value = out[i];
    	if (out[i] > best_val) {
            best_val = out[i];
            best_idx = i;
        }
    }

    // Convertir probabilité -> pourcentage
    float percent = best_val * 100.0f;

    // Affichage LCD
    BSP_LCD_SetBackColor(LCD_COLOR_WHITE);

    // Ligne 1 : clocktime
    BSP_LCD_SetTextColor(LCD_COLOR_DARKGRAY);
    BSP_LCD_SetFont(&Font12);

    char line1[64];
    snprintf(line1, sizeof(line1), "Clock Time : %lu ms", start_time);
    BSP_LCD_DisplayStringAt(0, HEADBAND_HEIGHT + 90, (uint8_t*)line1, CENTER_MODE);

    // Ligne 2 : meilleure classe
    BSP_LCD_SetTextColor(LCD_COLOR_BLACK);
    BSP_LCD_SetFont(&Font16);

    char line2[64];
    snprintf(line2, sizeof(line2), "%s : %.2f %%", class_names[best_idx], percent);
    BSP_LCD_DisplayStringAt(0, HEADBAND_HEIGHT + 120, (uint8_t*)line2, CENTER_MODE);
}

//int acquire_and_process_data(ai_i8* data[])
//{
//  /* fill the inputs of the c-model
//  for (int idx=0; idx < AI_ECOPHONIC_IN_NUM; idx++ )
//  {
//      data[idx] = ....
//  }
//
//  */
//  return 0;
//}
//
//int post_process(ai_i8* data[])
//{
//  /* process the predictions
//  for (int idx=0; idx < AI_ECOPHONIC_OUT_NUM; idx++ )
//  {
//      data[idx] = ....
//  }
//
//  */
//  return 0;
//}

/* USER CODE END 2 */

/* Entry points --------------------------------------------------------------*/

void MX_X_CUBE_AI_Init(void)
{
    /* USER CODE BEGIN 5 */
  printf("\r\nTEMPLATE - initialization\r\n");

  ai_boostrap(data_activations0);
    /* USER CODE END 5 */
}

void MX_X_CUBE_AI_Process(void)
{
    /* USER CODE BEGIN 6 */
	int res = -1;

	// Mode 0 : Pre-computed data, 1: 3 seconds analysis , 2: Permanent analysis
	if (MODE == 0 && CheckForUserInput() > 0){

		// Clean the screen
		BSP_LCD_SetTextColor(LCD_COLOR_WHITE);
		BSP_LCD_FillRect(0, HEADBAND_HEIGHT, BSP_LCD_GetXSize(), BSP_LCD_GetYSize() - HEADBAND_HEIGHT);
		BSP_LCD_SetFont(&Font12);

		// Load the data to process
		start_time = HAL_GetTick();
		load_precomputed_data(data_ins);


//			float* out_spec = (float*)data_ins[0];
//			int filled = build_logmel_spec(/*start_idx=*/0,
//											/*duration =*/3.0f,
//											/*fq_sampling=*/100,
//											/*n_mel=*/64,
//											/*n_fft=*/512, out_spec, 300*64);

		end_time =  HAL_GetTick();

		// Run Inference
		BSP_LCD_SetBackColor(LCD_COLOR_WHITE);
		BSP_LCD_SetTextColor(LCD_COLOR_BLUE);
		BSP_LCD_DisplayStringAt(0, HEADBAND_HEIGHT + 60, (uint8_t *)"Running inference...", CENTER_MODE);

		start_time = HAL_GetTick();
		res = ai_run();

		if (res != 0){
			ai_error err = {AI_ERROR_INVALID_STATE, AI_ERROR_CODE_NETWORK};
			ai_log_err(err, "ai_run()");
		}

		else
		{
			affichage_result(data_outs, start_time);
		}
	}

	if (MODE == 1 && CheckForUserInput() > 0){
		BSP_LCD_SetBackColor(LCD_COLOR_WHITE);
		BSP_LCD_SetTextColor(LCD_COLOR_RED);
		BSP_LCD_SetFont(&Font24);
		BSP_LCD_DisplayStringAt(0, HEADBAND_HEIGHT + 60, (uint8_t *)"Mode 1 : TODO", CENTER_MODE);
	}

	if (MODE == 2 && CheckForUserInput() > 0){
		BSP_LCD_SetBackColor(LCD_COLOR_WHITE);
		BSP_LCD_SetTextColor(LCD_COLOR_RED);
		BSP_LCD_SetFont(&Font24);
		BSP_LCD_DisplayStringAt(0, HEADBAND_HEIGHT + 60, (uint8_t *)"Mode 2 : TODO", CENTER_MODE);
	}

    /* USER CODE END 6 */
}
#ifdef __cplusplus
}
#endif
