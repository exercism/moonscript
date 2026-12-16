# Introduction

## Date and Time

Lua represents a moment in time as a **timestamp**: the number of seconds since midnight UTC on 1 January 1970.
UTC is the reference time zone that all others are measured from.
Everyone in the world agrees on the timestamp of a moment, whatever their clock says.
The standard `os` library and the `tz` library convert between timestamps and calendar dates.
`os` is always available, but `tz` comes with the track's test setup and must be loaded with `require`.
If you are running tests locally, install the `lua-tz` rock from LuaRocks with `luarocks install --local lua-tz`.

### The current time

`os.time!` returns the current timestamp, as an integer:

```moonscript
now = os.time!  -- an integer such as 1564062300
```

Subtracting timestamps gives a number of seconds.
`os.difftime(later, earlier)` does the same, and always returns a float.

```moonscript
os.difftime 1564062390, 1564062300  -- 90.0
```

### Formatting a timestamp with `os.date`

`os.date(format, timestamp)` turns a timestamp into text.
Inside the format, `%` followed by a letter is replaced by part of the date:

| Specifier | Meaning | Example |
| --- | --- | --- |
| `%Y` | year | `2019` |
| `%m` | month number, two digits | `07` |
| `%d` | day of the month, two digits | `25` |
| `%H` | hour, `00` to `23` | `13` |
| `%M` | minutes | `45` |
| `%S` | seconds | `00` |
| `%A` | weekday name | `Thursday` |
| `%B` | month name | `July` |

Anything else in the format is copied as it is.

```moonscript
timestamp = 1564062300
os.date "!%Y-%m-%d %H:%M", timestamp              -- "2019-07-25 13:45"
os.date "!%A, %B %d, %Y", timestamp               -- "Thursday, July 25, 2019"
os.date "!Meet at %H:%M", timestamp               -- "Meet at 13:45"
```

A format that starts with `!` is shown in UTC.
Without the `!`, `os.date` uses the time zone of the computer it runs on, so the same code can print different text on different machines.

### Breaking a timestamp into fields

With the format `"*t"`, `os.date` returns a table of numbers instead of a string.
Use `"!*t"` for UTC:

```moonscript
parts = os.date "!*t", 1564062300
parts.year   -- 2019
parts.month  -- 7
parts.day    -- 25
parts.hour   -- 13
parts.min    -- 45
parts.sec    -- 0
```

The table also has `wday` (the weekday, where Sunday is `1`), `yday` (the day of the year), and `isdst` (a boolean about daylight saving time).

### Building a timestamp from fields

`os.time` also accepts a table of fields and returns a timestamp.
`year`, `month`, and `day` are required.
`hour`, `min`, and `sec` are optional, and if you leave out `hour`, it is `12`, not `0`.
The fields are read as local time.
That is the time zone of the computer that runs the code, so the result depends on that computer.

### Reading a date from text

To read a date from text, slice out each part with `sub`, convert it with `tonumber`, and put the numbers in a table of fields:

```moonscript
text = "2019-07-25 13:45:00"
fields = {
  year: tonumber text\sub(1, 4)
  month: tonumber text\sub(6, 7)
  day: tonumber text\sub(9, 10)
  hour: tonumber text\sub(12, 13)
  min: tonumber text\sub(15, 16)
  sec: tonumber text\sub(18, 19)
}
fields.hour  -- 13
```

### Time zones with `tz`

The `tz` library works like `os.date` and `os.time`, but takes a time zone name as well.
Names come from the IANA database, such as `"UTC"`, `"Europe/Zurich"`, or `"America/New_York"`:

```moonscript
tz = require "tz"

timestamp = 1564062300
tz.date "%H:%M", timestamp, "America/New_York"  -- "09:45"
tz.date "%H:%M", timestamp, "Asia/Kolkata"      -- "19:15"
```

`tz.date "*t", timestamp, zone` returns the fields as they are in that zone.
`tz.time(fields, zone)` goes the other way, reading the fields as the time in that zone:

```moonscript
tz = require "tz"

fields = {year: 2019, month: 7, day: 25, hour: 9, min: 45, sec: 0}
tz.time fields, "America/New_York"  -- 1564062300
tz.time fields, "UTC"               -- 1564047900
```

Unlike `os.time`, the result does not depend on the computer, so it gives the same answer everywhere.

`tz.info(timestamp, zone)` returns three values: the offset from UTC in seconds, whether daylight saving time is in effect, and the zone's short name.
The offset is how many seconds the local clock is ahead of UTC, and it is negative when the clock is behind.
Use it when you need the zone's name or offset:

```moonscript
tz = require "tz"

offset, dst, name = tz.info 1564062300, "America/New_York"
offset  -- -14400
dst     -- true
name    -- "EDT"
```

### Date arithmetic

To move a date, change a field and convert it back.
Fields that are out of range are carried over into the next unit, so day `32` of July becomes 1 August:

```moonscript
tz = require "tz"

fields = {year: 2019, month: 7, day: 32, hour: 0, min: 0, sec: 0}
moved = tz.time fields, "UTC"
os.date "!%Y-%m-%d", moved  -- "2019-08-01"
```

In a zone with daylight saving time, a day is not always 24 hours long.
Changing `day` in the fields keeps the same clock time, even when the clocks change in between.
Here, the clocks in New York went forward by one hour on 10 March 2024, so two calendar days later is 47 hours later, not 48:

```moonscript
tz = require "tz"

zone = "America/New_York"
start = tz.time {year: 2024, month: 3, day: 9, hour: 10, min: 0, sec: 0}, zone
fields = tz.date "*t", start, zone
fields.day += 2
later = tz.time fields, zone
(later - start) / 3600  -- 47.0
```
