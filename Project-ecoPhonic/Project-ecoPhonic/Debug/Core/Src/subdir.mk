################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Core/Src/audio.c \
../Core/Src/audio_rec_dfsdm.c \
../Core/Src/audio_sample.c \
../Core/Src/lcd.c \
../Core/Src/log.c \
../Core/Src/main.c \
../Core/Src/mel_fft_adrien.c \
../Core/Src/mel_rfft.c \
../Core/Src/psram.c \
../Core/Src/qspi.c \
../Core/Src/sd.c \
../Core/Src/stm32f4xx_hal_msp.c \
../Core/Src/stm32f4xx_it.c \
../Core/Src/syscalls.c \
../Core/Src/sysmem.c \
../Core/Src/system_stm32f4xx.c \
../Core/Src/touchscreen.c \
../Core/Src/ts_calibration.c 

OBJS += \
./Core/Src/audio.o \
./Core/Src/audio_rec_dfsdm.o \
./Core/Src/audio_sample.o \
./Core/Src/lcd.o \
./Core/Src/log.o \
./Core/Src/main.o \
./Core/Src/mel_fft_adrien.o \
./Core/Src/mel_rfft.o \
./Core/Src/psram.o \
./Core/Src/qspi.o \
./Core/Src/sd.o \
./Core/Src/stm32f4xx_hal_msp.o \
./Core/Src/stm32f4xx_it.o \
./Core/Src/syscalls.o \
./Core/Src/sysmem.o \
./Core/Src/system_stm32f4xx.o \
./Core/Src/touchscreen.o \
./Core/Src/ts_calibration.o 

C_DEPS += \
./Core/Src/audio.d \
./Core/Src/audio_rec_dfsdm.d \
./Core/Src/audio_sample.d \
./Core/Src/lcd.d \
./Core/Src/log.d \
./Core/Src/main.d \
./Core/Src/mel_fft_adrien.d \
./Core/Src/mel_rfft.d \
./Core/Src/psram.d \
./Core/Src/qspi.d \
./Core/Src/sd.d \
./Core/Src/stm32f4xx_hal_msp.d \
./Core/Src/stm32f4xx_it.d \
./Core/Src/syscalls.d \
./Core/Src/sysmem.d \
./Core/Src/system_stm32f4xx.d \
./Core/Src/touchscreen.d \
./Core/Src/ts_calibration.d 


# Each subdirectory must supply rules for building sources it contributes
Core/Src/%.o Core/Src/%.su Core/Src/%.cyclo: ../Core/Src/%.c Core/Src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DARM_MATH_CM4 -DUSE_HAL_DRIVER -DSTM32F413xx -c -I../Core/Inc -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/Utilities/Log -I../Drivers/CMSIS/Include -I../Drivers/BSP/STM32F413H-Discovery -I../Drivers/CMSIS/DSP/Include -I../Drivers/BSP -I../Drivers/Utilities/Components/Common -I../Drivers/Utilities/Components -I../X-CUBE-AI -I../X-CUBE-AI/App -I../Middlewares/ST/AI/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Core-2f-Src

clean-Core-2f-Src:
	-$(RM) ./Core/Src/audio.cyclo ./Core/Src/audio.d ./Core/Src/audio.o ./Core/Src/audio.su ./Core/Src/audio_rec_dfsdm.cyclo ./Core/Src/audio_rec_dfsdm.d ./Core/Src/audio_rec_dfsdm.o ./Core/Src/audio_rec_dfsdm.su ./Core/Src/audio_sample.cyclo ./Core/Src/audio_sample.d ./Core/Src/audio_sample.o ./Core/Src/audio_sample.su ./Core/Src/lcd.cyclo ./Core/Src/lcd.d ./Core/Src/lcd.o ./Core/Src/lcd.su ./Core/Src/log.cyclo ./Core/Src/log.d ./Core/Src/log.o ./Core/Src/log.su ./Core/Src/main.cyclo ./Core/Src/main.d ./Core/Src/main.o ./Core/Src/main.su ./Core/Src/mel_fft_adrien.cyclo ./Core/Src/mel_fft_adrien.d ./Core/Src/mel_fft_adrien.o ./Core/Src/mel_fft_adrien.su ./Core/Src/mel_rfft.cyclo ./Core/Src/mel_rfft.d ./Core/Src/mel_rfft.o ./Core/Src/mel_rfft.su ./Core/Src/psram.cyclo ./Core/Src/psram.d ./Core/Src/psram.o ./Core/Src/psram.su ./Core/Src/qspi.cyclo ./Core/Src/qspi.d ./Core/Src/qspi.o ./Core/Src/qspi.su ./Core/Src/sd.cyclo ./Core/Src/sd.d ./Core/Src/sd.o ./Core/Src/sd.su ./Core/Src/stm32f4xx_hal_msp.cyclo ./Core/Src/stm32f4xx_hal_msp.d ./Core/Src/stm32f4xx_hal_msp.o ./Core/Src/stm32f4xx_hal_msp.su ./Core/Src/stm32f4xx_it.cyclo ./Core/Src/stm32f4xx_it.d ./Core/Src/stm32f4xx_it.o ./Core/Src/stm32f4xx_it.su ./Core/Src/syscalls.cyclo ./Core/Src/syscalls.d ./Core/Src/syscalls.o ./Core/Src/syscalls.su ./Core/Src/sysmem.cyclo ./Core/Src/sysmem.d ./Core/Src/sysmem.o ./Core/Src/sysmem.su ./Core/Src/system_stm32f4xx.cyclo ./Core/Src/system_stm32f4xx.d ./Core/Src/system_stm32f4xx.o ./Core/Src/system_stm32f4xx.su ./Core/Src/touchscreen.cyclo ./Core/Src/touchscreen.d ./Core/Src/touchscreen.o ./Core/Src/touchscreen.su ./Core/Src/ts_calibration.cyclo ./Core/Src/ts_calibration.d ./Core/Src/ts_calibration.o ./Core/Src/ts_calibration.su

.PHONY: clean-Core-2f-Src

