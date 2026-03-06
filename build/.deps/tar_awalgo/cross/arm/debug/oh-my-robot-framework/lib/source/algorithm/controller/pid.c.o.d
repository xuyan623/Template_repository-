{
    files = {
        [[oh-my-robot-framework\lib\source\algorithm\controller\pid.c]]
    },
    depfiles_format = "gcc",
    depfiles = "pid.o: oh-my-robot-framework\\lib\\source\\algorithm\\controller\\pid.c  oh-my-robot-framework\\lib\\include/core/algorithm/controller/pid.h\
",
    values = {
        [[D:\arm-gnu-toolchain-15.2.rel1-mingw-w64-i686-arm-none-eabi\bin\arm-none-eabi-gcc]],
        {
            "-g",
            "-O0",
            [[-Ioh-my-robot-framework\lib\include]],
            "-DFRAMEWORK_VERSION=\"v0.0.0+gunknown-nogit\"",
            "-mcpu=cortex-m4",
            "-mthumb",
            "-mfpu=fpv4-sp-d16",
            "-mfloat-abi=hard"
        }
    }
}