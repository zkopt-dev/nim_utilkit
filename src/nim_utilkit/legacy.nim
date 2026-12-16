type
  BigUint = concept u
    u is (uint16|uint32|uint64)

template beToNative*[T: BigUint, N: static int](input: array[N, T], output: var array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    beToNative(input[i], output[i])

template beToNative*[T: BigUint, N: static int](input: array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    beToNative(input[i], output[i])
  output

template beToNative*[T: BigUint](input: openArray[T], output: var openArray[T]): void {.autoSizeOpt.} =
  for i in 0 ..< input.len:
    beToNative(input[i], output[i])

template beToNative*[T: BigUint](input: openArray[T]): openArray[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](input.len)
  for i in 0 ..< input.len:
    beToNative(input[i], output[i])
  output

template beToNative*[T: BigUint](input: openArray[T], output: var openArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    beToNative(input[i], output[i])

template beToNative*[T: BigUint](input: openArray[T], length: static int): openArray[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](input.len)
  for i in 0 ..< input.len:
    beToNative(input[i], output[i])
  output

template beToNative*[T: BigUint, N: static int](input, output: slicearray[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    beToNative(input[i], output[i])

template beToNative*[T: BigUint, N: static int](input: slicearray[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    beToNative(input[i], output[i])
  output

template beToNative*[T: BigUint, N: static int](input: ptr array[N, T], output: ptr array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    beToNative(input[i], output[i])

template beToNative*[T: BigUint, N: static int](input: ptr array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    beToNative(input[i], output[i])
  output

template beToNative*[T: BigUint](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: int): void {.autoSizeOpt.} =
  for i in 0 ..< length:
    beToNative(input[i], output[i])

template beToNative*[T: BigUint](input: ptr UncheckedArray[T], length: int): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](length)
  for i in 0 ..< length:
    beToNative(input[i], output[i])
  output

template beToNative*[T: BigUint](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    beToNative(input[i], output[i])

template beToNative*[T: BigUint](input: ptr UncheckedArray[T], length: static int): array[length, T] {.autoSizeOpt.} =
  var output: array[length, T]
  unroll(i, 0, length - 1):
    beToNative(input[i], output[i])
  output


template nativeToLE*[T: BigUint](input: T, output: var T): void {.autoSizeOpt.} =
  when cpuEndian == bigEndian:
    swapEndian(input, output)
  else:
    output = input

template nativeToLE*[T: BigUint](input: T): T {.autoSizeOpt.} =
  var output: T
  when cpuEndian == bigEndian:
    swapEndian(input, output)
  else:
    output = input
  output

template nativeToLE*[T: BigUint, N: static int](input: array[N, T], output: var array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])

template nativeToLE*[T: BigUint, N: static int](input: array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])
  output

template nativeToLE*[T: BigUint](input: openArray[T], output: var openArray[T]): void {.autoSizeOpt.} =
  for i in 0 ..< input.len:
    nativeToLE(input[i], output[i])

template nativeToLE*[T: BigUint](input: openArray[T]): openArray[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](input.len)
  for i in 0 ..< input.len:
    nativeToLE(input[i], output[i])
  output

template nativeToLE*[T: BigUint](input: openArray[T], output: var openArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    nativeToLE(input[i], output[i])

template nativeToLE*[T: BigUint](input: openArray[T], length: static int): openArray[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](input.len)
  for i in 0 ..< input.len:
    nativeToLE(input[i], output[i])
  output

template nativeToLE*[T: BigUint, N: static int](input, output: slicearray[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])

template nativeToLE*[T: BigUint, N: static int](input: slicearray[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])
  output

template nativeToLE*[T: BigUint, N: static int](input: ptr array[N, T], output: ptr array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])

template nativeToLE*[T: BigUint, N: static int](input: ptr array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToLE(input[i], output[i])
  output

template nativeToLE*[T: BigUint](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: int): void {.autoSizeOpt.} =
  for i in 0 ..< length:
    nativeToLE(input[i], output[i])

template nativeToLE*[T: BigUint](input: ptr UncheckedArray[T], length: int): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](length)
  for i in 0 ..< length:
    nativeToLE(input[i], output[i])
  output

template nativeToLE*[T: BigUint](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    nativeToLE(input[i], output[i])

template nativeToLE*[T: BigUint](input: ptr UncheckedArray[T], length: static int): array[length, T] {.autoSizeOpt.} =
  var output: array[length, T]
  unroll(i, 0, length - 1):
    nativeToLE(input[i], output[i])
  output

template nativeToBE*[T: BigUint](input: T, output: var T): void {.autoSizeOpt.} =
  when cpuEndian == littleEndian:
    swapEndian(input, output)
  else:
    output = input

template nativeToBE*[T: BigUint](input: T): T {.autoSizeOpt.} =
  var output: T
  when cpuEndian == littleEndian:
    swapEndian(input, output)
  else:
    output = input
  output

template nativeToBE*[T: BigUint, N: static int](input: array[N, T], output: var array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])

template nativeToBE*[T: BigUint, N: static int](input: array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])
  output

template nativeToBE*[T: BigUint](input: openArray[T], output: var openArray[T]): void {.autoSizeOpt.} =
  for i in 0 ..< input.len:
    nativeToBE(input[i], output[i])

template nativeToBE*[T: BigUint](input: openArray[T]): openArray[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](input.len)
  for i in 0 ..< input.len:
    nativeToBE(input[i], output[i])
  output

template nativeToBE*[T: BigUint](input: openArray[T], output: var openArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    nativeToBE(input[i], output[i])

template nativeToBE*[T: BigUint](input: openArray[T], length: static int): openArray[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](input.len)
  for i in 0 ..< input.len:
    nativeToBE(input[i], output[i])
  output

template nativeToBE*[T: BigUint, N: static int](input, output: slicearray[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])

template nativeToBE*[T: BigUint, N: static int](input: slicearray[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])
  output

template nativeToBE*[T: BigUint, N: static int](input: ptr array[N, T], output: ptr array[N, T]): void {.autoSizeOpt.} =
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])

template nativeToBE*[T: BigUint, N: static int](input: ptr array[N, T]): array[N, T] {.autoSizeOpt.} =
  var output: array[N, T]
  unroll(i, 0, N - 1):
    nativeToBE(input[i], output[i])
  output

template nativeToBE*[T: BigUint](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: int): void {.autoSizeOpt.} =
  for i in 0 ..< length:
    nativeToBE(input[i], output[i])

template nativeToBE*[T: BigUint](input: ptr UncheckedArray[T], length: int): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](length)
  for i in 0 ..< length:
    nativeToBE(input[i], output[i])
  output

template nativeToBE*[T: BigUint](input: ptr UncheckedArray[T], output: ptr UncheckedArray[T], length: static int): void {.autoSizeOpt.} =
  unroll(i, 0, length - 1):
    nativeToBE(input[i], output[i])

template nativeToBE*[T: BigUint](input: ptr UncheckedArray[T], length: static int): array[length, T] {.autoSizeOpt.} =
  var output: array[length, T]
  unroll(i, 0, length - 1):
    nativeToBE(input[i], output[i])
  output

template decodeLE*[N1, N2: static int, T: BigUint](input: array[N1, uint8], output: var array[N2, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output)

template decodeLE*[N1, N2: static int, T: BigUint](input: array[N1, uint8]): array[N2, T] {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."
  var output: array[N2, T]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output)
  output

template decodeLE*[N1, N2: static int, T: BigUint](input: slicearray[N1, uint8], output: slicearray[N2, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output)

template decodeLE*[N1, N2: static int, T: BigUint](input: slicearray[N1, uint8]): array[N2, T] {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."
  var output: array[N2, T]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output)
  output

template decodeLE*[T: BigUint](input: openArray[uint8], output: var openArray[T]): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< output.len:
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    let size: int = input.len * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output)

template decodeLE*[T: BigUint](input: openArray[uint8]): seq[T] {.autoSizeOpt.} =
  const step = sizeof(T)
  var output: seq[T] = newSeq[T](input.len div step)
  when defined(nostd):
    for i in 0 ..< output.len:
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    let size: int = input.len * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output)
  output

template decodeLE*[T: BigUint](input: openArray[uint8], output: var openArray[T], outputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, outputLen - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    const size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output, outputLen)

template decodeLE*[T: BigUint](input: openArray[uint8], output: var openArray[T], outputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, outputLen - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    const size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output, outputLen)

template decodeLE*[T: BigUint](input: openArray[uint8], outputLen: static int): array[outputLen, T] {.autoSizeOpt.} =
  var output: array[outputLen, T]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, outputLen - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    const size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output, outputLen)
  output

template decodeLE*[N1, N2: static int, T: BigUint](input: ptr array[N1, uint8], output: ptr array[N2, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output)

template decodeLE*[N1, N2: static int, T: BigUint](input: ptr array[N1, uint8]): array[N2, T] {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."
  var output: array[N2, T]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output)
  output

template decodeLE*[T: BigUint](input: ptr UncheckedArray[uint8], output: ptr UncheckedArray[T], outputLen: int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< outputLen:
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    let size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output, outputLen)

template decodeLE*[T: BigUint](input: ptr UncheckedArray[uint8], outputLen: int): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](outputLen)
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< outputLen:
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    let size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output, outputLen)
  output

template decodeLE*[T: BigUint](input: ptr UncheckedArray[uint8], output: ptr UncheckedArray[T], outputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, outputLen - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    const size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output, outputLen)

template decodeLE*[T: BigUint](input: ptr UncheckedArray[uint8], outputLen: static int): array[outputLen, T] {.autoSizeOpt.} =
  var output: array[outputLen, T]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, outputLen - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl (b * 8))
  else:
    const size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not LE:
      leToNative(output, output, outputLen)
  output

template decodeBE*[N1, N2: static int, T: BigUint](input: array[N1, uint8], output: var array[N2, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output)

template decodeBE*[N1, N2: static int, T: BigUint](input: array[N1, uint8]): array[N2, T] {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."
  var output: array[N2, T]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output)
  output

template decodeBE*[N1, N2: static int, T: BigUint](input: slicearray[N1, uint8], output: slicearray[N2, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output)

template decodeBE*[N1, N2: static int, T: BigUint](input: slicearray[N1, uint8]): array[N2, T] {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."
  var output: array[N2, T]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output)
  output

template decodeBE*[N1, N2: static int, T: BigUint](input: slicearray[N1, uint8]): array[N2, T] {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."
  var output: array[N2, T]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output)
  output

template decodeBE*[T: BigUint](input: openArray[uint8], output: var openArray[T]): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< output.len:
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    let size: int = input.len * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output)

template decodeBE*[T: BigUint](input: openArray[uint8]): seq[T] {.autoSizeOpt.} =
  const step = sizeof(T)
  var output: seq[T] = newSeq[T](input.len div step)
  when defined(nostd):
    for i in 0 ..< output.len:
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    let size: int = input.len * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output)
  output

template decodeBE*[T: BigUint](input: openArray[uint8], output: var openArray[T], outputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, outputLen - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    const size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output, outputLen)

template decodeBE*[T: BigUint](input: openArray[uint8], outputLen: static int): array[outputLen, T] {.autoSizeOpt.} =
  var output: array[outputLen, T]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, outputLen - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    const size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output, outputLen)
  output

