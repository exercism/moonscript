# Introduction

## Strings

Strings in MoonScript are immutable sequences of bytes, inherited from Lua.
For standard ASCII text, each character is a single byte.
You can write string literals using either single quotes (`'...'`) or double quotes (`"..."`).

### Quotes, escapes, and interpolation

Both single-quoted and double-quoted strings support standard escape sequences such as `\n` (newline), `\t` (tab), `\\` (backslash), `\"`, and `\'`.
Only **double-quoted** strings support `#{expr}` interpolation, which evaluates any MoonScript expression and inserts its string representation:

```moonscript
name = 'Annalyn'
greeting = "Hello, #{name}!"      -- "Hello, Annalyn!"
literal = 'Hello, #{name}!'       -- "Hello, #{name}!" (not interpolated)
sum_text = "2 + 3 = #{2 + 3}"     -- "2 + 3 = 5"
```

### Concatenation and length

Use `..` to join two strings together, and `..=` to append to an existing string variable.
The `#` length operator returns the number of bytes in a string.

```moonscript
full = 'Poetry' .. ' ' .. 'Club'  -- "Poetry Club"

title = 'Door'
title ..= ' Policy'               -- "Door Policy"

size = #title                     -- 11
```

### String methods and 1-based indexing

Every string has access to Lua's built-in `string` library functions as methods.
Call a method with MoonScript's backslash `\` operator, which passes the string as the first argument.
Zero-argument methods can be called with `!` (preferred on this track) or `()`.
Methods can also be chained together.
When chaining method calls, use parentheses on any intermediate call that takes arguments (for example, `word\sub(1, 1)\upper!`).
Without parentheses, a space-separated call consumes everything after it as its argument list:

```moonscript
word = 'moon'
loud = word\upper!                -- "MOON"
quiet = loud\lower!               -- "moon"
first = word\sub 1, 1             -- "m" (1-based indexing!)
initial = word\sub(1, 1)\upper!   -- "M"
```

Note that `word\sub 1, 1` is equivalent to calling `string.sub word, 1, 1` from Lua's built-in `string` library.

Unlike zero-based languages, **MoonScript and Lua use 1-based inclusive indices**:

- `str\sub 1, 3` returns the bytes (or ASCII characters) at positions `1`, `2`, and `3`.
- Negative indices count backward from the end of the string (`-1` is the last byte).
- Omitting the second argument (`str\sub 2`) slices from index `2` through the end of the string.

```moonscript
phrase = 'Stands so high'
head = phrase\sub 1, 6            -- "Stands"
tail = phrase\sub 8               -- "so high"
last_char = phrase\sub -1         -- "h"
```

Other helpful `string` methods include `rep` (repeat a string `n` times) and `reverse` (reverse a string).
When calling a method directly on a string literal rather than a variable, wrap the literal in parentheses:

```moonscript
echo = ('ha')\rep 3               -- "hahaha"
backwards = ('moon')\reverse!     -- "noom"
```
