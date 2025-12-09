################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/CMSIS/Lib/SupportFunctions/SupportFunctions.c \
../Drivers/CMSIS/Lib/SupportFunctions/SupportFunctionsF16.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f16.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_bitonic_sort_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_bubble_sort_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f16.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f64.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q15.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q31.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q7.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_float.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_q15.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f16.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f64.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q15.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q31.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q7.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_f16.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q15.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q31.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q7.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_heap_sort_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_insertion_sort_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_init_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_f16.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_float.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q31.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q7.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_float.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q15.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q7.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_float.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q15.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q31.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_quick_sort_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_selection_sort_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_sort_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_sort_init_f32.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f16.c \
../Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f32.c 

OBJS += \
./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctions.o \
./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctionsF16.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f16.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_bitonic_sort_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_bubble_sort_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f16.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f64.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q15.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q31.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q7.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_float.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_q15.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f16.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f64.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q15.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q31.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q7.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_f16.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q15.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q31.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q7.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_heap_sort_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_insertion_sort_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_init_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_f16.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_float.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q31.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q7.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_float.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q15.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q7.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_float.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q15.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q31.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_quick_sort_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_selection_sort_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_init_f32.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f16.o \
./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f32.o 

C_DEPS += \
./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctions.d \
./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctionsF16.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f16.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_bitonic_sort_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_bubble_sort_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f16.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f64.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q15.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q31.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q7.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_float.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_q15.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f16.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f64.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q15.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q31.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q7.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_f16.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q15.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q31.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q7.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_heap_sort_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_insertion_sort_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_init_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_f16.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_float.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q31.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q7.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_float.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q15.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q7.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_float.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q15.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q31.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_quick_sort_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_selection_sort_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_init_f32.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f16.d \
./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f32.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/CMSIS/Lib/SupportFunctions/%.o Drivers/CMSIS/Lib/SupportFunctions/%.su Drivers/CMSIS/Lib/SupportFunctions/%.cyclo: ../Drivers/CMSIS/Lib/SupportFunctions/%.c Drivers/CMSIS/Lib/SupportFunctions/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DARM_MATH_CM4 -DUSE_HAL_DRIVER -DSTM32F413xx -c -I../Core/Inc -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/Utilities/Log -I../Drivers/CMSIS/Include -I../Drivers/BSP/STM32F413H-Discovery -I../Drivers/BSP -I../Drivers/Utilities/Components/Common -I../Drivers/Utilities/Components -I../Middlewares/ST/AI/Inc -I../X-CUBE-AI/App -I../X-CUBE-AI -I../Drivers/CMSIS/DSP/Include -I../Drivers/CMSIS/DSP/ComputeLibrary/Include -I../Drivers/CMSIS/DSP/PrivateInclude -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-CMSIS-2f-Lib-2f-SupportFunctions

clean-Drivers-2f-CMSIS-2f-Lib-2f-SupportFunctions:
	-$(RM) ./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctions.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctions.d ./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctions.o ./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctions.su ./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctionsF16.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctionsF16.d ./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctionsF16.o ./Drivers/CMSIS/Lib/SupportFunctions/SupportFunctionsF16.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f16.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f16.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f16.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f16.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_barycenter_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_bitonic_sort_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_bitonic_sort_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_bitonic_sort_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_bitonic_sort_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_bubble_sort_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_bubble_sort_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_bubble_sort_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_bubble_sort_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f16.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f16.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f16.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f16.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f64.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f64.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f64.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_f64.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q15.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q15.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q15.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q15.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q31.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q31.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q31.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q31.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q7.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q7.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q7.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_copy_q7.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_float.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_float.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_float.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_float.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_q15.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_q15.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_q15.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_f16_to_q15.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f16.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f16.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f16.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f16.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f64.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f64.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f64.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_f64.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q15.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q15.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q15.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q15.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q31.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q31.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q31.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q31.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q7.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q7.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q7.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_fill_q7.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_f16.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_f16.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_f16.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_f16.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q15.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q15.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q15.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q15.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q31.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q31.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q31.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q31.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q7.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q7.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q7.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_float_to_q7.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_heap_sort_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_heap_sort_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_heap_sort_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_heap_sort_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_insertion_sort_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_insertion_sort_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_insertion_sort_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_insertion_sort_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_f32.d
	-$(RM) ./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_init_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_init_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_init_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_merge_sort_init_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_f16.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_f16.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_f16.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_f16.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_float.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_float.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_float.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_float.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q31.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q31.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q31.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q31.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q7.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q7.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q7.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_q15_to_q7.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_float.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_float.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_float.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_float.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q15.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q15.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q15.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q15.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q7.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q7.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q7.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_q31_to_q7.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_float.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_float.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_float.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_float.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q15.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q15.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q15.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q15.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q31.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q31.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q31.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_q7_to_q31.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_quick_sort_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_quick_sort_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_quick_sort_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_quick_sort_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_selection_sort_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_selection_sort_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_selection_sort_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_selection_sort_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_init_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_init_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_init_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_sort_init_f32.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f16.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f16.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f16.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f16.su ./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f32.cyclo ./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f32.d ./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f32.o ./Drivers/CMSIS/Lib/SupportFunctions/arm_weighted_sum_f32.su

.PHONY: clean-Drivers-2f-CMSIS-2f-Lib-2f-SupportFunctions

