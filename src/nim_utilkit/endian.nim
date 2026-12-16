when not defined(nostd):
  import std/bitops
  import std/endians
import envconst
import slicearray
import optmacro

template getWords*(n: static int): untyped =
  when n == 1:
    uint8
  elif n == 2:
    uint16
  elif n == 4:
    uint32
  elif n == 8:
    uint64
  else:
    {.error: "only 1/2/4/8 is supported".}

type
  BigUint = concept u
    u is (uint16|uint32|uint64)

  Words = concept u
    u is (uint16|uint32|uint64)

template getB0*(a: uint16): int = int((a shr 0) and 0xFF'u16)
template getB1*(a: uint16): int = int((a shr 8) and 0xFF'u16)

template getB0*(a: uint32): int = int((a shr 0) and 0xFF'u32)
template getB1*(a: uint32): int = int((a shr 8) and 0xFF'u32)
template getB2*(a: uint32): int = int((a shr 16) and 0xFF'u32)
template getB3*(a: uint32): int = int((a shr 24) and 0xFF'u32)

template getB0*(a: uint64): int = int((a shr 0) and 0xFF'u64)
template getB1*(a: uint64): int = int((a shr 8) and 0xFF'u64)
template getB2*(a: uint64): int = int((a shr 16) and 0xFF'u64)
template getB3*(a: uint64): int = int((a shr 24) and 0xFF'u64)
template getB4*(a: uint64): int = int((a shr 32) and 0xFF'u64)
template getB5*(a: uint64): int = int((a shr 40) and 0xFF'u64)
template getB6*(a: uint64): int = int((a shr 48) and 0xFF'u64)
template getB7*(a: uint64): int = int((a shr 56) and 0xFF'u64)

when defined(nostd):
  when defined(js):
    template swapEndian64*(outp, inp: pointer) =
      let val = cast[ptr uint64](inp)[]

      cast[ptr uint64](outp)[] =
        ((val and 0x00000000000000FF'u64) shl 56) or
        ((val and 0x000000000000FF00'u64) shl 40) or
        ((val and 0x0000000000FF0000'u64) shl 24) or
        ((val and 0x00000000FF000000'u64) shl 8)  or
        ((val and 0x000000FF00000000'u64) shr 8)  or
        ((val and 0x0000FF0000000000'u64) shr 24) or
        ((val and 0x00FF000000000000'u64) shr 40) or
        ((val and 0xFF00000000000000'u64) shr 56)

    template swapEndian32*(outp, inp: pointer) =
      let val = cast[ptr uint32](inp)[]

      cast[ptr uint32](outp)[] =
        ((val and 0x000000FF'u32) shl 24) or
        ((val and 0x0000FF00'u32) shl 8)  or
        ((val and 0x00FF0000'u32) shr 8)  or
        ((val and 0xFF000000'u32) shr 24)

    template swapEndian16*(outp, inp: pointer) =
      let val = cast[ptr uint16](inp)[]

      cast[ptr uint16](outp)[] =
        ((val and 0x00FF'u16) shl 8) or
        ((val and 0xFF00'u16) shr 8)
  else:
    template swapEndian64*(outp, inp: pointer) =
      var i = cast[cstring](inp)
      var o = cast[cstring](outp)
      o[0] = i[7]
      o[1] = i[6]
      o[2] = i[5]
      o[3] = i[4]
      o[4] = i[3]
      o[5] = i[2]
      o[6] = i[1]
      o[7] = i[0]

    template swapEndian32*(outp, inp: pointer) =
      var i = cast[cstring](inp)
      var o = cast[cstring](outp)
      o[0] = i[3]
      o[1] = i[2]
      o[2] = i[1]
      o[3] = i[0]

    template swapEndian16*(outp, inp: pointer) =
      var i = cast[cstring](inp)
      var o = cast[cstring](outp)
      o[0] = i[1]
      o[1] = i[0]

  when BE:
    template littleEndian64*(outp, inp: pointer): void = swapEndian64(outp, inp)
    template littleEndian32*(outp, inp: pointer): void = swapEndian32(outp, inp)
    template littleEndian16*(outp, inp: pointer): void = swapEndian16(outp, inp)
    template bigEndian64*(outp, inp: pointer): void = unroll(i, 0, 7): outp[i] = inp[i]
    template bigEndian32*(outp, inp: pointer): void = unroll(i, 0, 3): outp[i] = inp[i]
    template bigEndian16*(outp, inp: pointer): void = unroll(i, 0, 1): outp[i] = inp[i]
  else:
    template littleEndian64*(outp, inp: pointer): void = unroll(i, 0, 7): outp[i] = inp[i]
    template littleEndian32*(outp, inp: pointer): void = unroll(i, 0, 3): outp[i] = inp[i]
    template littleEndian16*(outp, inp: pointer): void = unroll(i, 0, 1): outp[i] = inp[i]
    template bigEndian64*(outp, inp: pointer): void = swapEndian64(outp, inp)
    template bigEndian32*(outp, inp: pointer): void = swapEndian32(outp, inp)
    template bigEndian16*(outp, inp: pointer): void = swapEndian16(outp, inp)

# swapEndian : swap endian
# use Nim's default swapEndian code
template swapEndian*[T: SomeUnsignedInt](input: T, output: var T): void {.autoSizeOpt.} =
  when T is uint64:
    swapEndian64(addr output, addr input)
  elif T is uint32:
    swapEndian32(addr output, addr input)
  elif T is uint16:
    swapEndian16(addr output, addr input)
  else:
    output = input

template swapEndian*[T: SomeUnsignedInt](input: T): void {.autoSizeOpt.} =
  var output: T
  when T is uint64:
    swapEndian64(addr output, addr input)
  elif T is uint32:
    swapEndian32(addr output, addr input)
  elif T is uint16:
    swapEndian16(addr output, addr input)
  else:
    output = input
  output

# swapEndian : array version
template swapEndian*[N: static int, T: SomeUnsignedInt](input: array[N, T], output: var array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    swapEndian(input[i], output[i])

template swapEndian*[N: static int, T: SomeUnsignedInt](input: array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    swapEndian(input[i], output[i])
  output

# swapEndian : openArray version
template swapEndian*[T: SomeUnsignedInt](input: openArray[T], output: var openArray[T]): void {.autoSizeOpt.} =
  for i in 0 ..< input.len:
    swapEndian(input[i], output[i])

template swapEndian*[T: SomeUnsignedInt](input: openArray[T]): seq[T] =
  var output: seq[T] = newSeq[T](input.len)
  for i in 0 ..< input.len:
    swapEndian(input[i], output[i])
  output

# swapEndian : openArray and static length version
template swapEndian*[T: SomeUnsignedInt](input: openArray[T], output: var openArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    swapEndian(input[i], output[i])

template swapEndian*[T: SomeUnsignedInt](input: openArray[T], length: static int): untyped =
  var output: array[length, T]
  unroll(i, 0, length - 1):
    swapEndian(input[i], output[i])
  output

# swapEndian : slicearray version
template swapEndian*[N: static int, T: SomeUnsignedInt](input, output: slicearray[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    swapEndian(input[i], output[i])

template swapEndian*[N: static int, T: SomeUnsignedInt](input: slicearray[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    swapEndian(input[i], output[i])
  output

# swapEndian : ptr array version
template swapEndian*[N: static int, T: SomeUnsignedInt](input: ptr array[N, T], output: ptr array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    swapEndian(input[i], output[i])

template swapEndian*[N: static int, T: SomeUnsignedInt](input: ptr array[N, T]): array[N, T] {.autoSizeOpt.}=
  var output: array[N, T]
  unroll(i, 0, N - 1):
    swapEndian(input[i], output[i])
  output

# swapEndian : ptr UncheckedArray version
template swapEndian*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: int): void {.autoSizeOpt.} =
  for i in 0 ..< length:
    swapEndian(input[i], output[i])

template swapEndian*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], length: int): seq[T] {.autoSizeOpt.} =
  for i in 0 ..< length:
    swapEndian(input[i], output[i])

# swapEndian : ptr UncheckedArray and static length version
template swapEndian*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    swapEndian(input[i], output[i])

template swapEndian*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], length: static int): untyped =
  var output: array[length, T]
  unroll(i, 0, length - 1):
    swapEndian(input[i], output[i])

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# mutable parameter version
# single variable version
template nativeToLE*[T: SomeUnsignedInt](input: T, output: var T): void {.autoSizeOpt.} =
  when T is uint64:
    littleEndian64(addr output, addr input)
  elif T is uint32:
    littleEndian32(addr output, addr input)
  elif T is uint16:
    littleEndian16(addr output, addr input)
  else:
    output = input

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# return value version
# single variable version
template nativeToLE*[T: SomeUnsignedInt](input: T): void {.autoSizeOpt.} =
  var output: T
  when T is uint64:
    littleEndian64(addr output, addr input)
  elif T is uint32:
    littleEndian32(addr output, addr input)
  elif T is uint16:
    littleEndian16(addr output, addr input)
  else:
    output = input
  output

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# mutable parameter version
# array version
template nativeToLE*[N: static int, T: SomeUnsignedInt](input: array[N, T], output: var array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# return value version
# array version
template nativeToLE*[N: static int, T: SomeUnsignedInt](input: array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])
  output

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# mutable parameter version
# openArray version
template nativeToLE*[T: SomeUnsignedInt](input: openArray[T], output: var openArray[T]): void {.autoSizeOpt.} =
  for i in 0 ..< input.len:
    nativeToLE(input[i], output[i])

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# return value version
# openArray version
template nativeToLE*[T: SomeUnsignedInt](input: openArray[T]): seq[T] =
  var output: seq[T] = newSeq[T](input.len)
  for i in 0 ..< input.len:
    nativeToLE(input[i], output[i])
  output

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# mutable parameter version
# openArray and static length version
template nativeToLE*[T: SomeUnsignedInt](input: openArray[T], output: var openArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    nativeToLE(input[i], output[i])

# nativeToLE : native endian to little endian
# warning : input's endian must be little endian
# return value version
# openArray and static length version
template nativeToLE*[T: SomeUnsignedInt](input: openArray[T], length: static int): untyped =
  var output: array[length, T]
  unroll(i, 0, length - 1):
    nativeToLE(input[i], output[i])
  output

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# mutable parameter version
# slicearray version
template nativeToLE*[N: static int, T: SomeUnsignedInt](input, output: slicearray[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# return value version
# slicearray version
template nativeToLE*[N: static int, T: SomeUnsignedInt](input: slicearray[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])
  output

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# mutable parameter version
# ptr array version
template nativeToLE*[N: static int, T: SomeUnsignedInt](input: ptr array[N, T], output: ptr array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# return value version
# ptr array version
template nativeToLE*[N: static int, T: SomeUnsignedInt](input: ptr array[N, T]): array[N, T] {.autoSizeOpt.}=
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])
  output

# nativeToLE : native endian to little endian
# warning : input's endian must be little endian
# mutable parameter version
# ptr UncheckedArray version
template nativeToLE*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: int): void {.autoSizeOpt.} =
  for i in 0 ..< length:
    nativeToLE(input[i], output[i])

# nativeToLE : native endian to little endian
# warning : input's endian must be little endian
# return value version
# ptr UncheckedArray version
template nativeToLE*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], length: int): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](length)
  for i in 0 ..< length:
    nativeToLE(input[i], output[i])
  output

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# mutable parameter version
# ptr UncheckedArray and static length version
template nativeToLE*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    nativeToLE(input[i], output[i])

# nativeToLE : native endian to little endian
# warning : input's endian must be native endian
# return value version
# ptr UncheckedArray and static length version
template nativeToLE*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], length: static int): untyped =
  var output: array[length, T]
  unroll(i, 0, length - 1):
    nativeToLE(input[i], output[i])
  output

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# mutable parameter version
# single variable version
template nativeToBE*[T: SomeUnsignedInt](input: T, output: var T): void {.autoSizeOpt.} =
  when T is uint64:
    bigEndian64(addr output, addr input)
  elif T is uint32:
    bigEndian32(addr output, addr input)
  elif T is uint16:
    bigEndian16(addr output, addr input)
  else:
    output = input

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# return value version
# single variable version
template nativeToBE*[T: SomeUnsignedInt](input: T): void {.autoSizeOpt.} =
  var output: T
  when T is uint64:
    bigEndian64(addr output, addr input)
  elif T is uint32:
    bigEndian32(addr output, addr input)
  elif T is uint16:
    bigEndian16(addr output, addr input)
  else:
    output = input
  output

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# mutable parameter version
# array version
template nativeToBE*[N: static int, T: SomeUnsignedInt](input: array[N, T], output: var array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])

# nativeToBE : native endian to big endian
# warning : input's endian must be big endian
# return value version
# array version
template nativeToBE*[N: static int, T: SomeUnsignedInt](input: array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])
  output

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# mutable parameter version
# openArray version
template nativeToBE*[T: SomeUnsignedInt](input: openArray[T], output: var openArray[T]): void {.autoSizeOpt.} =
  for i in 0 ..< input.len:
    nativeToBE(input[i], output[i])

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# return value version
# openArray version
template nativeToBE*[T: SomeUnsignedInt](input: openArray[T]): seq[T] =
  var output: seq[T] = newSeq[T](input.len)
  for i in 0 ..< input.len:
    nativeToBE(input[i], output[i])
  output

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# mutable parameter version
# openArray and static length version
template nativeToBE*[T: SomeUnsignedInt](input: openArray[T], output: var openArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    nativeToBE(input[i], output[i])

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# return value version
# openArray and static length version
template nativeToBE*[T: SomeUnsignedInt](input: openArray[T], length: static int): untyped =
  var output: array[length, T]
  unroll(i, 0, length - 1):
    nativeToBE(input[i], output[i])
  output

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# mutable parameter version
# slicearray version
template nativeToBE*[N: static int, T: SomeUnsignedInt](input, output: slicearray[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# return value version
# slicearray version
template nativeToBE*[N: static int, T: SomeUnsignedInt](input: slicearray[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])
  output

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# mutable parameter version
# ptr array version
template nativeToBE*[N: static int, T: SomeUnsignedInt](input: ptr array[N, T], output: ptr array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# return value version
# ptr array version
template nativeToBE*[N: static int, T: SomeUnsignedInt](input: ptr array[N, T]): array[N, T] {.autoSizeOpt.}=
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])
  output

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# mutable parameter version
# ptr UncheckedArray version
template nativeToBE*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: int): void {.autoSizeOpt.} =
  for i in 0 ..< length:
    nativeToBE(input[i], output[i])

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# return value version
# ptr UncheckedArray version
template nativeToBE*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], length: int): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](length)
  for i in 0 ..< length:
    nativeToBE(input[i], output[i])
  output

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# mutable parameter version
# ptr UncheckedArray and static length version
template nativeToBE*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    nativeToBE(input[i], output[i])

# nativeToBE : native endian to big endian
# warning : input's endian must be native endian
# return value version
# ptr UncheckedArray and static length version
template nativeToBE*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], length: static int): untyped =
  var output: array[length, T]
  unroll(i, 0, length - 1):
    nativeToBE(input[i], output[i])
  output

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# mutable parameter version
# scalar version
template beToNative*[T: SomeUnsignedInt](input: T, output: var T): void {.autoSizeOpt.} =
  when LE:
    swapEndian(input, output)
  else:
    output = input

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# return value version
# scalar version
template beToNative*[T: SomeUnsignedInt](input: T): T {.autoSizeOpt.} =
  var output: T
  when LE:
    swapEndian(input, output)
  else:
    output = input
  output

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# mutable parameter version
# array version
template beToNative*[N: static int, T: SomeUnsignedInt](input: array[N, T], output: var array[N, T]): void {.autoSizeOpt.} =
  when LE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# return value version
# array version
template beToNative*[N: static int, T: SomeUnsignedInt](input: array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  when LE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))
  output

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# mutable parameter version
# openArray version
template beToNative*[T: SomeUnsignedInt](input: openArray[T], output: var openArray[T]): void {.autoSizeOpt.} =
  when LE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], min(input.len, output.len) * sizeof(T))

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# return value version
# openArray version
template beToNative*[T: SomeUnsignedInt](input: openArray[T]): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](input.len)
  when LE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], sizeof(T) * input.len)
  output

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# mutable parameter version
# openArray and static length version
template beToNative*[T: SomeUnsignedInt](input: openArray[T], output: var openArray[T], length: static int): void {.autoSizeOpt.} =
  when LE:
    swapEndian(input, output, length)
  else:
    copyMem(addr output[0], addr input[0], sizeof(T) * length)

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# return value version
# openArray and static length version
template beToNative*[T: SomeUnsignedInt](input: openArray[T], length: static int): untyped =
  var output: array[length, T]
  when LE:
    swapEndian(input, output, length)
  else:
    copyMem(addr output[0], addr input[0], sizeof(T) * length)
  output

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# mutable parameter version
# slicearray version
template beToNative*[N: static int, T: SomeUnsignedInt](input, output: slicearray[N, T]): void {.autoSizeOpt.} =
  when LE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# return value version
# slicearray version
template beToNative*[N: static int, T: SomeUnsignedInt](input: slicearray[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  when LE:
    swapEndian(input, output.toSliceArray(0, N - 1))
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))
  output

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# mutable parameter version
# ptr array version
template beToNative*[N: static int, T: SomeUnsignedInt](input, output: ptr array[N, T]): void {.autoSizeOpt.} =
  when LE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# return value version
# ptr array version
template beToNative*[N: static int, T: SomeUnsignedInt](input: ptr array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  when LE:
    swapEndian(input, addr output)
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# mutable parameter version
# ptr UncheckedArray version
template beToNative*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: int): void {.autoSizeOpt.} =
  when LE:
    swapEndian(input, output, length)
  else:
    copyMem(addr output[0], addr input[0], length * sizeof(T))

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# return value version
# ptr UncheckedArray version
template beToNative*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], length: int): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](length)
  when LE:
    swapEndian(input, cast[ptr UncheckedArray[T]](addr output[0]), length)
  else:
    copyMem(addr output[0], addr input[0], length * sizeof(T))
  output

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# mutable parameter version
# ptr UncheckedArray and static length version
template beToNative*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: static int): void {.autoSizeOpt.} =
  when LE:
    swapEndian(input, output, length)
  else:
    copyMem(addr output[0], addr input[0], length * sizeof(T))

# beToNative : big endian to native endian
# warning : input's endian must be big endian
# return value version
# ptr UncheckedArray and static length version
template beToNative*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], length: static int): untyped =
  var output: array[length, T]
  when LE:
    swapEndian(input, cast[ptr UncheckedArray[T]](addr output[0]), length)
  else:
    copyMem(addr output[0], addr input[0], length * sizeof(T))
  output

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# mutable parameter version
# single variable version
template leToNative*[T: SomeUnsignedInt](input: T, output: var T): void {.autoSizeOpt.} =
  when BE:
    swapEndian(input, output)
  else:
    output = input

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# return value version
# single variable version
template leToNative*[T: SomeUnsignedInt](input: T): T {.autoSizeOpt.} =
  var output: T
  when BE:
    swapEndian(input, output)
  else:
    output = input
  output

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# mutable parameter version
# array version
template leToNative*[N: static int, T: SomeUnsignedInt](input: array[N, T], output: var array[N, T]): void {.autoSizeOpt.} =
  when BE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# return value version
# array version
template leToNative*[N: static int, T: SomeUnsignedInt](input: array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  when BE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))
  output

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# mutable parameter version
# openArray version
template leToNative*[T: SomeUnsignedInt](input: openArray[T], output: var openArray[T]): void {.autoSizeOpt.} =
  when BE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], min(input.len, output.len) * sizeof(T))

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# return value version
# openArray version
template leToNative*[T: SomeUnsignedInt](input: openArray[T]): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](input.len)
  when BE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], sizeof(T) * input.len)
  output

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# mutable parameter version
# openArray and static length version
template leToNative*[T: SomeUnsignedInt](input: openArray[T], output: var openArray[T], length: static int): void {.autoSizeOpt.} =
  when BE:
    swapEndian(input, output, length)
  else:
    copyMem(addr output[0], addr input[0], sizeof(T) * length)

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# return value version
# openArray and static length version
template leToNative*[T: SomeUnsignedInt](input: openArray[T], length: static int): untyped =
  var output: array[length, T]
  when BE:
    swapEndian(input, output, length)
  else:
    copyMem(addr output[0], addr input[0], sizeof(T) * length)
  output

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# mutable parameter version
# slicearray version
template leToNative*[N: static int, T: SomeUnsignedInt](input, output: slicearray[N, T]): void {.autoSizeOpt.} =
  when BE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# return value version
# slicearray version
template leToNative*[N: static int, T: SomeUnsignedInt](input: slicearray[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  when BE:
    swapEndian(input, output.toSliceArray(0, N - 1))
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))
  output

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# mutable parameter version
# ptr array version
template leToNative*[N: static int, T: SomeUnsignedInt](input, output: ptr array[N, T]): void {.autoSizeOpt.} =
  when BE:
    swapEndian(input, output)
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# return value version
# ptr array version
template leToNative*[N: static int, T: SomeUnsignedInt](input: ptr array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  when BE:
    swapEndian(input, addr output)
  else:
    copyMem(addr output[0], addr input[0], N * sizeof(T))
  output

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# mutable parameter version
# ptr UncheckedArray version
template leToNative*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: int): void {.autoSizeOpt.} =
  when BE:
    swapEndian(input, output, length)
  else:
    copyMem(addr output[0], addr input[0], length * sizeof(T))

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# return value version
# ptr UncheckedArray version
template leToNative*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], length: int): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](length)
  when BE:
    swapEndian(input, cast[ptr UncheckedArray[T]](addr output[0]), length)
  else:
    copyMem(addr output[0], addr input[0], length * sizeof(T))
  output

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# mutable parameter version
# ptr UncheckedArray and static length version
template leToNative*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: static int): void {.autoSizeOpt.} =
  when BE:
    swapEndian(input, output, length)
  else:
    copyMem(addr output[0], addr input[0], length * sizeof(T))

# leToNative : little endian to native endian
# warning : input's endian must be little endian
# return value version
# ptr UncheckedArray and static length version
template leToNative*[T: SomeUnsignedInt](input: ptr UncheckedArray[T], length: static int): untyped =
  var output: array[length, T]
  when BE:
    swapEndian(input, cast[ptr UncheckedArray[T]](addr output[0]), length)
  else:
    copyMem(addr output[0], addr input[0], length * sizeof(T))
  output

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# array version
template decodeLE*[C, W: static int, T: Words](input: array[C, uint8], output: var array[W, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output), W)

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# array version
template decodeLE*[C, W: static int, T: Words](input: array[C, uint8]): array[W, T] {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  var output: array[W, T]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output), W)
  output

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# slicearray version
template decodeLE*[C, W: static int, T: Words](input: slicearray[C, uint8], output: slicearray[W, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output), W)

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# slicearray version
template decodeLE*[C, W: static int, T: Words](input: slicearray[C, uint8]): array[W, T] {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  var output: array[W, T]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output), W)
  output

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# openArray version
template decodeLE*[T: Words](input: openArray[uint8], output: var openArray[T]): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< output.len:
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      let size: int = input.len * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), output.len)

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# openArray version
template decodeLE*[T: Words](input: openArray[uint8]): seq[T] {.autoSizeOpt.} =
  const step: int = sizeof(T)
  var output: seq[T] = newSeq[T](input.len div step)

  when defined(nostd):
    for i in 0 ..< output.len:
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      let size: int = input.len * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), output.len)
  output

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# openArray and static length version
template decodeLE*[T: Words](input: openArray[uint8], output: var openArray[T], outputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, outputLen - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      const size: int = outputLen * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), outputLen)

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# openArray and static length version
template decodeLE*[T: Words](input: openArray[uint8], outputLen: static int): untyped =
  var output: array[outputLen, T]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, outputLen - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      const size: int = outputLen * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output), outputLen)
  output

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# ptr array version
template decodeLE*[C, W: static int, T: Words](input: ptr array[C, uint8], output: ptr array[W, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      const size: int = C * sizeof(uint8)
      copyMem(output, input, size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), W)

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# ptr array version
template decodeLE*[C, W: static int, T: Words](input: ptr array[C, uint8]): untyped =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  var output: array[W, T]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], input, size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output), W)
  output

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# ptr UncheckedArray version
template decodeLE*[T: Words](input: ptr UncheckedArray[uint8], output: ptr UncheckedArray[T], W: int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< W:
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      let size: int = W * sizeof(T)
      copyMem(output, input, size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), W)

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# ptr UncheckedArray version
template decodeLE*[T: Words](input: ptr UncheckedArray[uint8], W: int): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](W)

  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< W:
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      let size: int = W * sizeof(T)
      copyMem(addr output[0], input, size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output[0]), W)
  output

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# ptr UncheckedArray and static length version
template decodeLE*[T: Words](input: ptr UncheckedArray[uint8], output: ptr UncheckedArray[T], W: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      const size: int = W * sizeof(T)
      copyMem(output, input, size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), W)

