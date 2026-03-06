{
    files = {
        [[oh-my-robot-framework\platform\bsp\boards\rm-a-board\..\..\boards\rm-a-board\startup\gcc\startup_stm32f427xx.s]]
    },
    values = {
        [[D:\arm-gnu-toolchain-15.2.rel1-mingw-w64-i686-arm-none-eabi\bin\arm-none-eabi-gcc]],
        {
            "-g",
            "-O0",
            [[-Ioh-my-robot-framework\lib\async\include]],
            [[-Ioh-my-robot-framework\lib\systems\include]],
            [[-Ioh-my-robot-framework\lib\drivers\include]],
            [[-Ioh-my-robot-framework\lib\sync\include]],
            [[-Ioh-my-robot-framework\lib\osal\include]],
            [[-Ioh-my-robot-framework\lib\include]],
            "-DFRAMEWORK_VERSION=\"v0.0.0+gunknown-nogit\"",
            "-mcpu=cortex-m4",
            "-mthumb"
        }
    }
}