const
  # unix environment
  Unix*: bool = defined(linux) or defined(freebsd) or defined(openbsd) or defined(netbsd) or
                defined(dragonfly) or defined(solaris) or defined(aix) or defined(macosx) or defined(android)

  # native environment
  Native*: bool = defined(c) or defined(cpp) or defined(objc)

  # web environment
  Web*: bool = defined(js) or defined(wasm32)

  # cpu bits
  CPUBits*: int = sizeof(uint) * 8

  CPUBytes*: int = sizeof(uint)

  # little endian environment
  LE*: bool = cpuEndian == littleEndian

  # big endian environment
  BE*: bool = cpuEndian == bigEndian

  # bsd environment
  BSD*: bool = defined(freebsd) or defined(openbsd) or defined(netbsd) or defined(dragonfly)

  # x86 environment
  X86*: bool = defined(i386) or defined(amd64)

  # arm environment
  ARM*: bool = defined(arm) or defined(arm64)

  # mips environment
  MIPS*: bool = defined(mips) or defined(mipsel) or defined(mips64) or defined(mips64el)

  # powerpc environment
  PPC*: bool = defined(powerpc) or defined(powerpc64) or defined(powerpc64el)

  # sparc environment
  SPARC*: bool = defined(sparc) or defined(sparc64)

  # riscv environment
  RISCV*: bool = defined(riscv32) or defined(riscv64)

  LoongArch*: bool = defined(loongarch64)

when CPUBits == 64:
  type UINT* = uint64
elif CPUBits == 32:
  type UINT* = uint32
elif CPUBits == 16:
  type UINT* = uint16
else:
  type UINT* = uint8

type
  OsList* = enum
    OS_DOS = "DOS"
    OS_Windows = "Windows"
    OS_OS2 = "OS/2"
    OS_Linux = "Linux"
    OS_MorphOS = "MorphOS"
    OS_SkyOS = "SkyOS"
    OS_Solaris = "Solaris"
    OS_IRIX = "Irix"
    OS_NetBSD = "NetBSD"
    OS_FreeBSD = "FreeBSD"
    OS_OpenBSD = "OpenBSD"
    OS_DragonFlyBSD = "DragonFly"
    OS_CrossOS = "CROSSOS"
    OS_AIX = "AIX"
    OS_PalmOS = "PalmOS"
    OS_QNX = "QNX"
    OS_Amiga = "Amiga"
    OS_Atari = "Atari"
    OS_Netware = "Netware"
    OS_MacOS = "MacOS"
    OS_MacOSX = "MacOSX"
    OS_IOS = "iOS"
    OS_Haiku = "Haiku"
    OS_Android = "Android"
    OS_VxWorks = "VxWorks"
    OS_Genode = "Genode"
    OS_JS = "JS"
    OS_NimVM = "NimVM"
    OS_Standalone = "Standalone"
    OS_NintendoSwitch = "NintendoSwitch"
    OS_FreeRTOS = "FreeRTOS"
    OS_Zephyr = "Zephyr"
    OS_Nuttx = "NuttX"
    OS_Any = "Any"

  CcList* = enum
    CC_GCC = "gcc"
    CC_SwitchGCC = "switch_gcc"
    CC_LLVMGCC = "llvm_gcc"
    CC_Clang = "clang"
    CC_BCC = "bcc"
    CC_VCC = "vcc"
    CC_TCC = "tcc"
    CC_Env = "env"
    CC_ICL = "icl"
    CC_ICC = "icc"
    CC_ClangCL = "clang_cl"
    CC_HIPCC = "hipcc"
    CC_NVCC = "nvcc"

  CpuList* = enum
    CPU_I386 = "i386"
    CPU_M68k = "m68k"
    CPU_Alpha = "alpha"
    CPU_PowerPC = "powerpc"
    CPU_PowerPC64 = "powerpc64"
    CPU_PowerPC64el = "powerpc64el"
    CPU_SPARC = "sparc"
    CPU_VM = "vm"
    CPU_HPPA = "hppa"
    CPU_IA64 = "ia64"
    CPU_AMD64 = "amd64"
    CPU_MIPS = "mips"
    CPU_MIPSel = "mipsel"
    CPU_Arm = "arm"
    CPU_Arm64 = "arm64"
    CPU_JS = "js"
    CPU_NimVM = "nimvm"
    CPU_AVR = "avr"
    CPU_MSP430 = "msp430"
    CPU_SPARC64 = "sparc64"
    CPU_S390x = "s390x"
    CPU_MIPS64 = "mips64"
    CPU_MIPS64el = "mips64el"
    CPU_RISCV32 = "riscv32"
    CPU_RISCV64 = "riscv64"
    CPU_ESP = "esp"
    CPU_WASM32 = "wasm32"
    CPU_E2K = "e2k"
    CPU_LoongArch64 = "loongarch64"
    CPU_WASM64 = "wasm64"