# decodeLE : uint8 array to big uint array by little endian
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# ptr UncheckedArray and static length version
template decodeLE*[T: Words](input: ptr UncheckedArray[uint8], W: static int): untyped =
  var output: array[W, T]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl (b * 8))
  else:
    when LE:
      const size: int = W * sizeof(T)
      copyMem(addr output[0], input, size)
    else:
      leToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output), W)
  output

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# array version
template decodeBE*[C, W: static int, T: Words](input: array[C, uint8], output: var array[W, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output), W)

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# array version
template decodeBE*[C, W: static int, T: Words](input: array[C, uint8]): array[W, T] {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  var output: array[W, T]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output), W)
  output

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# slicearray version
template decodeBE*[C, W: static int, T: Words](input: slicearray[C, uint8], output: slicearray[W, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output), W)

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# slicearray version
template decodeBE*[C, W: static int, T: Words](input: slicearray[C, uint8]): array[W, T] {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  var output: array[W, T]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output), W)
  output

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# openArray version
template decodeBE*[T: Words](input: openArray[uint8], output: var openArray[T]): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< output.len:
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      let size: int = input.len * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), output.len)

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# openArray version
template decodeBE*[T: Words](input: openArray[uint8]): seq[T] {.autoSizeOpt.} =
  const step: int = sizeof(T)
  var output: seq[T] = newSeq[T](input.len div step)

  when defined(nostd):
    for i in 0 ..< output.len:
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      let size: int = input.len * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), output.len)
  output

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# openArray and static length version
template decodeBE*[T: Words](input: openArray[uint8], output: var openArray[T], W: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      const size: int = W * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), W)

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# openArray and static length version
template decodeBE*[T: Words](input: openArray[uint8], W: static int): untyped =
  var output: array[W, T]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      const size: int = W * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output), W)
  output

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# ptr array version
template decodeBE*[C, W: static int, T: Words](input: ptr array[C, uint8], output: ptr array[W, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      const size: int = C * sizeof(uint8)
      copyMem(output, input, size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), W)

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# ptr array version
template decodeBE*[C, W: static int, T: Words](input: ptr array[C, uint8]): untyped =
  static:
    doAssert sizeof(uint8) * C == sizeof(T) * W, "The total size of input and output must be same."

  var output: array[W, T]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], input, size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output), W)
  output

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# ptr UncheckedArray version
template decodeBE*[T: Words](input: ptr UncheckedArray[uint8], output: ptr UncheckedArray[T], W: int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< W:
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      let size: int = W * sizeof(T)
      copyMem(output, input, size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), W)

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# ptr UncheckedArray version
template decodeBE*[T: Words](input: ptr UncheckedArray[uint8], W: int): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](W)

  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< W:
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      let size: int = W * sizeof(T)
      copyMem(addr output[0], input, size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output[0]), W)
  output

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# mutable parameter version
# ptr UncheckedArray and static length version
template decodeBE*[T: Words](input: ptr UncheckedArray[uint8], output: ptr UncheckedArray[T], W: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      const size: int = W * sizeof(T)
      copyMem(output, input, size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), W)

