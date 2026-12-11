# Design

## Goal

The goal of this exercise is to introduce `string.format` specifiers, width/padding/alignment flags, and `tonumber` base parsing.

## Learning objectives

- Format integers with zero-padding (`%03d`) and hexadecimal (`%02X`) using `string.format`.
- Align string fields with left-alignment and width flags (`%-8s`).
- Format fixed-point floating-point values (`%.2f`).
- Parse integer strings in arbitrary bases (`2` to `36`) with `tonumber(str, base)`.
- Safely quote and escape strings with `%q`.

## Out of scope

- Conditional branching (`if`/`else`) or boolean fallbacks (`or`).
- Lua pattern matching (`string.match`, `string.gsub`).
- Scientific notation (`%e`) or octal (`%o`) in tasks (covered in concept docs).

## Concepts

The Concepts this exercise unlocks are:

- `string-formatting`

## Prerequisites

- `strings`
- `numbers`
