local preset = {
  board = {name = "rm-c-board"},
  os = {name = "freertos"},

  -- 默认工具链，第一次建议 gnu-rm
  toolchain_default = {
    name = "gnu-rm",
  },

  -- 这里是你本机工具链路径（通常必须修改）
  toolchain_presets = {
    ["gnu-rm"] = {
      sdk = "D:/arm-gnu-toolchain-15.2.rel1-mingw-w64-i686-arm-none-eabi", -- 请改成你本机路径
      bin = "D:/arm-gnu-toolchain-15.2.rel1-mingw-w64-i686-arm-none-eabi/bin", -- 请改成你本机路径
    },
    ["armclang"] = {
      sdk = "D:/keilstm32/ARM/ARMCLANG", -- 选用 armclang 时请改
      bin = "D:/keilstm32/ARM/ARMCLANG/bin", -- 选用 armclang 时请改
    },
  },

  -- 烧录器预设：当前仅支持 jlink
  flash = {
    jlink = {
      device = "STM32F407IG",
      interface = "swd",
      speed = 4000,
      program = "D:/Jlink/JLink/JLink.exe", -- 找不到 JLink 时请改
      target = "robot_project",
      firmware = nil,
      prefer_hex = true,
      reset = true,
      run = true,
      native_output = false,
    },
  },
}

function get_preset()
  return preset
end