# decodeBE : uint8 array to big uint array by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64 array
# return value version
# ptr UncheckedArray and static length version
template decodeBE*[T: Words](input: ptr UncheckedArray[uint8], W: static int): untyped =
  var output: array[W, T]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      output[i] = T(0)
      unroll(b, 0, step - 1):
        output[i] = output[i] or (T(input[i * step + b]) shl ((step - 1 - b) * 8))
  else:
    when BE:
      const size: int = W * sizeof(T)
      copyMem(addr output[0], input, size)
    else:
      beToNative(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output), W)
  output

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# mutable parameter version
# array version
template encodeLE*[C, W: static int, T: Words](input: array[W, T], output: var array[C, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * W == sizeof(uint8) * C, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), W)

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# return value version
# array version
template encodeLE*[C, W: static int, T: Words](input: array[W, T]): untyped =
  var outputLen: int = W * sizeof(T)
  var output: array[outputLen, uint8]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      const size: int = outputLen * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), W)
  output

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# mutable parameter version
# slicearray version
template encodeLE*[C, W: static int, T: Words](input: slicearray[W, T], output: slicearray[C, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * W == sizeof(uint8) * C, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), W)

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# return value version
# slicearray version
template encodeLE*[W: static int, T: Words](input: slicearray[W, T]): untyped =
  var outputLen: int = sizeof(T) * W
  var output: array[outputLen, uint8]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      const size: int = outputLen * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), W)
  output

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# mutable parameter version
# openArray version
template encodeLE*[T: Words](input: openArray[T], output: var openArray[uint8]): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< input.len:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      let size: int = input.len * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), input.len)

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# return value version
# openArray version
template encodeLE*[T: Words](input: openArray[T]): seq[uint8] {.autoSizeOpt.} =
  const step: int = sizeof(T)
  var output: seq[uint8] = newSeq[uint8](input.len * step)

  when defined(nostd):
    for i in 0 ..< input.len:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      let size: int = input.len * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), input.len)
  output

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# mutable parameter version
# openArray and static length version
template encodeLE*[T: Words](input: openArray[T], output: var openArray[uint8], inputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      const size: int = inputLen * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), inputLen)

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# return value version
# openArray and static length version
template encodeLE*[T: Words](input: openArray[T], inputLen: static int): untyped =
  var output: array[inputLen * sizeof(T), uint8]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      const size: int = inputLen * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), inputLen)
  output

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# mutable parameter version
# ptr array version
template encodeLE*[C, W: static int, T: Words](input: ptr array[W, T], output: ptr array[C, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * W == sizeof(uint8) * C, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      const size: int = C * sizeof(uint8)
      copyMem(output, input, size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), W)

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# return value version
# ptr array version
template encodeLE*[W: static int, T: Words](input: ptr array[W, T]): untyped =
  const outputLen: int = W * sizeof(T)
  var output: array[outputLen, uint8]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      const size: int = outputLen * sizeof(uint8)
      copyMem(addr output[0], input, size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output[0]), W)
  output

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# mutable parameter version
# ptr UncheckedArray version
template encodeLE*[T: Words](input: ptr UncheckedArray[T], output: ptr UncheckedArray[uint8], inputLen: int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< inputLen:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      let size: int = inputLen * sizeof(T)
      copyMem(output, input, size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), inputLen)

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# return value version
# ptr UncheckedArray version
template encodeLE*[T: Words](input: ptr UncheckedArray[T], inputLen: int): seq[uint8] {.autoSizeOpt.} =
  const step: int = sizeof(T)
  var output: seq[uint8] = newSeq[uint8](inputLen * step)

  when defined(nostd):
    for i in 0 ..< inputLen:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      let size: int = inputLen * sizeof(T)
      copyMem(addr output[0], input, size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output[0]), inputLen)
  output

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# mutable parameter version
# ptr UncheckedArray and static length version
template encodeLE*[T: Words](input: ptr UncheckedArray[T], output: ptr UncheckedArray[uint8], inputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      const size: int = inputLen * sizeof(T)
      copyMem(output, input, size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), inputLen)

