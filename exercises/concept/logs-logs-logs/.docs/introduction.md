# Introduction

## String Formatting

MoonScript includes `#{expr}` string interpolation for quick text assembly, and Lua's standard library adds `string.format`, `tostring`, and `tonumber` for precise formatting and base conversion.

### Formatting with `string.format`

`string.format` builds a formatted string by replacing format placeholders (similar to `printf`) in a format string with the arguments that follow:

```moonscript
name = "Ada"
code = 7
ratio = 0.8567

line = string.format "[%03d] %-6s %.2f", code, name, ratio
-- "[007] Ada    0.86" (%03d -> 007, %-6s -> "Ada   ", %.2f -> 0.86)
```

Common format specifiers include:

- `%s` for strings (and any other value, converted via `tostring`, covered below)
- `%d` or `%i` for signed decimal integers
- `%x` / `%X` for lowercase / uppercase hexadecimal integers
- `%o` for octal integers
- `%f` for fixed-point floats (such as `%.2f` for two decimal places)
- `%e` for scientific notation
- `%q` for a safely quoted, escaped string literal (for example, `'say "hi"'` becomes `'"say \\"hi\\""'`)
- `%%` for a literal `%` character

Width and alignment flags sit between `%` and the specifier letter:

- `%6s` right-aligns in a 6-character field, while `%-6s` left-aligns
- `%04d` or `%02X` pads with leading zeros to a minimum width (4 or 2 characters)

### Converting values with `tostring` and `tonumber`

`tostring(val)` converts any value to its string representation:

```moonscript
label = tostring 42          -- "42"
```

`tonumber(str, base)` parses a string as a number, with an optional integer `base` from `2` to `36`.
Without `base`, `tonumber(str)` also accepts decimals, scientific notation, and `0x` hex.
When `base` is provided, `str` must be an integer in that base without a `0x` prefix or decimal point.

```moonscript
decimal = tonumber "42"      -- 42
binary = tonumber "1011", 2  -- 11
hex = tonumber "FF", 16      -- 255
bad = tonumber "xyz", 10     -- nil
```

When `str` is not a valid number in the given base, `tonumber` returns `nil` (Lua's value for "no value").
