import envconst
import csrng

# ============================================================
# Platform and Configuration
# ============================================================

type SecureEraseMode* = enum
  ZeroFill*
  FullFill*
  RandomFill*

when compileOption("secureErase", "zero"):
  const ModeSet*: SecureEraseMode = ZeroFill
elif compileOption("secureErase", "full"):
  const ModeSet*: SecureEraseMode = FullFill
elif compileOption("secureErase", "random"):
  const ModeSet*: SecureEraseMode = RandomFill
else:
  const ModeSet*: SecureEraseMode = RandomFill

# ============================================================
# Low-level Memory Erasure (Volatile Read Trick)
# ============================================================

template zerofill*(p: pointer, size: int): void =
  if not (p.isNil or size <= 0):
    let pB = cast[ptr UncheckedArray[uint8]](p)
    let pL = cast[ptr UncheckedArray[UINT]](p)

    for i in 0 ..< (size div CPUBytes):
      pL[i] = UINT(0x00)

    for i in (size mod CPUBytes) ..< size:
      pB[i] = 0x00'u8

    when defined(gcc) or defined(clang):
      asm """
        movzbl (%0), %%eax
        :
        :"r"(`p`)
        :"eax", "memory"
      """

template fullfill*(p: pointer, size: int): void =
  if not (p.isNil or size <= 0):
    let pB = cast[ptr UncheckedArray[uint8]](p)
    let pL = cast[ptr UncheckedArray[UINT]](p)
    const all1: UINT = not UINT(0)

    for i in 0 ..< (size div CPUBytes):
      pL[i] = all1

    for i in (size mod CPUBytes) ..< size:
      pB[i] = 0xFF'u8

    when defined(gcc) or defined(clang):
      asm """
        movzbl (%0), %%eax
        :
        :"r"(`p`)
        :"eax", "memory"
      """

template randomfill*(p: pointer, size: int): void =
  if not (p.isNil or size <= 0):
    rng(cast[ptr UncheckedArray[uint8]](p).toOpenArray(0, size - 1))

    when defined(gcc) or defined(clang):
      asm """
        movzbl (%0) %%eax
        :
        :"r"(`p`)
        :"eax", "memory"
      """

template erase*(p: pointer, size: int, mode: SecureEraseMode): void =
  case mode
  of ZeroFill:
    zerofill(p, size)
  of FullFill:
    fullfill(p, size)
  of RandomFill:
    randomfill(p, size)

template erase*(p: pointer, size: int, mode: static SecureEraseMode): void =
  when mode == ZeroFill:
    zerofill(p, size)
  elif mode == FullFill:
    fullfill(p, size)
  elif mode == RandomFill:
    randomfill(p, size)

# ============================================================
# Distinct Types
# ============================================================

type
  SecureString* = distinct string
  SecureSeq*[T] = distinct seq[T]
  SecureArray*[T; N: static[int]] = distinct array[N, T]

# ============================================================
# Wrappers: SecureString
# ============================================================

proc len*(s: SecureString): int =
  string(s).len

proc cap*(s: SecureString): int =
  string(s).cap

proc `[]`*(s: SecureString, i: int): char =
  string(s)[i]

proc `[]=`*(s: var SecureString, i: int, c: char) =
  string(s)[i] = c

template size*(s: SecureString): int =
  s.cap * sizeof(char)

# ============================================================
# Wrappers: SecureSeq
# ============================================================

proc len*[T](s: SecureSeq[T]): int =
  seq[T](s).len

proc cap*[T](s: SecureSeq[T]): int =
  seq[T](s).cap

proc `[]`*[T](s: SecureSeq[T], i: int): T =
  seq[T](s)[i]

proc `[]=`*[T](s: var SecureSeq[T], i: int, val: T) =
  seq[T](s)[i] = val

template size*[T](s: SecureSeq[T]): int =
  s.cap * sizeof(T)

# ============================================================
# Wrappers: SecureArray
# ============================================================

proc len*[T; N: static[int]](a: SecureArray[T, N]): int =
  N

proc `[]`*[T; N: static[int]](a: SecureArray[T, N], i: int): T =
  array[N, T](a)[i]

proc `[]=`*[T; N: static[int]](a: var SecureArray[T, N], i: int, val: T) =
  array[N, T](a)[i] = val

template size*[T; N: static[int]](a: SecureArray[T, N]): int =
  N * sizeof(T)

# ============================================================
# RAII Hooks: SecureString
# ============================================================

proc `=destroy`*(s: var SecureString) =
  if s.cap > 0:
    erase(addr s[0], size(s), ModeSet)

  s = SecureString("")

proc `=copy`*(dest: var SecureString; src: SecureString) =
  dest = src

  if src.cap > 0:
    erase(addr src[0], size(src), ModeSet)

proc `=sink`*(dest: var SecureString; src: SecureString) =
  dest = src

proc `=wasMoved`*(s: var SecureString) =
  if s.cap > 0:
    erase(addr s[0], size(s), ModeSet)

  s = SecureString("")

proc `=dup`*(s: SecureString): SecureString =
  result = s

proc initSecureString*(s: string): SecureString =
  SecureString(s)

proc get*(s: SecureString): string =
  string(s)

# ============================================================
# RAII Hooks: SecureSeq
# ============================================================

proc `=destroy`*[T](sq: var SecureSeq[T]) =
  if sq.cap > 0:
    erase(addr sq[0], size(sq), ModeSet)

  sq = SecureSeq[T](@[])

proc `=copy`*[T](dest: var SecureSeq[T]; src: SecureSeq[T]) =
  dest = src

  if src.cap > 0:
    erase(addr src[0], size(src), ModeSet)

proc `=sink`*[T](dest: var SecureSeq[T]; src: SecureSeq[T]) =
  dest = src

proc `=wasMoved`*[T](sq: var SecureSeq[T]) =
  if sq.cap > 0:
    erase(addr sq[0], size(sq), ModeSet)

  sq = SecureSeq[T](@[])

proc `=dup`*[T](sq: SecureSeq[T]): SecureSeq[T] =
  result = sq

proc initSecureSeq*[T](s: seq[T]): SecureSeq[T] =
  SecureSeq[T](s)

proc get*[T](sq: SecureSeq[T]): seq[T] =
  seq[T](sq)

# ============================================================
# RAII Hooks: SecureArray
# ============================================================

proc `=destroy`*[T; N: static[int]](arr: var SecureArray[T, N]) =
  erase(addr arr[0], size(arr), ModeSet)

proc `=copy`*[T; N: static[int]](dest: var SecureArray[T, N]; src: SecureArray[T, N]) =
  dest = src
  erase(addr src[0], size(src), ModeSet)

proc `=sink`*[T; N: static[int]](dest: var SecureArray[T, N]; src: SecureArray[T, N]) =
  dest = src

proc `=wasMoved`*[T; N: static[int]](arr: var SecureArray[T, N]) =
  erase(addr arr[0], size(arr), ModeSet)

proc `=dup`*[T; N: static[int]](arr: SecureArray[T, N]): SecureArray[T, N] =
  result = arr

proc initSecureArray*[T; N: static[int]](a: array[N, T]): SecureArray[T, N] =
  SecureArray[T, N](a)

proc get*[T; N: static[int]](arr: SecureArray[T, N]): array[N, T] =
  array[N, T](arr)