# encodeLE : big uint array to uint8 array by little endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : little endian uint8 array
# return value version
# ptr UncheckedArray and static length version
template encodeLE*[T: Words](input: ptr UncheckedArray[T], inputLen: static int): untyped =
  const outputLen: int = sizeof(T) * inputLen
  var output: array[outputLen, uint8]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    when LE:
      const size: int = inputLen * sizeof(T)
      copyMem(addr output[0], input, size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output[0]), inputLen)
  output

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# array version
template encodeBE*[C, W: static int, T: Words](input: array[W, T], output: var array[C, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * W == sizeof(uint8) * C, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), W)

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# array version
template encodeBE*[C, W: static int, T: Words](input: array[W, T]): untyped =
  var outputLen: int = W * sizeof(T)
  var output: array[outputLen, uint8]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      const size: int = outputLen * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), W)
  output

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# slicearray version
template encodeBE*[C, W: static int, T: Words](input: slicearray[W, T], output: slicearray[C, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * W == sizeof(uint8) * C, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      const size: int = C * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), W)

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# slicearray version
template encodeBE*[W: static int, T: Words](input: slicearray[W, T]): untyped =
  var outputLen: int = sizeof(T) * W
  var output: array[outputLen, uint8]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      const size: int = outputLen * sizeof(uint8)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), W)
  output

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# openArray version
template encodeBE*[T: Words](input: openArray[T], output: var openArray[uint8]): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< input.len:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      let size: int = input.len * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), input.len)

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# openArray version
template encodeBE*[T: Words](input: openArray[T]): seq[uint8] {.autoSizeOpt.} =
  const step: int = sizeof(T)
  var output: seq[uint8] = newSeq[uint8](input.len * step)

  when defined(nostd):
    for i in 0 ..< input.len:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      let size: int = input.len * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), input.len)
  output

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# openArray and static length version
template encodeBE*[T: Words](input: openArray[T], output: var openArray[uint8], inputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      const size: int = inputLen * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), inputLen)

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# openArray and static length version
template encodeBE*[T: Words](input: openArray[T], inputLen: static int): untyped =
  var output: array[inputLen * sizeof(T), uint8]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      const size: int = inputLen * sizeof(T)
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), inputLen)
  output

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# ptr array version
template encodeBE*[C, W: static int, T: Words](input: ptr array[W, T], output: ptr array[C, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * W == sizeof(uint8) * C, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      const size: int = C * sizeof(uint8)
      copyMem(output, input, size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), W)

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# ptr array version
template encodeBE*[W: static int, T: Words](input: ptr array[W, T]): untyped =
  const outputLen: int = W * sizeof(T)
  var output: array[outputLen, uint8]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, W - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      const size: int = outputLen * sizeof(uint8)
      copyMem(addr output[0], input, size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output[0]), W)
  output

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# ptr UncheckedArray version
template encodeBE*[T: Words](input: ptr UncheckedArray[T], output: ptr UncheckedArray[uint8], inputLen: int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< inputLen:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      let size: int = inputLen * sizeof(T)
      copyMem(output, input, size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), inputLen)

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# ptr UncheckedArray version
template encodeBE*[T: Words](input: ptr UncheckedArray[T], inputLen: int): seq[uint8] {.autoSizeOpt.} =
  const step: int = sizeof(T)
  var output: seq[uint8] = newSeq[uint8](inputLen * step)

  when defined(nostd):
    for i in 0 ..< inputLen:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      let size: int = inputLen * sizeof(T)
      copyMem(addr output[0], input, size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output[0]), inputLen)
  output

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# ptr UncheckedArray and static length version
template encodeBE*[T: Words](input: ptr UncheckedArray[T], output: ptr UncheckedArray[uint8], inputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      const size: int = inputLen * sizeof(T)
      copyMem(output, input, size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](output), inputLen)

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# ptr UncheckedArray and static length version
template encodeBE*[T: Words](input: ptr UncheckedArray[T], inputLen: static int): untyped =
  const outputLen: int = sizeof(T) * inputLen
  var output: array[outputLen, uint8]

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    when BE:
      const size: int = inputLen * sizeof(T)
      copyMem(addr output[0], input, size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](input), cast[ptr UncheckedArray[T]](addr output[0]), inputLen)
  output

