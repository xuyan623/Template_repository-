{
    depfiles_format = "gcc",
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
    },
    files = {
        [[oh-my-robot-framework\lib\drivers\src\motor\vendors\direct_drive\P1010B.c]]
    },
    depfiles = "P1010B.o:  oh-my-robot-framework\\lib\\drivers\\src\\motor\\vendors\\direct_drive\\P1010B.c  oh-my-robot-framework\\lib\\drivers\\include/drivers/motor/vendors/direct_drive/P1010B.h  oh-my-robot-framework\\lib\\drivers\\include/drivers/model/device.h  oh-my-robot-framework\\lib\\include/atomic/atomic_simple.h  oh-my-robot-framework\\lib\\include/atomic/atomic.h  oh-my-robot-framework\\lib\\include/atomic/atomic_base.h  oh-my-robot-framework\\lib\\include/port/om_port_compiler.h  oh-my-robot-framework\\lib\\include/core/data_struct/corelist.h  oh-my-robot-framework\\lib\\include/core/om_def.h  oh-my-robot-framework\\lib\\drivers\\include/drivers/peripheral/can/pal_can_dev.h  oh-my-robot-framework\\lib\\include/core/data_struct/bitmap.h  oh-my-robot-framework\\lib\\include/atomic/atomic.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_timer.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_core.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_config.h  oh-my-robot-framework\\lib\\include/core/om_config.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_port.h  oh-my-robot-framework\\lib\\sync\\include/sync/completion.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_sem.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_thread.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_core.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_time.h\
"
}