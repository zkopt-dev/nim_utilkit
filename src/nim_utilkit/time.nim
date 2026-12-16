import strutils

type
  Year* = distinct int
  Month* = distinct int
  Week* = distinct int
  Day* = distinct int
  Hour* = distinct int
  Minute* = distinct int
  Second* = distinct int
  MiliSecond* = distinct int
  MicroSecond* = distinct int
  NanoSecond* = distinct int

  TimeUnit* = concept t
    t is (Year|Month|Week|Day|Hour|Minute|Second|MiliSecond|MicroSecond|NanoSecond)

  Time* = object
    year*: Year
    month*: Month
    day*: Day
    hour*: Hour
    minute*: Minute
    second*: Second
    milisecond*: MiliSecond
    microsecond*: MicroSecond
    nanosecond*: NanoSecond

  UnixSec* = distinct int64
  UnixMs* = distinct int64
  FileTime* = distinct int64

  TimeData* = concept t
    t is (Time|UnixSec|UnixMs)

  TimeInteger* = concept t
    t is (UnixSec|UnixMs|TimeUnit)

  TimeZone* = enum
    tz_UTCm1200 = -720   # UTC-12:00 (Baker Island)
    tz_UTCm1100 = -660   # UTC-11:00 (American Samoa)
    tz_UTCm1000 = -600   # UTC-10:00 (Honolulu)
    tz_UTCm0930 = -570   # UTC-09:30 (Marquesas Islands)
    tz_UTCm0900 = -540   # UTC-09:00 (Anchorage)
    tz_UTCm0800 = -480   # UTC-08:00 (Los Angeles, Vancouver)
    tz_UTCm0700 = -420   # UTC-07:00 (Denver, Phoenix)
    tz_UTCm0600 = -360   # UTC-06:00 (Chicago, Mexico City, Alberta ABT)
    tz_UTCm0500 = -300   # UTC-05:00 (New York, Toronto, Bogotá)
    tz_UTCm0430 = -270   # UTC-04:30 (historical Venezuela)
    tz_UTCm0400 = -240   # UTC-04:00 (Santiago winter, Caracas, Halifax)
    tz_UTCm0330 = -210   # UTC-03:30 (St. John's Newfoundland)
    tz_UTCm0300 = -180   # UTC-03:00 (São Paulo, Buenos Aires, Paraguay)
    tz_UTCm0200 = -120   # UTC-02:00 (South Georgia)
    tz_UTCm0100 = -60    # UTC-01:00 (Azores, Cape Verde)
    tz_UTCp0000 = 0      # UTC+00:00 (London, Dublin, Lisbon, Casablanca)
    tz_UTCp0100 = 60     # UTC+01:00 (Paris, Berlin, Lagos)
    tz_UTCp0200 = 120    # UTC+02:00 (Cairo, Helsinki, Johannesburg)
    tz_UTCp0300 = 180    # UTC+03:00 (Moscow, Istanbul, Riyadh)
    tz_UTCp0330 = 210    # UTC+03:30 (Tehran)
    tz_UTCp0400 = 240    # UTC+04:00 (Dubai, Baku)
    tz_UTCp0430 = 270    # UTC+04:30 (Kabul)
    tz_UTCp0500 = 300    # UTC+05:00 (Karachi, Tashkent)
    tz_UTCp0530 = 330    # UTC+05:30 (Delhi, Mumbai, Colombo)
    tz_UTCp0545 = 345    # UTC+05:45 (Kathmandu)
    tz_UTCp0600 = 360    # UTC+06:00 (Dhaka, Almaty)
    tz_UTCp0630 = 390    # UTC+06:30 (Yangon, Cocos Islands)
    tz_UTCp0700 = 420    # UTC+07:00 (Bangkok, Jakarta, Ho Chi Minh)
    tz_UTCp0800 = 480    # UTC+08:00 (Beijing, Singapore, Perth)
    tz_UTCp0845 = 525    # UTC+08:45 (Eucla)
    tz_UTCp0900 = 540    # UTC+09:00 (Tokyo, Seoul, Pyongyang)
    tz_UTCp0930 = 570    # UTC+09:30 (Adelaide, Darwin)
    tz_UTCp1000 = 600    # UTC+10:00 (Sydney, Melbourne, Guam)
    tz_UTCp1030 = 630    # UTC+10:30 (Lord Howe Island standard)
    tz_UTCp1100 = 660    # UTC+11:00 (Nouméa, Solomon Islands)
    tz_UTCp1200 = 720    # UTC+12:00 (Auckland, Fiji)
    tz_UTCp1245 = 765    # UTC+12:45 (Chatham Islands)
    tz_UTCp1300 = 780    # UTC+13:00 (Samoa, Tonga, Tokelau)
    tz_UTCp1400 = 840    # UTC+14:00 (Line Islands, Kiribati)

  CitiNation* = enum
    cn_Beijing_China
    cn_Shanghai_China
    cn_Tokyo_Japan
    cn_Seoul_SouthKorea
    cn_Pyongyang_NorthKorea
    cn_HongKong_China
    cn_Taipei_Taiwan
    cn_Singapore_Singapore
    cn_KualaLumpur_Malaysia
    cn_Manila_Philippines
    cn_Jakarta_Indonesia
    cn_Bangkok_Thailand
    cn_HoChiMinh_Vietnam
    cn_Dhaka_Bangladesh
    cn_Kolkata_India
    cn_Mumbai_India
    cn_Colombo_SriLanka
    cn_Kathmandu_Nepal
    cn_Yangon_Myanmar
    cn_Karachi_Pakistan
    cn_Tashkent_Uzbekistan
    cn_Astana_Kazakhstan
    cn_Almaty_Kazakhstan
    cn_Dubai_UAE
    cn_Riyadh_SaudiArabia
    cn_Tehran_Iran
    cn_Kabul_Afghanistan
    cn_Moscow_Russia
    cn_Istanbul_Turkey
    cn_Cairo_Egypt
    cn_Johannesburg_SouthAfrica
    cn_Lagos_Nigeria
    cn_London_UK
    cn_Dublin_Ireland
    cn_Lisbon_Portugal
    cn_Casablanca_Morocco
    cn_Paris_France
    cn_Berlin_Germany
    cn_Rome_Italy
    cn_Madrid_Spain
    cn_Warsaw_Poland
    cn_Athens_Greece
    cn_Helsinki_Finland
    cn_Kyiv_Ukraine
    cn_NewYork_USA
    cn_Chicago_USA
    cn_Denver_USA
    cn_LosAngeles_USA
    cn_Anchorage_USA
    cn_Honolulu_USA
    cn_Toronto_Canada
    cn_Winnipeg_Canada
    cn_Regina_Canada
    cn_Edmonton_Canada
    cn_Vancouver_Canada
    cn_StJohns_Canada
    cn_Halifax_Canada
    cn_Whitehorse_Canada
    cn_MexicoCity_Mexico
    cn_Bogota_Colombia
    cn_Lima_Peru
    cn_Santiago_Chile
    cn_BuenosAires_Argentina
    cn_SaoPaulo_Brazil
    cn_Caracas_Venezuela
    cn_Asuncion_Paraguay
    cn_Sydney_Australia
    cn_Melbourne_Australia
    cn_Adelaide_Australia
    cn_Perth_Australia
    cn_Eucla_Australia
    cn_LordHowe_Australia
    cn_Auckland_NewZealand
    cn_ChathamIslands_NewZealand
    cn_Suva_Fiji
    cn_Apia_Samoa
    cn_NukuAlofa_Tonga

  LocalTime*[timezone: TimeZone] = Time

  CitiNationList* = object
    nations*: array[8, CitiNation]
    count*: int

