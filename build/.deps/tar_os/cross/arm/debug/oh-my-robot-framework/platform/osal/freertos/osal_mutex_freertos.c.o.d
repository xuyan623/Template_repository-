{
    files = {
        [[oh-my-robot-framework\platform\osal\freertos\osal_mutex_freertos.c]]
    },
    values = {
        [[D:\arm-gnu-toolchain-15.2.rel1-mingw-w64-i686-arm-none-eabi\bin\arm-none-eabi-gcc]],
        {
            "-g",
            "-O0",
            [[-ID:\oh-my-robot\oh-my-robot-framework\platform\osal\freertos\FreeRTOS\include]],
            [[-ID:\oh-my-robot\oh-my-robot-framework\build\config\..\..\platform\bsp\boards\rm-a-board\osal\freertos]],
            [[-ID:\oh-my-robot\oh-my-robot-framework\platform\osal\freertos\portable\gnu-rm\cortex-m4]],
            [[-Ioh-my-robot-framework\lib\osal\include]],
            [[-Ioh-my-robot-framework\lib\include]],
            "-DFRAMEWORK_VERSION=\"v0.0.0+gunknown-nogit\"",
            "-DOM_OSAL_EVENT_FLAGS_USABLE_MASK=0x00FFFFFFu",
            "-mcpu=cortex-m4",
            "-mthumb",
            "-mfpu=fpv4-sp-d16",
            "-mfloat-abi=hard"
        }
    },
    depfiles = "osal_mutex_freertos.o:  oh-my-robot-framework\\platform\\osal\\freertos\\osal_mutex_freertos.c  oh-my-robot-framework\\lib\\osal\\include/osal/osal_mutex.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_core.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_config.h  oh-my-robot-framework\\lib\\include/core/om_config.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_port.h  D:\\oh-my-robot\\oh-my-robot-framework\\platform\\osal\\freertos\\FreeRTOS\\include/FreeRTOS.h  D:/oh-my-robot/oh-my-robot-framework/platform/bsp/boards/rm-a-board/osal/freertos/FreeRTOSConfig.h  D:\\oh-my-robot\\oh-my-robot-framework\\platform\\osal\\freertos\\FreeRTOS\\include/projdefs.h  D:\\oh-my-robot\\oh-my-robot-framework\\platform\\osal\\freertos\\FreeRTOS\\include/portable.h  D:\\oh-my-robot\\oh-my-robot-framework\\platform\\osal\\freertos\\FreeRTOS\\include/deprecated_definitions.h  D:\\oh-my-robot\\oh-my-robot-framework\\platform\\osal\\freertos\\portable\\gnu-rm\\cortex-m4/portmacro.h  D:\\oh-my-robot\\oh-my-robot-framework\\platform\\osal\\freertos\\FreeRTOS\\include/mpu_wrappers.h  oh-my-robot-framework\\platform\\osal\\freertos\\osal_time_freertos.h  oh-my-robot-framework\\lib\\osal\\include/osal/osal_core.h  D:\\oh-my-robot\\oh-my-robot-framework\\platform\\osal\\freertos\\FreeRTOS\\include/semphr.h  D:\\oh-my-robot\\oh-my-robot-framework\\platform\\osal\\freertos\\FreeRTOS\\include/queue.h  D:\\oh-my-robot\\oh-my-robot-framework\\platform\\osal\\freertos\\FreeRTOS\\include/task.h  D:\\oh-my-robot\\oh-my-robot-framework\\platform\\osal\\freertos\\FreeRTOS\\include/list.h  D:\\oh-my-robot\\oh-my-robot-framework\\platform\\osal\\freertos\\FreeRTOS\\include/task.h\
",
    depfiles_format = "gcc"
}