template decodeBE*[N1, N2: static int, T: BigUint](input: ptr array[N1, uint8], output: ptr array[N2, T]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output)

template decodeBE*[N1, N2: static int, T: BigUint](input: ptr array[N1, uint8]): array[N2, T] {.autoSizeOpt.} =
  static:
    doAssert sizeof(uint8) * N1 == sizeof(T) * N2, "The total size of input and output must be same."
  var output: array[N2, T]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N2 - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    const size: int = N1 * sizeof(uint8)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output)
  output

template decodeBE*[T: BigUint](input: ptr UncheckedArray[uint8], output: ptr UncheckedArray[T], outputLen: int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< outputLen:
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    let size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output, outputLen)

template decodeBE*[T: BigUint](input: ptr UncheckedArray[uint8], output: ptr UncheckedArray[T], outputLen: int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< outputLen:
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    let size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output, outputLen)

template decodeBE*[T: BigUint](input: ptr UncheckedArray[uint8], outputLen: int): seq[T] {.autoSizeOpt.} =
  var output: seq[T] = newSeq[T](outputLen)
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< outputLen:
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    let size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output, outputLen)
  output

template decodeBE*[T: BigUint](input: ptr UncheckedArray[uint8], output: ptr UncheckedArray[T], outputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, outputLen - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    const size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output, outputLen)