# Scans citiTimeZoneLUT at compile time to build a reverse mapping table.
# Uses linear search within each TimeZone entry since the enum range is sparse.
proc buildReverseLUT(): array[TimeZone, CitiNationList] {.compileTime.} =
  var output: array[TimeZone, CitiNationList]
  for nation in CitiNation:
    let tz: TimeZone = citiTimeZoneLUT[nation]
    var found: bool = false
    for i in 0 ..< output[tz].count:
      if output[tz].nations[i] == nation:
        found = true
        break
    if not found and output[tz].count < output[tz].nations.len:
      output[tz].nations[output[tz].count] = nation
      inc output[tz].count
  return output

const reverseTimeZoneLUT*: array[TimeZone, CitiNationList] = buildReverseLUT()

# Returns the list of CitiNations mapped to the given TimeZone.
# The returned seq is owned by the caller; the LUT is const so a copy is created.
proc getCitiNations*(tz: TimeZone): seq[CitiNation] {.inline.} =
  let entry: CitiNationList = reverseTimeZoneLUT[tz]
  var output: seq[CitiNation] = newSeqOfCap[CitiNation](entry.count)
  for i in 0 ..< entry.count:
    output.add(entry.nations[i])
  return output

template offsetMinutes*(tz: TimeZone): int =
  cast[int](tz)

template `$`*(tz: TimeZone): string =
  let m = tz.offsetMinutes
  let sign = if m >= 0: "+" else: "-"
  let am = if m >= 0: m else: -m
  let hh = am div 60
  let mm = am mod 60
  sign & (if hh < 10: "0" & $hh else: $hh) & ":" & (if mm < 10: "0" & $mm else: $mm)

