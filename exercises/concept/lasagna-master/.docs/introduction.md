# Introduction

## Functions

Functions in MoonScript support default parameter values, multiple return values, variadic argument lists (`...`), and explicit early `return`.

### Defining and calling functions

As a reminder, create a function literal with `->` and bind it to a variable with `=`, placing any parameters in parentheses before `->` (or omitting `()` when there are no parameters).
Invoke a function with arguments using `fn a, b` or `fn(a, b)`, and invoke a zero-argument function with `!` (`fn!`) or `()` (`fn()`):

```moonscript
default_port = -> 8080
add = (a, b) -> a + b

port = default_port!  -- 8080 (zero-argument call)
sum = add 3, 4        -- 7
```

### Default parameter values

Provide a default value for a parameter with `param = default_expr` in the parameter list.
Defaults are applied only when the argument is `nil` (so `false` is kept as `false`), and later defaults can reference earlier parameters:

```moonscript
greet_delay = (minutes, extra = 5) -> minutes + extra
total_a = greet_delay 10      -- 15
total_b = greet_delay 10, 2   -- 12

rectangle_area = (width, height = width) -> width * height
square = rectangle_area 4     -- 16
rect = rectangle_area 4, 6    -- 24
```

### Multiple return values

A function can return more than one value by separating expressions with commas on its final line.
Capture multiple return values with comma-separated variables on the left side of `=`:

```moonscript
divide_with_remainder = (a, b) -> a // b, a % b

quotient, remainder = divide_with_remainder 17, 5  -- 3, 2
only_quotient = divide_with_remainder 17, 5        -- 3 (extra values discarded)
```

When a call that returns multiple values is the **last** item in an expression list (such as the right side of `=`, a function's argument list, or a table literal `{ ... }`), all of its return values are kept.
Anywhere else (for example, when another expression follows it in the list), MoonScript and Lua keep only its first return value and discard the rest:

```moonscript
divide_with_remainder = (a, b) -> a // b, a % b

all_values = {divide_with_remainder 17, 5}         -- {3, 2}
-- Parentheses end the call's argument list; because "ok" follows it, only 3 is kept:
first_only = {divide_with_remainder(17, 5), "ok"}  -- {3, "ok"}
```

### Variadic arguments (`...`)

A function whose parameter list ends with `...` accepts any number of trailing arguments.
You can inspect them with `select`, collect them with `{...}` or `table.pack`, and unpack a sequence back into arguments with `table.unpack`:

- `select("#", ...)` returns the total number of variadic arguments (including any `nil`s).
- `{...}` collects the arguments into a 1-based sequence, which works reliably when none of them are `nil` (otherwise `nil` holes can break `#`).
- `table.pack(...)` stores the arguments at 1-based indices in a table that also has a named `.n` count field, preserving `nil` holes safely.
- `table.unpack(list [, i [, j]])` returns elements `list[i]` (default `1`) through `list[j]` (default `#list`) as multiple values.

```moonscript
sum_two_or_more = (first, ...) ->
  rest = {...}
  first + (rest[1] or 0) + (rest[2] or 0)

sum_two_or_more 10, 20, 30  -- 60

count_args = (...) -> select "#", ...
count_args "a", nil, "c"    -- 3

packed = table.pack "a", nil, "c"
a, b, c = table.unpack packed, 1, packed.n  -- "a", nil, "c"
```

### Explicit early `return`

Use `return` to exit a function early with a value (or multiple values).
A bare `return` with no expression exits early and returns nothing, which is useful when you want to suppress MoonScript's implicit return:

```moonscript
safe_half = (n) ->
  return nil if n < 0
  n / 2

pop_if_long = (list) ->
  return if #list < 3
  table.remove list
  return  -- suppresses implicit return of the removed element
```
