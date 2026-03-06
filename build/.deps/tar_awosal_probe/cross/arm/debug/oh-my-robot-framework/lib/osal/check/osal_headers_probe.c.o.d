{
    files = {
        [[oh-my-robot-framework\lib\osal\check\osal_headers_probe.c]]
    },
    depfiles_format = "gcc",
    depfiles = "osal_headers_probe.o:  oh-my-robot-framework\\lib\\osal\\check\\osal_headers_probe.c  oh-my-robot-framework\\lib\\osal\\include/osal/osal.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_core.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_config.h  oh-my-robot-framework\\lib\\include/core/om_config.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_port.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_event.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_mutex.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_queue.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_sem.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_thread.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_time.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_timer.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_config.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_core.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_event.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_mutex.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_port.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_queue.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_sem.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_thread.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_time.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_timer.h\
",
    values = {
        [[D:\arm-gnu-toolchain-15.2.rel1-mingw-w64-i686-arm-none-eabi\bin\arm-none-eabi-gcc]],
        {
            "-g",
            "-O0",
            [[-Ioh-my-robot-framework\lib\osal\include]],
            [[-Ioh-my-robot-framework\lib\include]],
            "-DFRAMEWORK_VERSION=\"v0.0.0+gunknown-nogit\"",
            "-DOM_OSAL_EVENT_FLAGS_USABLE_MASK=0x00FFFFFFu",
            "-mcpu=cortex-m4",
            "-mthumb",
            "-mfpu=fpv4-sp-d16",
            "-mfloat-abi=hard"
        }
    }
}