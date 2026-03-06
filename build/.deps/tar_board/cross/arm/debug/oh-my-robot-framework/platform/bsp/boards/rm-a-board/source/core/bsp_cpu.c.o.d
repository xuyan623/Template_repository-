{
    depfiles_format = "gcc",
    values = {
        [[D:\arm-gnu-toolchain-15.2.rel1-mingw-w64-i686-arm-none-eabi\bin\arm-none-eabi-gcc]],
        {
            "-g",
            "-O0",
            [[-Ioh-my-robot-framework\platform\bsp\boards\rm-a-board\include]],
            [[-Ioh-my-robot-framework\platform\bsp\vendor\STM32\CMSIS\Include]],
            [[-Ioh-my-robot-framework\platform\bsp\vendor\STM32\STM32F4\STM32F4xx\Include]],
            [[-Ioh-my-robot-framework\platform\bsp\vendor\STM32\STM32F4\STM32F4xx_HAL_Driver\Inc]],
            [[-Ioh-my-robot-framework\platform\bsp\vendor\STM32\STM32F4\STM32F4xx_HAL_Driver\Inc\Legacy]],
            [[-Ioh-my-robot-framework\lib\drivers\include]],
            [[-Ioh-my-robot-framework\lib\osal\include]],
            [[-Ioh-my-robot-framework\lib\include]],
            [[-Ioh-my-robot-framework\lib\sync\include]],
            "-DSTM32F427xx",
            "-DUSE_HAL_DRIVER",
            "-DFRAMEWORK_VERSION=\"v0.0.0+gunknown-nogit\"",
            "-DOM_OSAL_EVENT_FLAGS_USABLE_MASK=0x00FFFFFFu",
            "-mcpu=cortex-m4",
            "-mthumb",
            "-mfpu=fpv4-sp-d16",
            "-mfloat-abi=hard"
        }
    },
    depfiles = "bsp_cpu.o:  oh-my-robot-framework\\platform\\bsp\\boards\\rm-a-board\\source\\core\\bsp_cpu.c  oh-my-robot-framework\\platform\\bsp\\boards\\rm-a-board\\include/bsp.h  oh-my-robot-framework\\platform\\bsp\\boards\\rm-a-board\\include/bsp_can.h  oh-my-robot-framework\\lib\\drivers\\include/drivers/peripheral/can/pal_can_dev.h  oh-my-robot-framework\\lib\\include/core/data_struct/bitmap.h  oh-my-robot-framework\\lib\\include/atomic/atomic.h  oh-my-robot-framework\\lib\\include/atomic/atomic_base.h  oh-my-robot-framework\\lib\\include/port/om_port_compiler.h  oh-my-robot-framework\\lib\\include/core/om_def.h  oh-my-robot-framework\\lib\\include/core/data_struct/corelist.h  oh-my-robot-framework\\lib\\drivers\\include/drivers/model/device.h  oh-my-robot-framework\\lib\\include/atomic/atomic_simple.h  oh-my-robot-framework\\lib\\include/atomic/atomic.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_timer.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_core.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_config.h  oh-my-robot-framework\\lib\\include/core/om_config.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_port.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal.h  oh-my-robot-framework\\platform\\bsp\\boards\\rm-a-board\\include/stm32f4xx_hal_conf.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_rcc.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_def.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx\\Include/stm32f4xx.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx\\Include/stm32f427xx.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\CMSIS\\Include/core_cm4.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\CMSIS\\Include/cmsis_version.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\CMSIS\\Include/cmsis_compiler.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\CMSIS\\Include/cmsis_gcc.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\CMSIS\\Include/mpu_armv7.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx\\Include/system_stm32f4xx.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/Legacy/stm32_hal_legacy.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_rcc_ex.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_gpio.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_gpio_ex.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_exti.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_dma.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_dma_ex.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_cortex.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_can.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_flash.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_flash_ex.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_flash_ramfunc.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_pwr.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_pwr_ex.h  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Inc/stm32f4xx_hal_uart.h  oh-my-robot-framework\\platform\\bsp\\boards\\rm-a-board\\include/bsp_dwt.h  oh-my-robot-framework\\platform\\bsp\\boards\\rm-a-board\\include/bsp_serial.h  oh-my-robot-framework\\lib\\drivers\\include/drivers/peripheral/serial/pal_serial_dev.h  oh-my-robot-framework\\lib\\include/core/data_struct/ringbuffer.h  oh-my-robot-framework\\lib\\sync\\include/sync/completion.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_sem.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_thread.h  oh-my-robot-framework\\lib\\include/core/om_cpu.h  oh-my-robot-framework\\lib\\include/core/om_interrupt.h  oh-my-robot-framework\\lib\\include/port/om_port_hw.h\
",
    files = {
        [[oh-my-robot-framework\platform\bsp\boards\rm-a-board\source\core\bsp_cpu.c]]
    }
}