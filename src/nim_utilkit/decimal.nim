import strutils

type
  decimal32* = object
    value*: int32
    point*: int8

  decimal64* = object
    value*: int64
    point*: int8

  SomeDecimal* = concept x
    x is (decimal32|decimal64)

# =============================================================================
# Internal helpers
# =============================================================================

func pow10i32*(n: int): int32 {.inline.} =
  var r: int32 = 1
  for i in 0 ..< n: r *= 10'i32
  r

func pow10i64*(n: int): int64 {.inline.} =
  var r: int64 = 1
  for i in 0 ..< n: r *= 10'i64
  r

func align32*(a, b: decimal32): tuple[av, bv: int32; p: int8] {.inline.} =
  if a.point == b.point: return (a.value, b.value, a.point)
  if a.point > b.point:
    return (a.value, b.value * pow10i32(int(a.point - b.point)), a.point)
  else:
    return (a.value * pow10i32(int(b.point - a.point)), b.value, b.point)

func align64*(a, b: decimal64): tuple[av, bv: int64; p: int8] {.inline.} =
  if a.point == b.point: return (a.value, b.value, a.point)
  if a.point > b.point:
    return (a.value, b.value * pow10i64(int(a.point - b.point)), a.point)
  else:
    return (a.value * pow10i64(int(b.point - a.point)), b.value, b.point)

# =============================================================================
# decimal32
# =============================================================================

func `+`*(a, b: decimal32): decimal32 =
  let (av, bv, p) = align32(a, b)
  decimal32(value: av + bv, point: p)

func `-`*(a, b: decimal32): decimal32 =
  let (av, bv, p) = align32(a, b)
  decimal32(value: av - bv, point: p)

func `*`*(a, b: decimal32): decimal32 =
  decimal32(value: a.value * b.value, point: a.point + b.point)

func `div`*(a, b: decimal32): decimal32 =
  doAssert b.value != 0, "decimal32 div by zero"
  let extra = 8
  let num = int64(a.value) * pow10i64(extra)
  let q = num div int64(b.value)
  decimal32(value: int32(q), point: a.point - int8(extra))

func `mod`*(a, b: decimal32): decimal32 =
  doAssert b.value != 0, "decimal32 mod by zero"
  let (av, bv, p) = align32(a, b)
  decimal32(value: av mod bv, point: p)

func `==`*(a, b: decimal32): bool =
  let (av, bv, _) = align32(a, b); av == bv

func `<`*(a, b: decimal32): bool =
  let (av, bv, _) = align32(a, b); av < bv

func `<=`*(a, b: decimal32): bool = not (b < a)
func `>`*(a, b: decimal32): bool = b < a
func `>=`*(a, b: decimal32): bool = not (a < b)
func `!=`*(a, b: decimal32): bool = not (a == b)

func min*(a, b: decimal32): decimal32 =
  if a <= b: a else: b

func max*(a, b: decimal32): decimal32 =
  if a >= b: a else: b

func `-`*(a: decimal32): decimal32 =
  decimal32(value: -a.value, point: a.point)

# =============================================================================
# decimal64
# =============================================================================

func `+`*(a, b: decimal64): decimal64 =
  let (av, bv, p) = align64(a, b)
  decimal64(value: av + bv, point: p)

func `-`*(a, b: decimal64): decimal64 =
  let (av, bv, p) = align64(a, b)
  decimal64(value: av - bv, point: p)

func `*`*(a, b: decimal64): decimal64 =
  decimal64(value: a.value * b.value, point: a.point + b.point)

func `div`*(a, b: decimal64): decimal64 =
  doAssert b.value != 0, "decimal64 div by zero"
  let extra = 8
  let num = a.value * pow10i64(extra)
  let q = num div b.value
  decimal64(value: q, point: a.point - int8(extra))

func `mod`*(a, b: decimal64): decimal64 =
  doAssert b.value != 0, "decimal64 mod by zero"
  let (av, bv, p) = align64(a, b)
  decimal64(value: av mod bv, point: p)

func `==`*(a, b: decimal64): bool =
  let (av, bv, _) = align64(a, b); av == bv

func `<`*(a, b: decimal64): bool =
  let (av, bv, _) = align64(a, b); av < bv

func `<=`*(a, b: decimal64): bool = not (b < a)
func `>`*(a, b: decimal64): bool = b < a
func `>=`*(a, b: decimal64): bool = not (a < b)
func `!=`*(a, b: decimal64): bool = not (a == b)

func min*(a, b: decimal64): decimal64 =
  if a <= b: a else: b

func max*(a, b: decimal64): decimal64 =
  if a >= b: a else: b

func `-`*(a: decimal64): decimal64 =
  decimal64(value: -a.value, point: a.point)


