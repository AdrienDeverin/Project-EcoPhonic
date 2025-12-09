################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/CMSIS/Lib/SVMFunctions/SVMFunctions.c \
../Drivers/CMSIS/Lib/SVMFunctions/SVMFunctionsF16.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f16.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f32.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f16.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f32.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f16.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f32.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f16.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f32.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f16.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f32.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f16.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f32.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f16.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f32.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f16.c \
../Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f32.c 

OBJS += \
./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctions.o \
./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctionsF16.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f16.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f32.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f16.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f32.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f16.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f32.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f16.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f32.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f16.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f32.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f16.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f32.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f16.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f32.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f16.o \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f32.o 

C_DEPS += \
./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctions.d \
./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctionsF16.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f16.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f32.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f16.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f32.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f16.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f32.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f16.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f32.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f16.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f32.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f16.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f32.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f16.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f32.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f16.d \
./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f32.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/CMSIS/Lib/SVMFunctions/%.o Drivers/CMSIS/Lib/SVMFunctions/%.su Drivers/CMSIS/Lib/SVMFunctions/%.cyclo: ../Drivers/CMSIS/Lib/SVMFunctions/%.c Drivers/CMSIS/Lib/SVMFunctions/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DARM_MATH_CM4 -DUSE_HAL_DRIVER -DSTM32F413xx -c -I../Core/Inc -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/Utilities/Log -I../Drivers/CMSIS/Include -I../Drivers/BSP/STM32F413H-Discovery -I../Drivers/BSP -I../Drivers/Utilities/Components/Common -I../Drivers/Utilities/Components -I../Middlewares/ST/AI/Inc -I../X-CUBE-AI/App -I../X-CUBE-AI -I../Drivers/CMSIS/DSP/Include -I../Drivers/CMSIS/DSP/ComputeLibrary/Include -I../Drivers/CMSIS/DSP/PrivateInclude -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-CMSIS-2f-Lib-2f-SVMFunctions

clean-Drivers-2f-CMSIS-2f-Lib-2f-SVMFunctions:
	-$(RM) ./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctions.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctions.d ./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctions.o ./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctions.su ./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctionsF16.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctionsF16.d ./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctionsF16.o ./Drivers/CMSIS/Lib/SVMFunctions/SVMFunctionsF16.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f16.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f16.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f16.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f16.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f32.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f32.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f32.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_init_f32.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f16.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f16.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f16.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f16.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f32.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f32.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f32.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_linear_predict_f32.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f16.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f16.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f16.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f16.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f32.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f32.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f32.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_init_f32.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f16.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f16.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f16.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f16.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f32.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f32.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f32.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_polynomial_predict_f32.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f16.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f16.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f16.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f16.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f32.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f32.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f32.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_init_f32.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f16.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f16.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f16.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f16.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f32.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f32.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f32.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_rbf_predict_f32.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f16.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f16.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f16.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f16.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f32.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f32.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f32.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_init_f32.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f16.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f16.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f16.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f16.su ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f32.cyclo ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f32.d ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f32.o ./Drivers/CMSIS/Lib/SVMFunctions/arm_svm_sigmoid_predict_f32.su

.PHONY: clean-Drivers-2f-CMSIS-2f-Lib-2f-SVMFunctions