template decodeBE*[T: BigUint](input: ptr UncheckedArray[uint8], outputLen: static int): array[outputLen, T] {.autoSizeOpt.} =
  var output: array[outputLen, T]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, outputLen - 1):
      output[i] = 0
      unroll(b, 0, step - 1):
        output[i] = output[i] or (input[i * step + b].T shl ((step - 1 - b) * 8))
  else:
    const size: int = outputLen * sizeof(T)
    copyMem(addr output[0], addr input[0], size)
    when not BE:
      beToNative(output, output, outputLen)
  output

template encodeLE*[N1, N2: static int, T: BigUint](input: array[N1, T], output: var array[N2, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(addr input[0], cast[ptr array[N1, T]](addr output[0]))

template encodeLE*[N1, N2: static int, T: BigUint](input: array[N1, T]): array[N2, uint8] {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."
  var output: array[N2, uint8]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(addr input[0], cast[ptr array[N1, T]](addr output[0]))
  output

template encodeLE*[N1, N2: static int, T: BigUint](input: slicearray[N1, T], output: slicearray[N2, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(input, output.castTo(T))

template encodeLE*[N1, N2: static int, T: BigUint](input: slicearray[N1, T]): array[N2, uint8] {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."
  var output: array[N2, uint8]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(addr input[0], cast[ptr array[N1, T]](addr output[0]))
  output

template encodeLE*[T: BigUint](input: openArray[T], output: var openArray[uint8]): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< input.len:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    let size: int = input.len * sizeof(T)
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), input.len)

template encodeLE*[T: BigUint](input: openArray[T]): seq[uint8] {.autoSizeOpt.} =
  const step = sizeof(T)
  var output: seq[uint8] = newSeq[uint8](input.len * step)
  when defined(nostd):
    for i in 0 ..< input.len:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    let size: int = input.len * step
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), input.len)
  output

template encodeLE*[T: BigUint](input: openArray[T], output: var openArray[uint8], inputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    const size: int = inputLen * sizeof(T)
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), inputLen)

template encodeLE*[T: BigUint](input: openArray[T], inputLen: static int): array[inputLen * sizeof(T), uint8] {.autoSizeOpt.} =
  var output: array[inputLen * sizeof(T), uint8]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    const size: int = inputLen * sizeof(T)
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), inputLen)
  output