const
  citiTimeZoneLUT*: array[CitiNation, TimeZone] = [
    cn_Beijing_China:           tz_UTCp0800,
    cn_Shanghai_China:          tz_UTCp0800,
    cn_Tokyo_Japan:             tz_UTCp0900,
    cn_Seoul_SouthKorea:        tz_UTCp0900,
    cn_Pyongyang_NorthKorea:    tz_UTCp0900,
    cn_HongKong_China:          tz_UTCp0800,
    cn_Taipei_Taiwan:           tz_UTCp0800,
    cn_Singapore_Singapore:     tz_UTCp0800,
    cn_KualaLumpur_Malaysia:    tz_UTCp0800,
    cn_Manila_Philippines:      tz_UTCp0800,
    cn_Jakarta_Indonesia:       tz_UTCp0700,
    cn_Bangkok_Thailand:        tz_UTCp0700,
    cn_HoChiMinh_Vietnam:       tz_UTCp0700,
    cn_Dhaka_Bangladesh:        tz_UTCp0600,
    cn_Kolkata_India:           tz_UTCp0530,
    cn_Mumbai_India:            tz_UTCp0530,
    cn_Colombo_SriLanka:        tz_UTCp0530,
    cn_Kathmandu_Nepal:         tz_UTCp0545,
    cn_Yangon_Myanmar:          tz_UTCp0630,
    cn_Karachi_Pakistan:        tz_UTCp0500,
    cn_Tashkent_Uzbekistan:     tz_UTCp0500,
    cn_Astana_Kazakhstan:       tz_UTCp0500,
    cn_Almaty_Kazakhstan:       tz_UTCp0500,
    cn_Dubai_UAE:               tz_UTCp0400,
    cn_Riyadh_SaudiArabia:      tz_UTCp0300,
    cn_Tehran_Iran:             tz_UTCp0330,
    cn_Kabul_Afghanistan:       tz_UTCp0430,
    cn_Moscow_Russia:           tz_UTCp0300,
    cn_Istanbul_Turkey:         tz_UTCp0300,
    cn_Cairo_Egypt:             tz_UTCp0200,
    cn_Johannesburg_SouthAfrica:tz_UTCp0200,
    cn_Lagos_Nigeria:           tz_UTCp0100,
    cn_London_UK:               tz_UTCp0000,
    cn_Dublin_Ireland:          tz_UTCp0000,
    cn_Lisbon_Portugal:         tz_UTCp0000,
    cn_Casablanca_Morocco:      tz_UTCp0000,
    cn_Paris_France:            tz_UTCp0100,
    cn_Berlin_Germany:          tz_UTCp0100,
    cn_Rome_Italy:              tz_UTCp0100,
    cn_Madrid_Spain:            tz_UTCp0100,
    cn_Warsaw_Poland:           tz_UTCp0100,
    cn_Athens_Greece:           tz_UTCp0200,
    cn_Helsinki_Finland:        tz_UTCp0200,
    cn_Kyiv_Ukraine:            tz_UTCp0200,
    cn_NewYork_USA:             tz_UTCm0500,
    cn_Chicago_USA:             tz_UTCm0600,
    cn_Denver_USA:              tz_UTCm0700,
    cn_LosAngeles_USA:          tz_UTCm0800,
    cn_Anchorage_USA:           tz_UTCm0900,
    cn_Honolulu_USA:            tz_UTCm1000,
    cn_Toronto_Canada:          tz_UTCm0500,
    cn_Winnipeg_Canada:         tz_UTCm0500,  # Manitoba permanent DST UTC-5 (2026.11~)
    cn_Regina_Canada:           tz_UTCm0600,  # Saskatchewan year-round CST
    cn_Edmonton_Canada:         tz_UTCm0700,  # Alberta ABT permanent UTC-7 (2026.11~)
    cn_Vancouver_Canada:        tz_UTCm0700,  # BC permanent PDT UTC-7 (2026.03~)
    cn_StJohns_Canada:          tz_UTCm0330,
    cn_Halifax_Canada:          tz_UTCm0400,
    cn_Whitehorse_Canada:       tz_UTCm0700,  # Yukon permanent UTC-7
    cn_MexicoCity_Mexico:       tz_UTCm0600,
    cn_Bogota_Colombia:         tz_UTCm0500,
    cn_Lima_Peru:               tz_UTCm0500,
    cn_Santiago_Chile:          tz_UTCm0400,  # Winter standard; summer UTC-3
    cn_BuenosAires_Argentina:   tz_UTCm0300,
    cn_SaoPaulo_Brazil:         tz_UTCm0300,
    cn_Caracas_Venezuela:       tz_UTCm0400,
    cn_Asuncion_Paraguay:       tz_UTCm0300,  # Permanent UTC-3 since 2024.10
    cn_Sydney_Australia:        tz_UTCp1000,
    cn_Melbourne_Australia:     tz_UTCp1000,
    cn_Adelaide_Australia:      tz_UTCp0930,
    cn_Perth_Australia:         tz_UTCp0800,
    cn_Eucla_Australia:         tz_UTCp0845,
    cn_LordHowe_Australia:      tz_UTCp1030,
    cn_Auckland_NewZealand:     tz_UTCp1200,
    cn_ChathamIslands_NewZealand: tz_UTCp1245,
    cn_Suva_Fiji:               tz_UTCp1200,
    cn_Apia_Samoa:              tz_UTCp1300,
    cn_NukuAlofa_Tonga:         tz_UTCp1300,
  ]

proc getTimeZone*(c: CitiNation): TimeZone {.inline.} =
  citiTimeZoneLUT[c]
const
  ticksPerSec* = 10_000_000'i64
  epochDiffSec* = 11_644_473_600'i64
  epochDiffTicks* = epochDiffSec * ticksPerSec

