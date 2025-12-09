################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/Utilities/Components/ls016b8uy/ls016b8uy.c 

OBJS += \
./Drivers/Utilities/Components/ls016b8uy/ls016b8uy.o 

C_DEPS += \
./Drivers/Utilities/Components/ls016b8uy/ls016b8uy.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/Utilities/Components/ls016b8uy/%.o Drivers/Utilities/Components/ls016b8uy/%.su Drivers/Utilities/Components/ls016b8uy/%.cyclo: ../Drivers/Utilities/Components/ls016b8uy/%.c Drivers/Utilities/Components/ls016b8uy/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DARM_MATH_CM4 -DUSE_HAL_DRIVER -DSTM32F413xx -c -I../Core/Inc -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/Utilities/Log -I../Drivers/CMSIS/Include -I../Drivers/BSP/STM32F413H-Discovery -I../Drivers/CMSIS/DSP/Include -I../Drivers/BSP -I../Drivers/Utilities/Components/Common -I../Drivers/Utilities/Components -I../X-CUBE-AI -I../X-CUBE-AI/App -I../Middlewares/ST/AI/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-Utilities-2f-Components-2f-ls016b8uy

clean-Drivers-2f-Utilities-2f-Components-2f-ls016b8uy:
	-$(RM) ./Drivers/Utilities/Components/ls016b8uy/ls016b8uy.cyclo ./Drivers/Utilities/Components/ls016b8uy/ls016b8uy.d ./Drivers/Utilities/Components/ls016b8uy/ls016b8uy.o ./Drivers/Utilities/Components/ls016b8uy/ls016b8uy.su

.PHONY: clean-Drivers-2f-Utilities-2f-Components-2f-ls016b8uy

