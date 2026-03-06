{
    files = {
        [[oh-my-robot-framework\lib\drivers\src\motor\motor.c]]
    },
    depfiles_format = "gcc",
    depfiles = "motor.o: oh-my-robot-framework\\lib\\drivers\\src\\motor\\motor.c  oh-my-robot-framework\\lib\\drivers\\include/drivers/motor/motor.h\
",
    values = {
        [[D:\arm-gnu-toolchain-15.2.rel1-mingw-w64-i686-arm-none-eabi\bin\arm-none-eabi-gcc]],
        {
            "-g",
            "-O0",
            [[-Ioh-my-robot-framework\lib\drivers\include]],
            [[-Ioh-my-robot-framework\lib\osal\include]],
            [[-Ioh-my-robot-framework\lib\include]],
            [[-Ioh-my-robot-framework\lib\sync\include]],
            "-DFRAMEWORK_VERSION=\"v0.0.0+gunknown-nogit\"",
            "-DOM_OSAL_EVENT_FLAGS_USABLE_MASK=0x00FFFFFFu",
            "-mcpu=cortex-m4",
            "-mthumb",
            "-mfpu=fpv4-sp-d16",
            "-mfloat-abi=hard"
        }
    }
}