template `fdiv`*(a, b: int): int =
  (if a >= 0: a div b else: (a - b + 1) div b)

template `fmod`*(a, b: int): int =
  a - (a fdiv b) * b

template `fdiv`*(a, b: int64): int64 =
  (if a >= 0: a div b else: (a - b + 1) div b)

template `fmod`*(a, b: int64): int64 =
  a - (a fdiv b) * b

template `==`*[T: TimeInteger](a, b: T): bool =
  (cast[int](a) == cast[int](b))

template `!=`*[T: TimeInteger](a, b: T): bool =
  (cast[int](a) != cast[int](b))

template `>`*[T: TimeInteger](a, b: T): bool =
  (cast[int](a) > cast[int](b))

template `<`*[T: TimeInteger](a, b: T): bool =
  (cast[int](a) < cast[int](b))

template `>=`*[T: TimeInteger](a, b: T): bool =
  (cast[int](a) >= cast[int](b))

template `<=`*[T: TimeInteger](a, b: T): bool =
  (cast[int](a) <= cast[int](b))

template `+`*[T: TimeInteger](a, b: T): T =
  cast[T](cast[int](a) + cast[int](b))

template `-`*[T: TimeInteger](a, b: T): T =
  cast[T](cast[int](a) - cast[int](b))

template `*`*[T: TimeInteger](a, b: T): T =
  cast[T](cast[int](a) * cast[int](b))

template `div`*[T: TimeInteger](a, b: T): T =
  cast[T](cast[int](a) div cast[int](b))

template `mod`*[T: TimeInteger](a, b: T): T =
  cast[T](cast[int](a) mod cast[int](b))

template `min`*[T: TimeInteger](a, b: T): T =
  cast[T](min(cast[int](a), cast[int](b)))

template `max`*[T: TimeInteger](a, b: T): T =
  cast[T](max(cast[int](a), cast[int](b)))

template toMs*(s: UnixSec): UnixMs =
  UnixMs(s.int64 * 1000)

template toSec*(m: UnixMs): UnixSec =
  UnixSec(m.int64 div 1000)

template initTime*(year: int; month: int; day: int;
               hour: int = 0; minute: int = 0; second: int = 0): Time =
  Time(
    year: Year(year), month: Month(month), day: Day(day),
    hour: Hour(hour), minute: Minute(minute), second: Second(second)
  )

template isLeapYear*(y: Year): bool =
  let yv = y.int
  (yv mod 4 == 0 and yv mod 100 != 0) or (yv mod 400 == 0)

template daysInMonth*(y: Year; m: Month): Day =
  case m.int
  of 1, 3, 5, 7, 8, 10, 12: cast[Day](31)
  of 4, 6, 9, 11: cast[Day](30)
  of 2: cast[Day](if isLeapYear(y): 29 else: 28)
  else: cast[Day](0)

template daysInYear*(y: Year): Day =
  cast[Day](if isLeapYear(y): 366 else: 365)

template daysFromCivil*(year: Year, month: Month, day: Day): int =
  let y: int = cast[int](year)
  let m: int = cast[int](month)
  let d: int = cast[int](day)
  let yy = if m <= 2: y - 1 else: y
  let era = (if yy >= 0: yy else: yy - 399) div 400
  let yoe = yy - era * 400                          # [0, 399]
  let mp  = (m + 9) mod 12                           # 3=0 ... 2=11
  let doy = (153 * mp + 2) div 5 + d - 1             # [0, 365]
  let doe = yoe * 365 + yoe div 4 - yoe div 100 + doy
  (era * 146097 + doe - 719468)

template civilFromDays*(z0: int): tuple[y: Year, m: Month, d: Day] =
  let z = z0 + 719468
  let era = (if z >= 0: z else: z - 146096) div 146097
  let doe = z - era * 146097                         # [0, 146096]
  let yoe = (doe - doe div 1460 + doe div 36524 - doe div 146096) div 365
  let y   = yoe + era * 400
  let doy = doe - (365 * yoe + yoe div 4 - yoe div 100)
  let mp  = (5 * doy + 2) div 153
  let d   = doy - (153 * mp + 2) div 5 + 1
  let m   = if mp < 10: mp + 3 else: mp - 9
  (y: cast[Year](if m <= 2: y + 1 else: y),
   m: cast[Month](m),
   d: cast[Day](d))

template toUnixSec*(t: Time): UnixSec =
  let days = int64(daysFromCivil(t.year, t.month, t.day))
  let secs = days * 86400'i64 +
             int64(cast[int](t.hour)) * 3600 +
             int64(cast[int](t.minute)) * 60 +
             int64(cast[int](t.second))
  UnixSec(secs)

template fromUnixSec*(u: UnixSec): Time =
  let total: int64 = cast[int64](u)
  let days: int64 = total fdiv 86400'i64
  let rem: int64 = total fmod 86400'i64
  let c = civilFromDays(int(days))
  Time(
    year: c.y, month: c.m, day: c.d,
    hour:   Hour(rem fdiv 3600),
    minute: Minute((rem fmod 3600) fdiv 60),
    second: Second(rem fmod 60)
  )