template encodeLE*[N1, N2: static int, T](input: ptr array[N1, T], output: ptr array[N2, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(input, cast[ptr array[N1, T]](addr output[0]))

template encodeLE*[N1, N2: static int, T](input: ptr array[N1, T]): array[N2, uint8] {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."
  var output: array[N2, uint8]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(input, cast[ptr array[N1, T]](addr output[0]))
  output

template encodeLE*[T](input: ptr UncheckedArray[T], output: ptr UncheckedArray[uint8], inputLen: int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< inputLen:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    let size: int = inputLen * sizeof(T)
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(input, cast[ptr UncheckedArray[T]](addr output[0]), inputLen)

template encodeLE*[T](input: ptr UncheckedArray[T], inputLen: int): seq[uint8] {.autoSizeOpt.} =
  const step = sizeof(T)
  var output: seq[uint8] = newSeq[uint8](inputLen * step)
  when defined(nostd):
    for i in 0 ..< inputLen:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    let size: int = inputLen * step
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(input, cast[ptr UncheckedArray[T]](addr output[0]), inputLen)
  output

template encodeLE*[T](input: ptr UncheckedArray[T], output: ptr UncheckedArray[uint8], inputLen: static int): void {.autoSizeOpt.} =
  const step: int = sizeof(T)

  when defined(nostd):
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    const size: int = inputLen * sizeof(T)
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(input, cast[ptr UncheckedArray[T]](addr output[0]), inputLen)

template encodeLE*[T](input: ptr UncheckedArray[T], inputLen: static int): array[inputLen * sizeof(T), uint8] {.autoSizeOpt.} =
  const step = sizeof(T)
  var output: array[inputLen * step, uint8]
  when defined(nostd):
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr (b * 8)) and 0xFF)
  else:
    const size: int = inputLen * step
    when LE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToLE(input, cast[ptr UncheckedArray[T]](addr output[0]), inputLen)
  output


# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# array version
template encodeBE*[N1, N2: static int, T: BigUint](input: array[N1, T], output: var array[N2, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(addr input, cast[ptr array[N1, T]](addr output[0]))

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# array version
template encodeBE*[N1, N2: static int, T: BigUint](input: array[N1, T]): array[N2, uint8] {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."
  var output: array[N2, uint8]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(addr input[0], cast[ptr array[N1, T]](addr output[0]))
  output

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# slicearray version
template encodeBE*[N1, N2: static int, T: BigUint](input: slicearray[N1, T], output: slicearray[N2, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(input, output.castTo(T))

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# slicearray version
template encodeBE*[N1, N2: static int, T: BigUint](input: slicearray[N1, T]): array[N2, uint8] {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."
  var output: array[N2, uint8]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(addr input[0], cast[ptr array[N1, T]](addr output[0]))
  output

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# openArray version
template encodeBE*[T: BigUint](input: openArray[T], output: var openArray[uint8]): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< input.len:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    let size: int = input.len * sizeof(T)
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), input.len)

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# openArray version
template encodeBE*[T: BigUint](input: openArray[T]): seq[uint8] {.autoSizeOpt.} =
  const step = sizeof(T)
  var output: seq[uint8] = newSeq[uint8](input.len * step)
  when defined(nostd):
    for i in 0 ..< input.len:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    let size: int = input.len * step
    when BE:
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
template encodeBE*[T: BigUint](input: openArray[T], output: var openArray[uint8], inputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    const size: int = inputLen * sizeof(T)
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(cast[ptr UncheckedArray[T]](addr input[0]), cast[ptr UncheckedArray[T]](addr output[0]), inputLen)

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# openArray and static length version
template encodeBE*[T: BigUint](input: openArray[T], inputLen: static int): array[inputLen * sizeof(T), uint8] {.autoSizeOpt.} =
  var output: array[inputLen * sizeof(T), uint8]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    const size: int = inputLen * sizeof(T)
    when BE:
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
template encodeBE*[N1, N2: static int, T](input: ptr array[N1, T], output: ptr array[N2, uint8]): void {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."

  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(input, cast[ptr array[N1, T]](addr output[0]))

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# ptr array version
template encodeBE*[N1, N2: static int, T](input: ptr array[N1, T]): array[N2, uint8] {.autoSizeOpt.} =
  static:
    doAssert sizeof(T) * N1 == sizeof(uint8) * N2, "The total size of input and output must be same."
  var output: array[N2, uint8]
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, N1 - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    const size: int = N2 * sizeof(uint8)
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(input, cast[ptr array[N1, T]](addr output[0]))
  output

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# ptr UncheckedArray version
template encodeBE*[T](input: ptr UncheckedArray[T], output: ptr UncheckedArray[uint8], inputLen: int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    for i in 0 ..< inputLen:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    let size: int = inputLen * sizeof(T)
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(input, cast[ptr UncheckedArray[T]](addr output[0]), inputLen)

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# ptr UncheckedArray version
template encodeBE*[T](input: ptr UncheckedArray[T], inputLen: int): seq[uint8] {.autoSizeOpt.} =
  const step = sizeof(T)
  var output: seq[uint8] = newSeq[uint8](inputLen * step)
  when defined(nostd):
    for i in 0 ..< inputLen:
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    let size: int = inputLen * step
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(input, cast[ptr UncheckedArray[T]](addr output[0]), inputLen)
  output

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# mutable parameter version
# ptr UncheckedArray and static length version
template encodeBE*[T](input: ptr UncheckedArray[T], output: ptr UncheckedArray[uint8], inputLen: static int): void {.autoSizeOpt.} =
  when defined(nostd):
    const step: int = sizeof(T)
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    const size: int = inputLen * sizeof(T)
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(input, cast[ptr UncheckedArray[T]](addr output[0]), inputLen)

# encodeBE : big uint array to uint8 array by big endian
# warning : input's endian must be native endian
# input : cpu native endian uint16/uint32/uint64 array
# output : big endian uint8 array
# return value version
# ptr UncheckedArray and static length version
template encodeBE*[T](input: ptr UncheckedArray[T], inputLen: static int): array[inputLen * sizeof(T), uint8] {.autoSizeOpt.} =
  const step = sizeof(T)
  var output: array[inputLen * step, uint8]
  when defined(nostd):
    unroll(i, 0, inputLen - 1):
      unroll(b, 0, step - 1):
        output[i * step + b] = uint8((input[i] shr ((step - b - 1) * 8)) and 0xFF)
  else:
    const size: int = inputLen * step
    when BE:
      copyMem(addr output[0], addr input[0], size)
    else:
      nativeToBE(input, cast[ptr UncheckedArray[T]](addr output[0]), inputLen)
  output

template fromBytesLE*[T: BigUint, N: static int](input: array[N, uint8], output: var T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl (b * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not LE:
      leToNative(output, output)

template fromBytesLE*[T: BigUint, N: static int](input: array[N, uint8]): T {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl (b * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not LE:
      leToNative(output, output)
  output

template fromBytesLE*[T: BigUint, N: static int](input: slicearray[N, uint8], output: var T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl (b * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not LE:
      leToNative(output, output)

template fromBytesLE*[T: BigUint, N: static int](input: slicearray[N, uint8]): T {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl (b * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not LE:
      leToNative(output, output)
  output

template fromBytesLE*[T: BigUint](input: openArray[uint8], output: var T): void {.autoSizeOpt.} =
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl (b * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not LE:
      leToNative(output, output)

template fromBytesLE*[T: BigUint](input: openArray[uint8]): T {.autoSizeOpt.} =
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl (b * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not LE:
      leToNative(output, output)
  output

template fromBytesLE*[T: BigUint, N: static int](input: ptr array[N, uint8], output: ptr T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output[] = 0
    unroll(b, 0, sizeof(T) - 1):
      output[] = output[] or (input[b].T shl (b * 8))
  else:
    const size: int = sizeof(T)
    copyMem(output, input, size)
    when not LE:
      leToNative(output, output)

template fromBytesLE*[T: BigUint, N: static int](input: ptr array[N, uint8]): T {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl (b * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, input, size)
    when not LE:
      leToNative(output, output)
  output

template fromBytesLE*[T: BigUint](input: ptr UncheckedArray[uint8], output: ptr T): void {.autoSizeOpt.} =
  when defined(nostd):
    output[] = 0
    unroll(b, 0, sizeof(T) - 1):
      output[] = output[] or (input[b].T shl (b * 8))
  else:
    const size: int = sizeof(T)
    copyMem(output, input, size)
    when not LE:
      leToNative(output, output)

template fromBytesLE*[T: BigUint](input: ptr UncheckedArray[uint8]): T {.autoSizeOpt.} =
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl (b * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, input, size)
    when not LE:
      leToNative(output, output)
  output

# fromBytesBE : uint8 array to big uint by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# array version
template fromBytesBE*[T: BigUint, N: static int](input: array[N, uint8], output: var T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl ((sizeof(T) - 1 - b) * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not BE:
      beToNative(output, output)

# fromBytesBE : uint8 array to big uint by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# array version
template fromBytesBE*[T: BigUint, N: static int](input: array[N, uint8]): T {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl ((sizeof(T) - 1 - b) * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not BE:
      beToNative(output, output)
  output

# fromBytesBE : uint8 array to big uint by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# slicearray version
template fromBytesBE*[T: BigUint, N: static int](input: slicearray[N, uint8], output: var T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl ((sizeof(T) - 1 - b) * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not BE:
      beToNative(output, output)

# fromBytesBE : uint8 array to big uint by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# slicearray version
template fromBytesBE*[T: BigUint, N: static int](input: slicearray[N, uint8]): T {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl ((sizeof(T) - 1 - b) * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not BE:
      beToNative(output, output)
  output

# fromBytesBE : uint8 array to big uint by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# openArray version
template fromBytesBE*[T: BigUint](input: openArray[uint8], output: var T): void {.autoSizeOpt.} =
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl ((sizeof(T) - 1 - b) * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not BE:
      beToNative(output, output)

# fromBytesBE : uint8 array to big uint by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# openArray version
template fromBytesBE*[T: BigUint](input: openArray[uint8]): T {.autoSizeOpt.} =
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl ((sizeof(T) - 1 - b) * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, addr input[0], size)
    when not BE:
      beToNative(output, output)
  output

# fromBytesBE : uint8 array to big uint by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# ptr array version
template fromBytesBE*[T: BigUint, N: static int](input: ptr array[N, uint8], output: ptr T): void {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."

  when defined(nostd):
    output[] = 0
    unroll(b, 0, sizeof(T) - 1):
      output[] = output[] or (input[b].T shl ((sizeof(T) - 1 - b) * 8))
  else:
    const size: int = sizeof(T)
    copyMem(output, input, size)
    when not BE:
      beToNative(output, output)

# fromBytesBE : uint8 array to big uint by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# ptr array version
template fromBytesBE*[T: BigUint, N: static int](input: ptr array[N, uint8]): T {.autoSizeOpt.} =
  static:
    doAssert N == sizeof(T), "The total size of input and output must be same."
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl ((sizeof(T) - 1 - b) * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, input, size)
    when not BE:
      beToNative(output, output)
  output

# fromBytesBE : uint8 array to big uint by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# mutable parameter version
# ptr UncheckedArray version
template fromBytesBE*[T: BigUint](input: ptr UncheckedArray[uint8], output: ptr T): void {.autoSizeOpt.} =
  when defined(nostd):
    output[] = 0
    unroll(b, 0, sizeof(T) - 1):
      output[] = output[] or (input[b].T shl ((sizeof(T) - 1 - b) * 8))
  else:
    const size: int = sizeof(T)
    copyMem(output, input, size)
    when not BE:
      beToNative(output, output)

# fromBytesBE : uint8 array to big uint by big endian
# warning : input's endian must be big endian
# input : big endian uint8 array
# output : cpu native endian uint16/uint32/uint64
# return value version
# ptr UncheckedArray version
template fromBytesBE*[T: BigUint](input: ptr UncheckedArray[uint8]): T {.autoSizeOpt.} =
  var output: T
  when defined(nostd):
    output = 0
    unroll(b, 0, sizeof(T) - 1):
      output = output or (input[b].T shl ((sizeof(T) - 1 - b) * 8))
  else:
    const size: int = sizeof(T)
    copyMem(addr output, input, size)
    when not BE:
      beToNative(output, output)
  output
