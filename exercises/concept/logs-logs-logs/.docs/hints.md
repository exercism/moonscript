# Hints

## General

- Every function in this exercise can be implemented using `string.format` or `tonumber`.
- See the [Lua `string.format` reference][lua-format] and [Lua `tonumber` reference][lua-tonumber] for details.

## 1. Format an aligned log entry

- Combine `[%03d]`, `%-8s`, and `%s` in a single `string.format` call.
- Convert `level` to uppercase with `level\upper!` before passing it to `string.format`.

## 2. Format a hexadecimal status code

- Prefix `%02X` with `0x` in `string.format`.

## 3. Format a latency measurement

- Use `%.2f` followed by `s` in `string.format`.

## 4. Parse a severity code in a given base

- Pass both `text` and `base` to `tonumber`.

## 5. Quote a log message for safe output

- Pass `message` to `string.format` with the `%q` specifier.

[lua-format]: https://www.lua.org/manual/5.5/manual.html#pdf-string.format
[lua-tonumber]: https://www.lua.org/manual/5.5/manual.html#pdf-tonumber