template fromFileTime*(f: FileTime): Time =
  let ticks: int64 = cast[int64](f) - epochDiffTicks
  let secs: int64 = ticks fdiv ticksPerSec
  let days: int64 = secs fdiv 86400'i64
  let rem: int64 = secs fmod 86400'i64
  let c = civilFromDays(int(days))
  Time(
    year: c.y, month: c.m, day: c.d,
    hour:   Hour(rem fdiv 3600),
    minute: Minute((rem fmod 3600) fdiv 60),
    second: Second(rem fmod 60)
  )

template toUnixSec*(f: FileTime): UnixSec =
  UnixSec((cast[int64](f) - epochDiffTicks) div ticksPerSec)

template toFileTime*(u: UnixSec): FileTime =
  FileTime(cast[int64](u) * ticksPerSec + epochDiffTicks)

template toUnixMs*(f: FileTime): UnixMs =
  UnixMs((cast[int64](f) - epochDiffTicks) div 10000)

template toFileTime*(m: UnixMs): FileTime =
  FileTime(cast[int64](m) * 10_000 + epochDiffTicks)

template toFileTime*(t: Time): FileTime =
  let days = int64(daysFromCivil(t.year, t.month, t.day))
  let secs = days * 86400'i64 +
             int64(cast[int](t.hour))   * 3600 +
             int64(cast[int](t.minute)) * 60 +
             int64(cast[int](t.second))
  FileTime(secs * ticksPerSec + epochDiffTicks)

template align*(t: var Time): void =
  t.microsecond += MicroSecond(cast[int](t.nanosecond) fdiv 1000)
  t.nanosecond   = NanoSecond(cast[int](t.nanosecond) fmod 1000)

  t.milisecond  += MiliSecond(cast[int](t.microsecond) fdiv 1000)
  t.microsecond  = MicroSecond(cast[int](t.microsecond) fmod 1000)

  t.second     += Second(cast[int](t.milisecond) fdiv 1000)
  t.milisecond  = MiliSecond(cast[int](t.milisecond) fmod 1000)

  t.minute += Minute(cast[int](t.second) fdiv 60)
  t.second  = Second(cast[int](t.second) fmod 60)

  t.hour   += Hour(cast[int](t.minute) fdiv 60)
  t.minute  = Minute(cast[int](t.minute) fmod 60)

  t.day    += Day(cast[int](t.hour) fdiv 24)
  t.hour    = Hour(cast[int](t.hour) fmod 24)

  let m0 = cast[int](t.month) - 1
  let yDelta = m0 fdiv 12
  t.year  = Year(cast[int](t.year) + yDelta)
  t.month = Month(m0 - yDelta * 12 + 1)

  let c = civilFromDays(daysFromCivil(t.year, t.month, t.day))
  t.year  = c.y
  t.month = c.m
  t.day   = c.d

template weekday*(t: Time): Week =
  Week(fmod(daysFromCivil(t.year, t.month, t.day) + 4, 7))

template `$`*(t: Time): string =
  let y = $t.year.int
  let mo = if t.month.int < 10: "0" & $t.month.int else: $t.month.int
  let d  = if t.day.int < 10: "0" & $t.day.int else: $t.day.int
  let h  = if t.hour.int < 10: "0" & $t.hour.int else: $t.hour.int
  let mi = if t.minute.int < 10: "0" & $t.minute.int else: $t.minute.int
  let s  = if t.second.int < 10: "0" & $t.second.int else: $t.second.int
  y & "-" & mo & "-" & d & "T" & h & ":" & mi & ":" & s

template `$`*(u: UnixSec): string = $u.int64
template `$`*(u: UnixMs): string = $u.int64

template `+`*(a: Time, b: Year): Time =
  var output: Time = a
  output.year += b
  align(output)
  output

template `-`*(a: Time, b: Year): Time =
  var output: Time = a
  output.year -= b
  align(output)
  output

template `+`*(a: Time, b: Month): Time =
  var output: Time = a
  output.month += b
  align(output)
  output

template `-`*(a: Time, b: Month): Time =
  var output: Time = a
  output.month -= b
  align(output)
  output

template `+`*(a: Time, b: Day): Time =
  var output: Time = a
  output.day += b
  align(output)
  output

template `-`*(a: Time, b: Day): Time =
  var output: Time = a
  output.day = a.day - b
  align(output)
  output

template `+`*(a: Time, b: Hour): Time =
  var output: Time = a
  output.hour += b
  align(output)
  output

template `-`*(a: Time, b: Hour): Time =
  var output: Time = a
  output.hour -= b
  align(output)
  output

template `+`*(a: Time, b: Minute): Time =
  var output: Time = a
  output.minute += b
  align(output)
  output

template `-`*(a: Time, b: Minute): Time =
  var output: Time = a
  output.minute -= b
  align(output)
  output

template `+`*(a: Time, b: Second): Time =
  var output: Time = a
  output.second += b
  align(output)
  output

