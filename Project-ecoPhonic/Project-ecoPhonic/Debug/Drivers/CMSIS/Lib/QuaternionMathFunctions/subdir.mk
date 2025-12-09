################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/CMSIS/Lib/QuaternionMathFunctions/QuaternionMathFunctions.c \
../Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion2rotation_f32.c \
../Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_conjugate_f32.c \
../Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_inverse_f32.c \
../Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_norm_f32.c \
../Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_normalize_f32.c \
../Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_f32.c \
../Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_single_f32.c \
../Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_rotation2quaternion_f32.c 

OBJS += \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/QuaternionMathFunctions.o \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion2rotation_f32.o \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_conjugate_f32.o \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_inverse_f32.o \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_norm_f32.o \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_normalize_f32.o \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_f32.o \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_single_f32.o \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_rotation2quaternion_f32.o 

C_DEPS += \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/QuaternionMathFunctions.d \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion2rotation_f32.d \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_conjugate_f32.d \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_inverse_f32.d \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_norm_f32.d \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_normalize_f32.d \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_f32.d \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_single_f32.d \
./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_rotation2quaternion_f32.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/CMSIS/Lib/QuaternionMathFunctions/%.o Drivers/CMSIS/Lib/QuaternionMathFunctions/%.su Drivers/CMSIS/Lib/QuaternionMathFunctions/%.cyclo: ../Drivers/CMSIS/Lib/QuaternionMathFunctions/%.c Drivers/CMSIS/Lib/QuaternionMathFunctions/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DARM_MATH_CM4 -DUSE_HAL_DRIVER -DSTM32F413xx -c -I../Core/Inc -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/Utilities/Log -I../Drivers/CMSIS/Include -I../Drivers/BSP/STM32F413H-Discovery -I../Drivers/BSP -I../Drivers/Utilities/Components/Common -I../Drivers/Utilities/Components -I../Middlewares/ST/AI/Inc -I../X-CUBE-AI/App -I../X-CUBE-AI -I../Drivers/CMSIS/DSP/Include -I../Drivers/CMSIS/DSP/ComputeLibrary/Include -I../Drivers/CMSIS/DSP/PrivateInclude -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-CMSIS-2f-Lib-2f-QuaternionMathFunctions

clean-Drivers-2f-CMSIS-2f-Lib-2f-QuaternionMathFunctions:
	-$(RM) ./Drivers/CMSIS/Lib/QuaternionMathFunctions/QuaternionMathFunctions.cyclo ./Drivers/CMSIS/Lib/QuaternionMathFunctions/QuaternionMathFunctions.d ./Drivers/CMSIS/Lib/QuaternionMathFunctions/QuaternionMathFunctions.o ./Drivers/CMSIS/Lib/QuaternionMathFunctions/QuaternionMathFunctions.su ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion2rotation_f32.cyclo ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion2rotation_f32.d ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion2rotation_f32.o ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion2rotation_f32.su ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_conjugate_f32.cyclo ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_conjugate_f32.d ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_conjugate_f32.o ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_conjugate_f32.su ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_inverse_f32.cyclo ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_inverse_f32.d ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_inverse_f32.o ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_inverse_f32.su ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_norm_f32.cyclo ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_norm_f32.d ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_norm_f32.o ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_norm_f32.su ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_normalize_f32.cyclo ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_normalize_f32.d ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_normalize_f32.o ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_normalize_f32.su ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_f32.cyclo ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_f32.d ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_f32.o ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_f32.su ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_single_f32.cyclo ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_single_f32.d ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_single_f32.o ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_quaternion_product_single_f32.su ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_rotation2quaternion_f32.cyclo ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_rotation2quaternion_f32.d ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_rotation2quaternion_f32.o ./Drivers/CMSIS/Lib/QuaternionMathFunctions/arm_rotation2quaternion_f32.su

.PHONY: clean-Drivers-2f-CMSIS-2f-Lib-2f-QuaternionMathFunctions

