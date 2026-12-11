# Instructions

In this exercise, you will implement diagnostic log formatting and severity-code parsing helpers for a service's logging pipeline.

## 1. Format an aligned log entry

Implement `format_entry(code, level, message)`, which formats a log line as `[<code>] <LEVEL> <message>`:

- `code` is an integer, formatted as at least 3 digits with leading zeros (`%03d`).
- `level` is a string, converted to uppercase and left-aligned in an 8-character field.
- `message` is appended after a single space.

```moonscript
format_entry 7, "warn", "disk almost full"
-- "[007] WARN     disk almost full"
```

## 2. Format a hexadecimal status code

Implement `format_hex_code(code)`, which formats an integer `code` as a `"0x"`-prefixed uppercase hexadecimal string with at least 2 hex digits:

```moonscript
format_hex_code 10
-- "0x0A"
```

## 3. Format a latency measurement

Implement `format_latency(seconds)`, which formats a numeric `seconds` value with 2 decimal places followed by `"s"`:

```moonscript
format_latency 0.4567
-- "0.46s"
```

## 4. Parse a severity code in a given base

Implement `parse_severity(text, base)`, which parses the integer string `text` in `base` (from `2` to `36`) and returns the parsed number (or `nil` if invalid):

```moonscript
parse_severity "1F", 16
-- 31
```

## 5. Quote a log message for safe output

Implement `quote_message(message)`, which returns `message` safely quoted and escaped as a Lua string literal:

```moonscript
quote_message 'bad "input"'
-- '"bad \\"input\\""'
```
