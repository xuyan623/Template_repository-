{
    files = {
        [[oh-my-robot-framework\lib\systems\src\supercap\supercap.c]]
    },
    depfiles_format = "gcc",
    depfiles = "supercap.o: oh-my-robot-framework\\lib\\systems\\src\\supercap\\supercap.c\
",
    values = {
        [[D:\arm-gnu-toolchain-15.2.rel1-mingw-w64-i686-arm-none-eabi\bin\arm-none-eabi-gcc]],
        {
            "-g",
            "-O0",
            [[-Ioh-my-robot-framework\lib\systems\include]],
            [[-Ioh-my-robot-framework\lib\include]],
            "-DFRAMEWORK_VERSION=\"v0.0.0+gunknown-nogit\""
        }
    }
}