template `-`*(a: Time, b: Second): Time =
  var output: Time = a
  output.second -= b
  align(output)
  output

template `+`*(a: Time; b: MiliSecond): Time =
  var output = a
  output.milisecond += b
  align(output)
  output

template `-`*(a: Time; b: MiliSecond): Time =
  var output = a
  output.milisecond -= b
  align(output)
  output

template `+`*(a: Time; b: MicroSecond): Time =
  var output = a
  output.microsecond += b
  align(output)
  output

template `-`*(a: Time; b: MicroSecond): Time =
  var output = a
  output.microsecond -= b
  align(output)
  output

template `+`*(a: Time; b: NanoSecond): Time =
  var output = a
  output.nanosecond += b
  align(output)
  output

template `-`*(a: Time; b: NanoSecond): Time =
  var output = a
  output.nanosecond -= b
  align(output)
  output

template `+`*(u: UnixSec; d: Day): UnixSec =
  u + UnixSec(cast[int64](d) * 86400)

template `-`*(u: UnixSec; d: Day): UnixSec =
  u - UnixSec(cast[int64](d) * 86400)

template `+`*(u: UnixSec; h: Hour): UnixSec =
  u + UnixSec(cast[int64](h) * 3600)

template `-`*(u: UnixSec; h: Hour): UnixSec =
  u - UnixSec(cast[int64](h) * 3600)

template `+`*(u: UnixSec; m: Minute): UnixSec =
  u + UnixSec(cast[int64](m) * 60)

template `-`*(u: UnixSec; m: Minute): UnixSec =
  u - UnixSec(cast[int64](m) * 60)

template `+`*(u: UnixSec; s: Second): UnixSec =
  u + UnixSec(cast[int64](s))

template `-`*(u: UnixSec; s: Second): UnixSec =
  u - UnixSec(cast[int64](s))

template `+`*(u: UnixSec; y: Year): UnixSec =
  var t = fromUnixSec(u)
  t.year += y
  align(t)
  toUnixSec(t)

template `-`*(u: UnixSec; y: Year): UnixSec =
  var t = fromUnixSec(u)
  t.year -= y
  align(t)
  toUnixSec(t)

template `+`*(u: UnixSec; mo: Month): UnixSec =
  var t = fromUnixSec(u)
  t.month += mo
  align(t)
  toUnixSec(t)

template `-`*(u: UnixSec; mo: Month): UnixSec =
  var t = fromUnixSec(u)
  t.month -= mo
  align(t)
  toUnixSec(t)

template subSecNs*(t: Time): int64 =
  cast[int64](t.milisecond) * 1000000 +
    cast[int64](t.microsecond) * 1000 +
    cast[int64](t.nanosecond)

template `==`*(a, b: Time): bool =
  a.year == b.year and a.month == b.month and a.day == b.day and
  a.hour == b.hour and a.minute == b.minute and a.second == b.second and
  subSecNs(a) == subSecNs(b)

template `>`*(a, b: Time): bool =
  var gt: bool = false
  var tie: bool = true
  gt |= tie and (a.year > b.year)
  tie &= a.year == b.year
  gt |= tie and (a.month > b.month)
  tie &= a.month == b.month
  gt |= tie and (a.day > b.day)
  tie &= a.day == b.day
  gt |= tie and (a.hour > b.hour)
  tie &= a.hour == b.hour
  gt |= tie and (a.minute > b.minute)
  tie &= a.minute == b.minute
  gt |= tie and (a.second > b.second)
  tie &= a.second == b.second
  gt |= tie and (subSecNs(a) > subSecNs(b))
  gt

template `!=`*(a, b: Time): bool =
  not (a == b)

template `<` *(a, b: Time): bool =
  b > a

template `<=`*(a, b: Time): bool =
  not (a > b)

template `>=`*(a, b: Time): bool =
  not (b > a)

template `diff`*(a, b: Time): Time =
  let sa = int64(daysFromCivil(a.year, a.month, a.day)) * 86400 +
           int64(cast[int](a.hour)) * 3600 +
           int64(cast[int](a.minute)) * 60 +
           int64(cast[int](a.second))
  let sb = int64(daysFromCivil(b.year, b.month, b.day)) * 86400 +
           int64(cast[int](b.hour)) * 3600 +
           int64(cast[int](b.minute)) * 60 +
           int64(cast[int](b.second))
  let d = sa - sb

  var output: Time = initTime(0, 1, 1, int(d fdiv 3600), int((d fmod 3600) fdiv 60), int(d fmod 60))
  align(output)
  output

template totalNs*(t: Time): int64 =
  let days = int64(daysFromCivil(t.year, t.month, t.day))
  days * 86_400_000_000_000'i64 +
    cast[int64](t.hour) * 3_600_000_000_000'i64 +
    cast[int64](t.minute) *    60_000_000_000'i64 +
    cast[int64](t.second) *     1_000_000_000'i64 +
    subSecNs(t)

