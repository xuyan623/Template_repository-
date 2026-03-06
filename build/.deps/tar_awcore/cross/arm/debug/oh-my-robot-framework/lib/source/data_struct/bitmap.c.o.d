{
    files = {
        [[oh-my-robot-framework\lib\source\data_struct\bitmap.c]]
    },
    depfiles_format = "gcc",
    depfiles = "bitmap.o: oh-my-robot-framework\\lib\\source\\data_struct\\bitmap.c  oh-my-robot-framework\\lib\\include/core/data_struct/bitmap.h  oh-my-robot-framework\\lib\\include/atomic/atomic.h  oh-my-robot-framework\\lib\\include/atomic/atomic_base.h  oh-my-robot-framework\\lib\\include/port/om_port_compiler.h  oh-my-robot-framework\\lib\\include/core/om_def.h\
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