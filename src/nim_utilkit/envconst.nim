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
    DOS = "DOS"
    Windows = "Windows"
    OS2 = "OS/2"
    Linux = "Linux"
    MorphOS = "MorphOS"
    SkyOS = "SkyOS"
    Solaris = "Solaris"
    IRIX = "Irix"
    NetBSD = "NetBSD"
    FreeBSD = "FreeBSD"
    OpenBSD = "OpenBSD"
    DragonFlyBSD = "DragonFly"
    CrossOS = "CROSSOS"
    AIX = "AIX"
    PalmOS = "PalmOS"
    QNX = "QNX"
    Amiga = "Amiga"
    Atari = "Atari"
    Netware = "Netware"
    MacOS = "MacOS"
    MacOSX = "MacOSX"
    IOS = "iOS"
    Haiku = "Haiku"
    Android = "Android"
    VxWorks = "VxWorks"
    Genode = "Genode"
    JS = "JS"
    NimVM = "NimVM"
    Standalone = "Standalone"
    NintendoSwitch = "NintendoSwitch"
    FreeRTOS = "FreeRTOS"
    Zephyr = "Zephyr"
    Nuttx = "NuttX"
    Any = "Any"

  CcList* = enum
    GCC = "gcc"
    SwitchGCC = "switch_gcc"
    LLVMGCC = "llvm_gcc"
    Clang = "clang"
    BCC = "bcc"
    VCC = "vcc"
    TCC = "tcc"
    Env = "env"
    ICL = "icl"
    ICC = "icc"
    ClangCL = "clang_cl"
    HIPCC = "hipcc"
    NVCC = "nvcc"

  CpuList* = enum
    I386 = "i386"
    M68k = "m68k"
    Alpha = "alpha"
    PowerPC = "powerpc"
    PowerPC64 = "powerpc64"
    PowerPC64el = "powerpc64el"
    SPARC = "sparc"
    VM = "vm"
    HPPA = "hppa"
    IA64 = "ia64"
    AMD64 = "amd64"
    MIPS = "mips"
    MIPSel = "mipsel"
    Arm = "arm"
    Arm64 = "arm64"
    JS = "js"
    NimVM = "nimvm"
    AVR = "avr"
    MSP430 = "msp430"
    SPARC64 = "sparc64"
    S390x = "s390x"
    MIPS64 = "mips64"
    MIPS64el = "mips64el"
    RISCV32 = "riscv32"
    RISCV64 = "riscv64"
    ESP = "esp"
    WASM32 = "wasm32"
    E2K = "e2k"
    LoongArch64 = "loongarch64"
    WASM64 = "wasm64"