template diff*(a, b: Time): Time =
  let d: int64 = totalNs(a) - totalNs(b)
  var output: Time
  output.hour = Hour(int(d fdiv 3_600_000_000_000'i64))
  let r1: int64 = d fmod 3_600_000_000_000'i64
  output.minute = Minute(int(r1 fdiv 60_000_000_000'i64))
  let r2: int64 = r1 fmod 60_000_000_000'i64
  output.second = Second(int(r2 fdiv 1_000_000_000'i64))
  let r3: int64 = r2 fmod 1_000_000_000'i64
  output.milisecond  = MiliSecond(int(r3 div 1_000_000))
  output.microsecond = MicroSecond(int((r3 mod 1_000_000) div 1_000))
  output.nanosecond  = NanoSecond(int(r3 mod 1_000))
  output

# NanoSecond: 100ns = 1tick
template `+`*(f: FileTime, x: NanoSecond): FileTime =
  FileTime(cast[int64](f) + cast[int64](x) div 100)

template `-`*(f: FileTime, x: NanoSecond): FileTime =
  FileTime(cast[int64](f) - cast[int64](x) div 100)

# MicroSecond: 1us = 10tick
template `+`*(f: FileTime, x: MicroSecond): FileTime =
  FileTime(cast[int64](f) + cast[int64](x) * 10)

template `-`*(f: FileTime, x: MicroSecond): FileTime =
  FileTime(cast[int64](f) - cast[int64](x) * 10)

# MiliSecond: 1ms = 10_000tick
template `+`*(f: FileTime, x: MiliSecond): FileTime =
  FileTime(cast[int64](f) + cast[int64](x) * 10000)

template `-`*(f: FileTime; x: MiliSecond): FileTime =
  FileTime(cast[int64](f) - cast[int64](x) * 10000)

# Second
template `+`*(f: FileTime, x: Second): FileTime =
  FileTime(cast[int64](f) + cast[int64](x) * ticksPerSec)

template `-`*(f: FileTime, x: Second): FileTime =
  FileTime(cast[int64](f) - cast[int64](x) * ticksPerSec)

# Minute
template `+`*(f: FileTime, x: Minute): FileTime =
  FileTime(cast[int64](f) + cast[int64](x) * (ticksPerSec*60))

template `-`*(f: FileTime, x: Minute): FileTime =
  FileTime(cast[int64](f) - cast[int64](x) * (ticksPerSec*60))

# Hour
template `+`*(f: FileTime, x: Hour): FileTime =
  FileTime(cast[int64](f) + cast[int64](x) * (ticksPerSec*3600))

template `-`*(f: FileTime, x: Hour): FileTime =
  FileTime(cast[int64](f) - cast[int64](x) * (ticksPerSec*3600))

# Day
template `+`*(f: FileTime, x: Day): FileTime =
  FileTime(cast[int64](f) + cast[int64](x) * (ticksPerSec*86400))

template `-`*(f: FileTime, x: Day): FileTime =
  FileTime(cast[int64](f) - cast[int64](x) * (ticksPerSec*86400))

template `+`*(f: FileTime, y: Year): FileTime =
  let sub: int64 = cast[int64](f) fmod ticksPerSec
  var t = fromFileTime(f); t.year += y; align(t)
  FileTime(cast[int64](toFileTime(t)) + sub)

template `-`*(f: FileTime, y: Year): FileTime =
  let sub: int64 = cast[int64](f) fmod ticksPerSec
  var t = fromFileTime(f); t.year -= y; align(t)
  FileTime(cast[int64](toFileTime(t)) + sub)

template `+`*(f: FileTime, mo: Month): FileTime =
  let sub: int64 = cast[int64](f) fmod ticksPerSec
  var t = fromFileTime(f); t.month += mo; align(t)
  FileTime(cast[int64](toFileTime(t)) + sub)

template `-`*(f: FileTime, mo: Month): FileTime =
  let sub: int64 = cast[int64](f) fmod ticksPerSec
  var t = fromFileTime(f); t.month -= mo; align(t)
  FileTime(cast[int64](toFileTime(t)) + sub)

proc `$ns`*(t: Time): string =
  let ms = cast[int](t.milisecond)
  let us = cast[int](t.microsecond)
  let ns = cast[int](t.nanosecond)
  let totalNs = ms * 1_000_000 + us * 1_000 + ns
  if totalNs == 0:
    $t
  else:
    var buf: array[9, char]
    var v = totalNs
    for i in countdown(8, 0):
      buf[i] = chr(ord('0') + (v mod 10))
      v = v div 10
    var endIdx = 8
    while endIdx > 0 and buf[endIdx] == '0': dec endIdx
    let base = $t
    var frac = ""
    for i in 0..endIdx: frac.add(buf[i])
    base & "." & frac

proc parseTime*(s: string): Time {.raises: [ValueError].} =
  if s.len < 19:
    raise newException(ValueError, "Time string too short: " & s)
  if s[4] != '-' or s[7] != '-' or s[10] != 'T' or s[13] != ':' or s[16] != ':':
    raise newException(ValueError, "Invalid time format: " & s)

  let year = parseInt(s[0..3])
  let month = parseInt(s[5..6])
  let day = parseInt(s[8..9])
  let hour = parseInt(s[11..12])
  let minute = parseInt(s[14..15])
  let second = parseInt(s[17..18])

  var ms = 0; var us = 0; var ns = 0
  if s.len > 19 and s[19] == '.':
    let fracStr = s[20..^1]
    if fracStr.len == 0 or fracStr.len > 9:
      raise newException(ValueError, "Invalid fractional seconds: " & fracStr)
    var padded = fracStr
    while padded.len < 9: padded.add('0')
    let totalNs = parseInt(padded)
    ms = totalNs div 1_000_000
    us = (totalNs mod 1_000_000) div 1_000
    ns = totalNs mod 1_000

  Time(
    year: Year(year), month: Month(month), day: Day(day),
    hour: Hour(hour), minute: Minute(minute), second: Second(second),
    milisecond: MiliSecond(ms), microsecond: MicroSecond(us), nanosecond: NanoSecond(ns)
  )

# Converts a UTC-based Time to a LocalTime in the specified timezone.
# Adds offsetMinutes to produce the local civil time.
template toTimeZone*(t: Time, tz: static TimeZone): LocalTime[tz] =
  let offsetSecs: int64 = int64(tz.offsetMinutes) * 60'i64
  let localUnix: int64 = int64(toUnixSec(t)) + offsetSecs
  cast[LocalTime[tz]](fromUnixSec(UnixSec(localUnix)))

# Converts a LocalTime back to a UTC-based Time.
# Subtracts offsetMinutes from the local civil time to restore UTC.
template fromTimeZone*(lt: LocalTime): Time =
  let offsetSecs: int64 = int64(lt.timezone.offsetMinutes) * 60'i64
  let utcUnix: int64 = int64(toUnixSec(Time(lt))) - offsetSecs
  fromUnixSec(UnixSec(utcUnix))

# Changes the timezone of a LocalTime (actual time conversion, not reinterpretation).
template convertTimeZone*(lt: LocalTime, targetTz: static TimeZone): LocalTime[targetTz] =
  toTimeZone(fromTimeZone(lt), targetTz)

# Day-level difference: pure calendar date difference via daysFromCivil.
# Hours, minutes, seconds are ignored; only the date component is compared.
template `-?`*(a: Time, b: Time): Day =
  let da: int = daysFromCivil(a.year, a.month, a.day)
  let db: int = daysFromCivil(b.year, b.month, b.day)
  Day(da - db)

# Hour-level difference: total nanosecond delta divided by 1-hour in nanoseconds.
# fdiv ensures correct floor division toward negative infinity.
template `-h`*(a: Time, b: Time): Hour =
  let d: int64 = totalNs(a) - totalNs(b)
  Hour(int(d fdiv 3_600_000_000_000'i64))

# Minute-level difference.
template `-m`*(a: Time, b: Time): Minute =
  let d: int64 = totalNs(a) - totalNs(b)
  Minute(int(d fdiv 60_000_000_000'i64))

# Second-level difference.
template `-s`*(a: Time, b: Time): Second =
  let d: int64 = totalNs(a) - totalNs(b)
  Second(int(d fdiv 1_000_000_000'i64))

# Millisecond-level difference.
template `-ms`*(a: Time, b: Time): MiliSecond =
  let d: int64 = totalNs(a) - totalNs(b)
  MiliSecond(int(d fdiv 1_000_000'i64))

# Microsecond-level difference.
template `-us`*(a: Time, b: Time): MicroSecond =
  let d: int64 = totalNs(a) - totalNs(b)
  MicroSecond(int(d fdiv 1_000'i64))

# Nanosecond-level difference: finest granularity, direct subtraction.
template `-ns`*(a: Time, b: Time): NanoSecond =
  let d: int64 = totalNs(a) - totalNs(b)
  NanoSecond(int(d))

# Delegate diff operators for LocalTime to the Time implementations above.
# LocalTime has identical memory layout to Time, so explicit cast is safe.
template `-?`*[TZ: static TimeZone](a: LocalTime[TZ], b: LocalTime[TZ]): Day =
  `-?`(Time(a), Time(b))

template `-h`*[TZ: static TimeZone](a: LocalTime[TZ], b: LocalTime[TZ]): Hour =
  `-h`(Time(a), Time(b))

template `-m`*[TZ: static TimeZone](a: LocalTime[TZ], b: LocalTime[TZ]): Minute =
  `-m`(Time(a), Time(b))

template `-s`*[TZ: static TimeZone](a: LocalTime[TZ], b: LocalTime[TZ]): Second =
  `-s`(Time(a), Time(b))

template `-ms`*[TZ: static TimeZone](a: LocalTime[TZ], b: LocalTime[TZ]): MiliSecond =
  `-ms`(Time(a), Time(b))

template `-us`*[TZ: static TimeZone](a: LocalTime[TZ], b: LocalTime[TZ]): MicroSecond =
  `-us`(Time(a), Time(b))

template `-ns`*[TZ: static TimeZone](a: LocalTime[TZ], b: LocalTime[TZ]): NanoSecond =
  `-ns`(Time(a), Time(b))
