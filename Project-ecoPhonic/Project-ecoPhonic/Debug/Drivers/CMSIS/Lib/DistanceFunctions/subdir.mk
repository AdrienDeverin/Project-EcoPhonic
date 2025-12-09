################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctions.c \
../Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctionsF16.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_boolean_distance.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f16.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f32.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f16.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f32.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f16.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f32.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f64.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f16.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f32.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f64.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f16.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f32.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f16.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f32.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f64.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_dice_distance.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f16.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f32.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f64.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_hamming_distance.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_jaccard_distance.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f16.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f32.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_kulsinski_distance.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f16.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f32.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_rogerstanimoto_distance.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_russellrao_distance.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalmichener_distance.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalsneath_distance.c \
../Drivers/CMSIS/Lib/DistanceFunctions/arm_yule_distance.c 

OBJS += \
./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctions.o \
./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctionsF16.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_boolean_distance.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f16.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f32.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f16.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f32.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f16.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f32.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f64.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f16.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f32.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f64.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f16.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f32.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f16.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f32.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f64.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_dice_distance.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f16.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f32.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f64.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_hamming_distance.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_jaccard_distance.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f16.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f32.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_kulsinski_distance.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f16.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f32.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_rogerstanimoto_distance.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_russellrao_distance.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalmichener_distance.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalsneath_distance.o \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_yule_distance.o 

C_DEPS += \
./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctions.d \
./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctionsF16.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_boolean_distance.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f16.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f32.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f16.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f32.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f16.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f32.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f64.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f16.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f32.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f64.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f16.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f32.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f16.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f32.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f64.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_dice_distance.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f16.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f32.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f64.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_hamming_distance.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_jaccard_distance.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f16.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f32.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_kulsinski_distance.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f16.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f32.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_rogerstanimoto_distance.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_russellrao_distance.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalmichener_distance.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalsneath_distance.d \
./Drivers/CMSIS/Lib/DistanceFunctions/arm_yule_distance.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/CMSIS/Lib/DistanceFunctions/%.o Drivers/CMSIS/Lib/DistanceFunctions/%.su Drivers/CMSIS/Lib/DistanceFunctions/%.cyclo: ../Drivers/CMSIS/Lib/DistanceFunctions/%.c Drivers/CMSIS/Lib/DistanceFunctions/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DARM_MATH_CM4 -DUSE_HAL_DRIVER -DSTM32F413xx -c -I../Core/Inc -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/Utilities/Log -I../Drivers/CMSIS/Include -I../Drivers/BSP/STM32F413H-Discovery -I../Drivers/BSP -I../Drivers/Utilities/Components/Common -I../Drivers/Utilities/Components -I../Middlewares/ST/AI/Inc -I../X-CUBE-AI/App -I../X-CUBE-AI -I../Drivers/CMSIS/DSP/Include -I../Drivers/CMSIS/DSP/ComputeLibrary/Include -I../Drivers/CMSIS/DSP/PrivateInclude -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-CMSIS-2f-Lib-2f-DistanceFunctions

clean-Drivers-2f-CMSIS-2f-Lib-2f-DistanceFunctions:
	-$(RM) ./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctions.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctions.d ./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctions.o ./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctions.su ./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctionsF16.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctionsF16.d ./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctionsF16.o ./Drivers/CMSIS/Lib/DistanceFunctions/DistanceFunctionsF16.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_boolean_distance.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_boolean_distance.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_boolean_distance.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_boolean_distance.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f16.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f16.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f16.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f16.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f32.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f32.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f32.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_braycurtis_distance_f32.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f16.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f16.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f16.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f16.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f32.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f32.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f32.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_canberra_distance_f32.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f16.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f16.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f16.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f16.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f32.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f32.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f32.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f32.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f64.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f64.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f64.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_chebyshev_distance_f64.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f16.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f16.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f16.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f16.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f32.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f32.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f32.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f32.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f64.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f64.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f64.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cityblock_distance_f64.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f16.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f16.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f16.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f16.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f32.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f32.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f32.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_correlation_distance_f32.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f16.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f16.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f16.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f16.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f32.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f32.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f32.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f32.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f64.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f64.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f64.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_cosine_distance_f64.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_dice_distance.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_dice_distance.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_dice_distance.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_dice_distance.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f16.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f16.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f16.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f16.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f32.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f32.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f32.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f32.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f64.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f64.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f64.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_euclidean_distance_f64.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_hamming_distance.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_hamming_distance.d
	-$(RM) ./Drivers/CMSIS/Lib/DistanceFunctions/arm_hamming_distance.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_hamming_distance.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jaccard_distance.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jaccard_distance.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jaccard_distance.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jaccard_distance.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f16.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f16.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f16.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f16.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f32.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f32.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f32.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_jensenshannon_distance_f32.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_kulsinski_distance.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_kulsinski_distance.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_kulsinski_distance.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_kulsinski_distance.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f16.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f16.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f16.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f16.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f32.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f32.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f32.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_minkowski_distance_f32.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_rogerstanimoto_distance.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_rogerstanimoto_distance.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_rogerstanimoto_distance.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_rogerstanimoto_distance.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_russellrao_distance.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_russellrao_distance.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_russellrao_distance.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_russellrao_distance.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalmichener_distance.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalmichener_distance.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalmichener_distance.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalmichener_distance.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalsneath_distance.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalsneath_distance.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalsneath_distance.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_sokalsneath_distance.su ./Drivers/CMSIS/Lib/DistanceFunctions/arm_yule_distance.cyclo ./Drivers/CMSIS/Lib/DistanceFunctions/arm_yule_distance.d ./Drivers/CMSIS/Lib/DistanceFunctions/arm_yule_distance.o ./Drivers/CMSIS/Lib/DistanceFunctions/arm_yule_distance.su

.PHONY: clean-Drivers-2f-CMSIS-2f-Lib-2f-DistanceFunctions