func toDecimal32*(s: string): decimal32 =
  var i = 0
  var neg = false

  if s.len > 0 and s[0] == '-':
    neg = true
    i = 1
  elif s.len > 0 and s[0] == '+':
    i = 1

  var v: int32 = 0
  var fracDigits: int8 = 0
  var seenDot = false

  while i < s.len:
    let c = s[i]
    if c == '.':
      doAssert not seenDot, "parseDecimal32: multiple dots in " & s
      seenDot = true
    elif c >= '0' and c <= '9':
      v = v * 10'i32 + int32(ord(c) - ord('0'))
      if seenDot:
        inc fracDigits
    else:
      doAssert false, "parseDecimal32: invalid char '" & $c & "' in " & s
    inc i

  if neg: v = -v
  result = decimal32(value: v, point: -fracDigits)

func toDecimal64*(s: string): decimal64 =
  var i = 0
  var neg = false

  if s.len > 0 and s[0] == '-':
    neg = true
    i = 1
  elif s.len > 0 and s[0] == '+':
    i = 1

  var v: int64 = 0
  var fracDigits: int8 = 0
  var seenDot = false

  while i < s.len:
    let c = s[i]
    if c == '.':
      doAssert not seenDot, "parseDecimal64: multiple dots in " & s
      seenDot = true
    elif c >= '0' and c <= '9':
      v = v * 10'i64 + int64(ord(c) - ord('0'))
      if seenDot:
        inc fracDigits
    else:
      doAssert false, "parseDecimal64: invalid char '" & $c & "' in " & s
    inc i

  if neg: v = -v
  result = decimal64(value: v, point: -fracDigits)

func `$`*(a: decimal32): string =
  if a.value == 0: return "0"

  var neg = false
  var v = a.value
  if v < 0:
    neg = true
    v = -v

  let digits = $v
  let p = int(a.point)

  if p >= 0:
    result = digits & repeat('0', p)
  else:
    let fracLen = -p
    if digits.len <= fracLen:
      result = "0." & repeat('0', fracLen - digits.len) & digits
    else:
      let intPart = digits[0 ..< digits.len - fracLen]
      let fracPart = digits[digits.len - fracLen .. ^1]
      result = intPart & "." & fracPart

  if neg:
    result = "-" & result

func `$`*(a: decimal64): string =
  if a.value == 0: return "0"

  var neg = false
  var v = a.value
  if v < 0:
    neg = true
    v = -v

  let digits = $v
  let p = int(a.point)

  if p >= 0:
    result = digits & repeat('0', p)
  else:
    let fracLen = -p
    if digits.len <= fracLen:
      result = "0." & repeat('0', fracLen - digits.len) & digits
    else:
      let intPart = digits[0 ..< digits.len - fracLen]
      let fracPart = digits[digits.len - fracLen .. ^1]
      result = intPart & "." & fracPart

  if neg:
    result = "-" & result

func abs*(a: decimal32): decimal32 {.inline.} =
  doAssert a.value != low(int32), "decimal32 abs overflow"
  decimal32(value: (if a.value < 0: -a.value else: a.value), point: a.point)

func abs*(a: decimal64): decimal64 {.inline.} =
  doAssert a.value != low(int64), "decimal64 abs overflow"
  decimal64(value: (if a.value < 0: -a.value else: a.value), point: a.point)

func pow*(a: decimal32, n: int): decimal32 =
  doAssert n != low(int), "decimal32 pow: exponent overflow"

  if n == 0:
    return decimal32(value: 1, point: 0)

  if n < 0:
    return decimal32(value: 1, point: 0) div pow(a, -n)

  var base = a
  var e = n
  var acc = decimal32(value: 1, point: 0)

  while e > 0:
    if (e and 1) != 0:
      acc = acc * base
    e = e shr 1
    if e > 0:
      base = base * base

  acc

func pow*(a: decimal64, n: int): decimal64 =
  doAssert n != low(int), "decimal64 pow: exponent overflow"

  if n == 0:
    return decimal64(value: 1, point: 0)

  if n < 0:
    return decimal64(value: 1, point: 0) div pow(a, -n)

  var base = a
  var e = n
  var acc = decimal64(value: 1, point: 0)

  while e > 0:
    if (e and 1) != 0:
      acc = acc * base
    e = e shr 1
    if e > 0:
      base = base * base

  acc

func toDecimal32*(v: int): decimal32 =
  decimal32(value: int32(v), point: 0)

func toDecimal64*(v: int): decimal64 =
  decimal64(value: int64(v), point: 0)

func toDecimal32*(v: int32): decimal32 =
  decimal32(value: v, point: 0)

func toDecimal64*(v: int64): decimal64 =
  decimal64(value: v, point: 0)
