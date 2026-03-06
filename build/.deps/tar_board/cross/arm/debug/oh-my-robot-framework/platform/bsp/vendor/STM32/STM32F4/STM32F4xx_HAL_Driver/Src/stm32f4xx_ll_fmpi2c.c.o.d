{
    files = {
        [[oh-my-robot-framework\platform\bsp\vendor\STM32\STM32F4\STM32F4xx_HAL_Driver\Src\stm32f4xx_ll_fmpi2c.c]]
    },
    depfiles = "stm32f4xx_ll_fmpi2c.o:  oh-my-robot-framework\\platform\\bsp\\vendor\\STM32\\STM32F4\\STM32F4xx_HAL_Driver\\Src\\stm32f4xx_ll_fmpi2c.c\
",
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
    }
}