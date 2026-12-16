import nim_cryptkit/stream/chacha20
import nim_cryptkit/hash/sha2
import nim_cryptkit/utils/endian
import nim_cryptkit/utils/optmacro
import posix, os, options

proc libc_getrandom(buf: pointer, buflen: csize_t, flags: cuint): cssize_t
  {.importc: "getrandom", header: "<sys/random.h>".}

const GRND_NONBLOCK = 1'u32
const GRND_RANDOM   = 2'u32

proc getOsCSPRNG_libc(buf: pointer, len: int): bool =
  var filled = 0
  while filled < len:
    let remaining = len - filled
    let ptr = cast[pointer](cast[uint](buf) + filled.uint)
    let res = libc_getrandom(ptr, csize_t(remaining), 0)
    if res < 0:
      if errno == EINTR: continue
      return false
    filled += int(res)
  return true

when defined(linux):
  when defined(amd64):
    const SYS_getrandom = 318
  elif defined(i386):
    const SYS_getrandom = 355
  elif defined(arm64):
    const SYS_getrandom = 278
  elif defined(arm):
    const SYS_getrandom = 384
  elif defined(powerpc64) or defined(powerpc64el) or defined(powerpc):
    const SYS_getrandom = 359
  elif defined(mips) or defined(mipsel):
    # MIPS o32 ABI
    const SYS_getrandom = 353
  elif defined(mips64) or defined(mips64el):
    # MIPS n64 ABI
    const SYS_getrandom = 313
  elif defined(riscv32) or defined(riscv64):
    const SYS_getrandom = 278
  elif defined(s390x):
    const SYS_getrandom = 349
  elif defined(loongarch64):
    const SYS_getrandom = 278
  else:
    const SYS_getrandom = 0

  proc syscall(
    number: clong,
    buf: pointer,
    buflen: csize_t,
    flags: cuint
  ): clong
    {.importc: "syscall", header: "<unistd.h>".}

  proc getOsCSPRNG_syscall(buf: pointer, len: int): bool =
    when SYS_getrandom == 0:
      try:
        let f = open("/dev/urandom", fmRead)
        defer: f.close()
        let readBytes = f.readBytes(buf, len)
        return readBytes == len
      except:
        return false
    else:
      var filled = 0
      while filled < len:
        let remaining = len - filled
        let ptr = cast[pointer](cast[uint](buf) + filled.uint)
        let res = syscall(
          clong(SYS_getrandom),
          ptr,
          csize_t(remaining),
          cuint(0)
        )
        if res < 0:
          if errno == EINTR: continue
          return false
        filled += int(res)
      return true

when defined(macosx) or defined(openbsd):
  proc getentropy(buf: pointer, buflen: csize_t): cint
    {.importc: "getentropy", header: "<unistd.h>".}

  proc getOsCSPRNG_bsd(buf: pointer, len: int): bool =
    var offset = 0
    while offset < len:
      let chunk = min(256, len - offset)
      let ptr = cast[pointer](cast[uint](buf) + offset.uint)
      if getentropy(ptr, csize_t(chunk)) != 0:
        return false
      offset += chunk
    return true

when defined(freebsd) or defined(netbsd) or defined(dragonfly):
  proc arc4random_buf(buf: pointer, nbytes: csize_t)
    {.importc: "arc4random_buf", header: "<stdlib.h>".}

  proc getOsCSPRNG_bsd(buf: pointer, len: int): bool =
    arc4random_buf(buf, csize_t(len))
    return true

when defined(windows):
  const BCRYPT_USE_SYSTEM_PREFERRED_RNG = 0x00000002'u32

  proc bcryptGenRandom(
    hAlgorithm: pointer,
    pbBuffer: pointer,
    cbBuffer: uint32,
    dwFlags: uint32
  ): int32
    {.importc: "BCryptGenRandom", dynlib: "bcrypt.dll", stdcall.}

  proc getOsCSPRNG_win(buf: pointer, len: int): bool =
    let status = bcryptGenRandom(
      nil,
      buf,
      cast[uint32](len),
      BCRYPT_USE_SYSTEM_PREFERRED_RNG
    )
    return status == 0

when defined(amd64):
  proc rdseed64_step(val: ptr uint64): cint
    {.importc: "_rdseed64_step", header: "<immintrin.h>".}
  proc rdrand64_step(val: ptr uint64): cint
    {.importc: "_rdrand64_step", header: "<immintrin.h>".}

proc getHardwareSeed(): Option[uint64] =
  when defined(amd64):
    var val: uint64
    if rdseed64_step(addr val) == 1:
      return some(val)
    if rdrand64_step(addr val) == 1:
      return some(val)
  return none(uint64)

proc getOsCSPRNG(buf: pointer, len: int): bool =
  when defined(windows):
    return getOsCSPRNG_win(buf, len)
  elif defined(linux):
    result = getOsCSPRNG_libc(buf, len)
    if not result:
      result = getOsCSPRNG_syscall(buf, len)
  elif defined(macosx) or defined(openbsd) or
       defined(freebsd) or defined(netbsd) or defined(dragonfly):
    return getOsCSPRNG_bsd(buf, len)
  else:
    try:
      let f = open("/dev/urandom", fmRead)
      defer: f.close()
      return f.readBytes(buf, len) == len
    except:
      return false

template hash256(input: openArray[uint8]): array[32, uint8] =
  var ctx: SHA2_256Ctx
  sha2_256Init(ctx)
  sha2_256Input(ctx, input)
  sha2_256Fianl(ctx)

proc getSeed(): array[32, uint8] =
  var osEntropy: uint64 = 0
  discard getOsCSPRNG(addr osEntropy, sizeof(uint64))

  var hwEntropy: uint64 = 0
  let hwSeed = getHardwareSeed()
  if hwSeed.isSome:
    hwEntropy = hwSeed.get

  var time: uint64 = 0
  var ts: Timespec
  discard clock_gettime(CLOCK_MONOTONIC_RAW, addr ts)
  time = cast[uint64](ts.tv_nsec) or (cast[uint64](ts.tv_sec) shl 32


  var buf: array[24, uint8]
  toBytesLE(osEntropy, buf.toSliceArray(0, 7))
  toBytesLE(hwEntropy, buf.toSliceArray(8, 15))
  toBytesLE(time, buf.toSliceArray(16, 23))
  hash256(buf)

var ctx: ChaCha20Ctx
chacha20Init(ctx, getSeed(), nonce, 0)

proc rng*(buffer: openArray[uint8]): void =
  let bufLen: int = buffer.len

  var nonce: array[12, uint8]
  zeroMem(addr nonce, 12)
  chacha20Xor(ctx, buffer, buffer)
