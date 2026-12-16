# Introduction

## Error Handling

MoonScript and Lua do not use `try`/`catch` exception blocks.
Instead, errors are raised with `error` or `assert`, caught in protected mode with `pcall`, or returned as `nil, err` multiple-return pairs.

### Raising errors with `error` and `assert`

- `error(message [, level])` halts normal execution and raises `message` as an error.
  When `message` is a string, Lua prepends a `filename:line: ` prefix.
  The optional `level` controls which call site is blamed: `1` (default) for the current function, `2` for its caller, or `0` to omit the prefix.
- `assert(value [, message])` raises an error if `value` is falsy (`false` or `nil`), and otherwise returns all of its arguments unchanged.

```moonscript
divide = (a, b) ->
  assert b != 0, "division by zero"
  a / b

-- On success, assert returns its arguments, so single assignment keeps the first value:
port = 8080
valid_port = assert port, "missing port"  -- 8080

safe_positive = (n) ->
  error "number must be positive" if n <= 0
  n
```

### Catching errors with `pcall`

`pcall(fn, ...)` ("protected call") calls `fn` with any extra arguments and catches any raised error -- whether from `error`, `assert`, or a runtime failure -- instead of crashing.
It returns multiple values:

- On success: `true`, followed by all return values of `fn`.
- On failure: `false`, followed by the error value.

```moonscript
divide = (a, b) ->
  assert b != 0, "division by zero"
  a / b

ok, result_or_err = pcall divide, 10, 2  -- true, 5.0
ok2, err = pcall divide, 10, 0           -- false, "...: division by zero" (with filename:line: prefix)
```

### Returning `nil, err`

For expected, recoverable failures (such as invalid user input), a common Lua and MoonScript idiom is to return `nil, "reason"` instead of raising an error:

```moonscript
parse_positive = (n) ->
  return nil, "must be positive" if n <= 0
  n

val, err = parse_positive -3  -- nil, "must be positive"
```

Because `assert` takes `(value, message)` and returns its arguments when `value` is truthy, callers can wrap a `nil, err` call in `assert` whenever they want a failure to raise an error instead:

```moonscript
val = assert parse_positive 5   -- 5
-- assert parse_positive -3     -- raises "...: must be positive"
```
