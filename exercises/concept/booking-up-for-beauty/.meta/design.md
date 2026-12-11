# Design

## Goal

The goal of this exercise is to introduce dates, times, and time zones.

## Learning objectives

- Build a timestamp from a table of fields with `tz.time` and a time zone.
- Compare timestamps, or find their difference with `os.difftime`.
- Take a timestamp apart with `os.date "!*t"`.
- Format a timestamp with `os.date`, using a `!` format for UTC.
- Format a timestamp in a named time zone with `tz.date`.
- Get the short name of a time zone with `tz.info`.
- Do date arithmetic on fields, and let `tz.time` carry over out-of-range values.
- Know that the default hour is `12`.

## Out of scope

- `os.time` with a table, because the result depends on the time zone of the computer.
- The format `%Z`, which does not work on every platform.
- Local times that do not exist or happen twice because of daylight saving time.
- Changing the locale.

## Concepts

The Concepts this exercise unlocks are:

- `date-and-time`

## Prerequisites

- `string-formatting`
- `modules-and-imports`
