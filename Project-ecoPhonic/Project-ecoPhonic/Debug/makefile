################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

-include ../makefile.init

RM := rm -rf

# All of the sources participating in the build are defined here
-include sources.mk
-include X-CUBE-AI/App/subdir.mk
-include Drivers/Utilities/Log/subdir.mk
-include Drivers/Utilities/Fonts/subdir.mk
-include Drivers/Utilities/Components/wm8994/subdir.mk
-include Drivers/Utilities/Components/ts3510/subdir.mk
-include Drivers/Utilities/Components/stmpe811/subdir.mk
-include Drivers/Utilities/Components/stmpe1600/subdir.mk
-include Drivers/Utilities/Components/st7789h2/subdir.mk
-include Drivers/Utilities/Components/st7735/subdir.mk
-include Drivers/Utilities/Components/s5k5cag/subdir.mk
-include Drivers/Utilities/Components/ov5640/subdir.mk
-include Drivers/Utilities/Components/ov2640/subdir.mk
-include Drivers/Utilities/Components/otm8009a/subdir.mk
-include Drivers/Utilities/Components/nt35510/subdir.mk
-include Drivers/Utilities/Components/mfxstm32l152/subdir.mk
-include Drivers/Utilities/Components/lsm303dlhc/subdir.mk
-include Drivers/Utilities/Components/lsm303agr/subdir.mk
-include Drivers/Utilities/Components/ls016b8uy/subdir.mk
-include Drivers/Utilities/Components/lis3dsh/subdir.mk
-include Drivers/Utilities/Components/lis302dl/subdir.mk
-include Drivers/Utilities/Components/lan8742/subdir.mk
-include Drivers/Utilities/Components/l3gd20/subdir.mk
-include Drivers/Utilities/Components/ili9341/subdir.mk
-include Drivers/Utilities/Components/ili9325/subdir.mk
-include Drivers/Utilities/Components/i3g4250d/subdir.mk
-include Drivers/Utilities/Components/ft6x06/subdir.mk
-include Drivers/Utilities/Components/ft3x67/subdir.mk
-include Drivers/Utilities/Components/exc7200/subdir.mk
-include Drivers/Utilities/Components/dp83848/subdir.mk
-include Drivers/Utilities/Components/cs43l22/subdir.mk
-include Drivers/STM32F4xx_HAL_Driver/Src/subdir.mk
-include Drivers/CMSIS/DSP/Source/TransformFunctions/subdir.mk
-include Drivers/CMSIS/DSP/Source/FilteringFunctions/subdir.mk
-include Drivers/CMSIS/DSP/Source/FastMathFunctions/subdir.mk
-include Drivers/CMSIS/DSP/Source/CommonTables/subdir.mk
-include Drivers/CMSIS/DSP/Source/BasicMathFunctions/subdir.mk
-include Drivers/BSP/STM32F413H-Discovery/_htmresc/subdir.mk
-include Drivers/BSP/STM32F413H-Discovery/subdir.mk
-include Core/Startup/subdir.mk
-include Core/Src/subdir.mk
-include objects.mk

ifneq ($(MAKECMDGOALS),clean)
ifneq ($(strip $(S_DEPS)),)
-include $(S_DEPS)
endif
ifneq ($(strip $(S_UPPER_DEPS)),)
-include $(S_UPPER_DEPS)
endif
ifneq ($(strip $(C_DEPS)),)
-include $(C_DEPS)
endif
endif

-include ../makefile.defs

OPTIONAL_TOOL_DEPS := \
$(wildcard ../makefile.defs) \
$(wildcard ../makefile.init) \
$(wildcard ../makefile.targets) \


BUILD_ARTIFACT_NAME := Project-ecoPhonic
BUILD_ARTIFACT_EXTENSION := elf
BUILD_ARTIFACT_PREFIX :=
BUILD_ARTIFACT := $(BUILD_ARTIFACT_PREFIX)$(BUILD_ARTIFACT_NAME)$(if $(BUILD_ARTIFACT_EXTENSION),.$(BUILD_ARTIFACT_EXTENSION),)

# Add inputs and outputs from these tool invocations to the build variables 
EXECUTABLES += \
Project-ecoPhonic.elf \

MAP_FILES += \
Project-ecoPhonic.map \

SIZE_OUTPUT += \
default.size.stdout \

OBJDUMP_LIST += \
Project-ecoPhonic.list \


# All Target
all: main-build

# Main-build Target
main-build: Project-ecoPhonic.elf secondary-outputs

# Tool invocations
Project-ecoPhonic.elf Project-ecoPhonic.map: $(OBJS) $(USER_OBJS) C:\Github\These\Code\Embedded_Script\Project-EcoPhonic\Project-ecoPhonic\Project-ecoPhonic\STM32F413ZHTX_FLASH.ld makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-gcc -o "Project-ecoPhonic.elf" @"objects.list" $(USER_OBJS) $(LIBS) -mcpu=cortex-m4 -T"C:\Github\These\Code\Embedded_Script\Project-EcoPhonic\Project-ecoPhonic\Project-ecoPhonic\STM32F413ZHTX_FLASH.ld" --specs=nosys.specs -Wl,-Map="Project-ecoPhonic.map" -Wl,--gc-sections -static -L../Middlewares/ST/AI/Lib --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -u _printf_float -Wl,--start-group -lc -lm -Wl,--end-group
	@echo 'Finished building target: $@'
	@echo ' '

default.size.stdout: $(EXECUTABLES) makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-size  $(EXECUTABLES)
	@echo 'Finished building: $@'
	@echo ' '

Project-ecoPhonic.list: $(EXECUTABLES) makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-objdump -h -S $(EXECUTABLES) > "Project-ecoPhonic.list"
	@echo 'Finished building: $@'
	@echo ' '

# Other Targets
clean:
	-$(RM) Project-ecoPhonic.elf Project-ecoPhonic.list Project-ecoPhonic.map default.size.stdout
	-@echo ' '

secondary-outputs: $(SIZE_OUTPUT) $(OBJDUMP_LIST)

fail-specified-linker-script-missing:
	@echo 'Error: Cannot find the specified linker script. Check the linker settings in the build configuration.'
	@exit 2

warn-no-linker-script-specified:
	@echo 'Warning: No linker script specified. Check the linker settings in the build configuration.'

.PHONY: all clean dependents main-build fail-specified-linker-script-missing warn-no-linker-script-specified

-include ../makefile.targets