# fromBytesLE : uint8 array to big uint
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# array version
template fromBytesLE*[N: static int, T: Words](input: array[N, uint8], output: var T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output = 0
    unroll(b, 0, N - 1):
      output = output or (T(input[b]) shl (b * 8))
  else:
    when LE:
      copyMem(addr output, addr input[0], N)
    else:
      leToNative(cast[T](input), output)

# fromBytesLE : uint8 array to big uint
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# array version
template fromBytesLE*[N: static int](input: array[N, uint8]): untyped =
  type T = getWords(N)
  var output: T

  when defined(nostd):
    output = 0
    unroll(b, 0, N - 1):
      output = output or (T(input[b]) shl (b * 8))
  else:
    when LE:
      copyMem(addr output, addr input[0], N)
    else:
      leToNative(cast[T](input), output)
  output


# fromBytesLE : uint8 array to big uint
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# slicearray version
template fromBytesLE*[N: static int, T: Words](input: slicearray[N, uint8], output: var T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output = 0
    unroll(b, 0, N - 1):
      output = output or (T(input[b]) shl (b * 8))
  else:
    when LE:
      copyMem(addr output, addr input[0], N)
    else:
      leToNative(input.castTo(T)[0], output)


# fromBytesLE : uint8 array to big uint
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# slicearray version
template fromBytesLE*[N: static int, T: Words](input: slicearray[N, uint8]): untyped =
  type T = getWords(N)
  var output: T

  when defined(nostd):
    output = 0
    unroll(b, 0, N - 1):
      output = output or (T(input[b]) shl (b * 8))
  else:
    when LE:
      copyMem(addr output, addr input[0], N)
    else:
      leToNative(input.castTo(T)[0], output)
  output

# fromBytesLE : uint8 array to big uint
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# openArray version
template fromBytesLE*[T: Words](input: openArray[uint8], output: var T): void {.autoSizeOpt.} =
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (T(input[b]) shl (b * 8))
  else:
    when LE:
      copyMem(addr output, addr input[0], sizeof(T))
    else:
      leToNative(cast[ptr T](addr input[0])[], output)

# fromBytesLE : uint8 array to big uint
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# openArray version
template fromBytesLE*(input: openArray[uint8], inputLen: static int): untyped =
  type T = getWords(inputLen)
  var output: T

  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (T(input[b]) shl (b * 8))
  else:
    when LE:
      copyMem(addr output, addr input[0], sizeof(T))
    else:
      leToNative(cast[ptr T](addr input[0])[], output)
  output

# fromBytesLE : uint8 array to big uint
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# ptr array version
template fromBytesLE*[N: static int, T: Words](input: ptr array[N, uint8], output: ptr T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output[] = 0
    unroll(b, 0, sizeof(T) - 1):
      output[] = output[] or (T(input[b]) shl (b * 8))
  else:
    when LE:
      copyMem(output, input, sizeof(T))
    else:
      leToNative(cast[ptr T](input)[], output[])

# fromBytesLE : uint8 array to big uint
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# ptr array version
template fromBytesLE*[N: static int](input: ptr array[N, uint8]): untyped =
  type T = getWords(N)
  var output: T

  when defined(nostd):
    output = 0
    unroll(b, 0, N - 1):
      output = output or (T(input[b]) shl (b * 8))
  else:
    when LE:
      copyMem(addr output, input, N)
    else:
      leToNative(cast[ptr T](input)[], output)
  output

# fromBytesLE : uint8 array to big uint
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# ptr UncheckedArray version
template fromBytesLE*[T: Words](input: ptr UncheckedArray[uint8], output: ptr T): void {.autoSizeOpt.} =
  when defined(nostd):
    output[] = 0
    unroll(b, 0, sizeof(T) - 1):
      output[] = output[] or (T(input[b]) shl (b * 8))
  else:
    when LE:
      copyMem(output, input, sizeof(T))
    else:
      leToNative(cast[ptr T](input)[], output[])

# fromBytesLE : uint8 array to big uint
# warning : input's endian must be little endian
# input : little endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# ptr UncheckedArray version
template fromBytesLE*(input: ptr UncheckedArray[uint8], inputLen: static int): untyped =
  type T = getWords(inputLen)
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, inputLen - 1):
      output = output or (T(input[b]) shl (b * 8))
  else:
    when LE:
      copyMem(addr output, input, inputLen)
    else:
      leToNative(cast[ptr T](input)[], output)
  output

# fromBytesBE : uint8 array to big uint
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# array version
template fromBytesBE*[N: static int, T: Words](input: array[N, uint8], output: var T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output = 0
    unroll(b, 0, N - 1):
      # input[0] is the most significant byte in BE,
      # so it goes to the highest byte position of the word
      output = output or (T(input[b]) shl ((N - 1 - b) * 8))
  else:
    when not LE:
      # BE cpu : memory layout already matches, plain copy
      copyMem(addr output, addr input[0], N)
    else:
      # LE cpu : byte-swap the word via beToNative (endian module)
      beToNative(cast[T](input), output)

# fromBytesBE : uint8 array to big uint
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# array version
template fromBytesBE*[N: static int](input: array[N, uint8]): untyped =
  type T = getWords(N)
  var output: T

  when defined(nostd):
    output = 0
    unroll(b, 0, N - 1):
      output = output or (T(input[b]) shl ((N - 1 - b) * 8))
  else:
    when not LE:
      copyMem(addr output, addr input[0], N)
    else:
      beToNative(cast[T](input), output)
  output


# fromBytesBE : uint8 array to big uint
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# slicearray version
template fromBytesBE*[N: static int, T: Words](input: slicearray[N, uint8], output: var T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output = 0
    unroll(b, 0, N - 1):
      output = output or (T(input[b]) shl ((N - 1 - b) * 8))
  else:
    when not LE:
      copyMem(addr output, addr input[0], N)
    else:
      # castTo : slicearray -> ptr view cast (user's slicearray module)
      beToNative(input.castTo(T)[0], output)


# fromBytesBE : uint8 array to big uint
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# slicearray version
template fromBytesBE*[N: static int](input: slicearray[N, uint8]): untyped =
  # NOTE: original LE code had [N, T: Words] here but T is shadowed by
  # the local `type T` anyway; removed the unused generic param
  type T = getWords(N)
  var output: T

  when defined(nostd):
    output = 0
    unroll(b, 0, N - 1):
      output = output or (T(input[b]) shl ((N - 1 - b) * 8))
  else:
    when not LE:
      copyMem(addr output, addr input[0], N)
    else:
      beToNative(input.castTo(T)[0], output)
  output

# fromBytesBE : uint8 array to big uint
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# openArray version
template fromBytesBE*[T: Words](input: openArray[uint8], output: var T): void {.autoSizeOpt.} =
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (T(input[b]) shl ((sizeof(T) - 1 - b) * 8))
  else:
    when not LE:
      copyMem(addr output, addr input[0], sizeof(T))
    else:
      # reinterpret byte buffer as T then byte-swap (same pattern as LE original)
      beToNative(cast[ptr T](addr input[0])[], output)

# fromBytesBE : uint8 array to big uint
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# openArray version
template fromBytesBE*(input: openArray[uint8], inputLen: static int): untyped =
  type T = getWords(inputLen)
  var output: T

  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (T(input[b]) shl ((sizeof(T) - 1 - b) * 8))
  else:
    when not LE:
      copyMem(addr output, addr input[0], sizeof(T))
    else:
      beToNative(cast[ptr T](addr input[0])[], output)
  output

# fromBytesBE : uint8 array to big uint
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# ptr array version
template fromBytesBE*[N: static int, T: Words](input: ptr array[N, uint8], output: ptr T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output[] = 0
    unroll(b, 0, sizeof(T) - 1):
      output[] = output[] or (T(input[b]) shl ((sizeof(T) - 1 - b) * 8))
  else:
    when not LE:
      copyMem(output, input, sizeof(T))
    else:
      beToNative(cast[ptr T](input)[], output[])

# fromBytesBE : uint8 array to big uint
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# ptr array version
template fromBytesBE*[N: static int](input: ptr array[N, uint8]): untyped =
  type T = getWords(N)
  var output: T

  when defined(nostd):
    output = 0
    unroll(b, 0, N - 1):
      output = output or (T(input[][b]) shl ((N - 1 - b) * 8))  # ptr deref fix, same as above
  else:
    when not LE:
      copyMem(addr output, input, N)
    else:
      beToNative(cast[ptr T](input)[], output)
  output

# fromBytesBE : uint8 array to big uint
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# ptr UncheckedArray version
template fromBytesBE*[T: Words](input: ptr UncheckedArray[uint8], output: ptr T): void {.autoSizeOpt.} =
  when defined(nostd):
    output[] = 0
    unroll(b, 0, sizeof(T) - 1):
      output[] = output[] or (T(input[b]) shl ((sizeof(T) - 1 - b) * 8))
  else:
    when not LE:
      copyMem(output, input, sizeof(T))
    else:
      beToNative(cast[ptr T](input)[], output[])

# fromBytesBE : uint8 array to big uint
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# ptr UncheckedArray version
template fromBytesBE*(input: ptr UncheckedArray[uint8], inputLen: static int): untyped =
  type T = getWords(inputLen)
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, inputLen - 1):
      output = output or (T(input[b]) shl ((inputLen - 1 - b) * 8))
  else:
    when not LE:
      copyMem(addr output, input, inputLen)
    else:
      beToNative(cast[ptr T](input)[], output)
  output

# toBytesLE : big uint to uint8 array by little endian
# warning : output's endian will be little endian
# input : cpu native endian uint16/uint32/uint64
# output : little endian uint8 array
# mutable parameter version
# array version
template toBytesLE*[N: static int, T: BigUint](input: T, output: var array[N, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr (b * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr (b * 8)) and 0xFF)

# toBytesLE : big uint to uint8 array by little endian
# warning : output's endian will be little endian
# input : cpu native endian uint16/uint32/uint64
# output : little endian uint8 array
# return value version
# array version
template toBytesLE*[T: BigUint](input: T): array[sizeof(T), uint8] {.autoSizeOpt.} =
  var output: array[sizeof(T), uint8]
  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr (b * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr (b * 8)) and 0xFF)
  output

# toBytesLE : big uint to uint8 array by little endian
# warning : output's endian will be little endian
# input : cpu native endian uint16/uint32/uint64
# output : little endian uint8 array
# mutable parameter version
# slicearray version
template toBytesLE*[N: static int, T: BigUint](input: T, output: slicearray[N, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr (b * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr (b * 8)) and 0xFF)

# toBytesLE : big uint to uint8 array by little endian
# warning : output's endian will be little endian
# input : cpu native endian uint16/uint32/uint64
# output : little endian uint8 array
# mutable parameter version
# openArray version
template toBytesLE*[T: BigUint](input: T, output: openArray[uint8]): void {.autoSizeOpt.} =
  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr (b * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr (b * 8)) and 0xFF)

# toBytesLE : big uint to uint8 array by little endian
# warning : output's endian will be little endian
# input : cpu native endian uint16/uint32/uint64
# output : little endian uint8 array
# mutable parameter version
# ptr array version
template toBytesLE*[N: static int, T: BigUint](input: ptr T, output: ptr array[N, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr (b * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr (b * 8)) and 0xFF)

# toBytesLE : big uint to uint8 array by little endian
# warning : output's endian will be little endian
# input : cpu native endian uint16/uint32/uint64
# output : little endian uint8 array
# return value version
# ptr array version
template toBytesLE*[T: BigUint](input: ptr T): array[sizeof(T), uint8] {.autoSizeOpt.} =
  var output: array[sizeof(T), uint8]
  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr (b * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr (b * 8)) and 0xFF)
  output

# toBytesLE : big uint to uint8 array by little endian
# warning : output's endian will be little endian
# input : cpu native endian uint16/uint32/uint64
# output : little endian uint8 array
# mutable parameter version
# ptr UncheckedArray version
template toBytesLE*[T: BigUint](input: ptr T, output: ptr UncheckedArray[uint8]): void {.autoSizeOpt.} =
  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr (b * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr (b * 8)) and 0xFF)

# toBytesBE : big uint to uint8 array by big endian
# warning : output's endian will be big endian
# input : cpu native endian uint16/uint32/uint64
# output : big endian uint8 array
# mutable parameter version
# array version
template toBytesBE*[N: static int, T: BigUint](input: T, output: var array[N, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)

# toBytesBE : big uint to uint8 array by big endian
# warning : output's endian will be big endian
# input : cpu native endian uint16/uint32/uint64
# output : big endian uint8 array
# return value version
# array version
template toBytesBE*[T: BigUint](input: T): array[sizeof(T), uint8] {.autoSizeOpt.} =
  var output: array[sizeof(T), uint8]
  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)
  output

# toBytesBE : big uint to uint8 array by big endian
# warning : output's endian will be big endian
# input : cpu native endian uint16/uint32/uint64
# output : big endian uint8 array
# mutable parameter version
# slicearray version
template toBytesBE*[N: static int, T: BigUint](input: T, output: slicearray[N, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)

# toBytesBE : big uint to uint8 array by big endian
# warning : output's endian will be big endian
# input : cpu native endian uint16/uint32/uint64
# output : big endian uint8 array
# mutable parameter version
# openArray version
template toBytesBE*[T: BigUint](input: T, output: openArray[uint8]): void {.autoSizeOpt.} =
  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)

# toBytesBE : big uint to uint8 array by big endian
# warning : output's endian will be big endian
# input : cpu native endian uint16/uint32/uint64
# output : big endian uint8 array
# mutable parameter version
# ptr array version
template toBytesBE*[N: static int, T: BigUint](input: ptr T, output: ptr array[N, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)

# toBytesBE : big uint to uint8 array by big endian
# warning : output's endian will be big endian
# input : cpu native endian uint16/uint32/uint64
# output : big endian uint8 array
# return value version
# ptr array version
template toBytesBE*[T: BigUint](input: ptr T): array[sizeof(T), uint8] {.autoSizeOpt.} =
  var output: array[sizeof(T), uint8]
  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)
  output

# toBytesBE : big uint to uint8 array by big endian
# warning : output's endian will be big endian
# input : cpu native endian uint16/uint32/uint64
# output : big endian uint8 array
# mutable parameter version
# ptr UncheckedArray version
template toBytesBE*[T: BigUint](input: ptr T, output: ptr UncheckedArray[uint8]): void {.autoSizeOpt.} =
  when defined(nostd):
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)
  else:
    const size: int = sizeof(T)
    unroll(b, 0, sizeof(T) - 1):
      output[b] = uint8((input[] shr ((sizeof(T) - 1 - b) * 8)) and 0xFF)


