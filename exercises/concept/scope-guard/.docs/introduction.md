# Introduction

## Lexical Scope

In MoonScript, every variable assignment is **local by default** to the current scope.
This prevents accidental global variables, but it also means assigning to a name that already exists in an enclosing scope updates that outer variable instead of creating a new local.

### Local by default and outer reassignment

When you assign to a fresh name, MoonScript creates a new local variable in the current block or function.
If that name already exists in an enclosing scope, assigning to it modifies the outer binding:

```moonscript
limit = 10

update_limit = (n) ->
  limit = n  -- reassigns the outer `limit`!

update_limit 25
-- `limit` is now 25
```

### Explicit `local`

Use `local` when you want to shadow an outer variable intentionally or forward-declare names before they are assigned:

- `local name` declares a fresh local in the current scope, leaving any outer `name` untouched (assign its value on a separate line -- `local name = value` is not valid MoonScript syntax).
- `local *` forward-declares every name assigned below it in the current block, which lets functions call each other in mutual recursion.
  Without it, the first function would treat the later function's name as an unassigned global.

```moonscript
count = 100

shadow_example = ->
  local count
  count = 1
  count

shadow_example!  -- 1
-- outer `count` is still 100
```

```moonscript
local *

is_even = (n) ->
  if n == 0
    true
  else
    is_odd n - 1

is_odd = (n) ->
  if n == 0
    false
  else
    is_even n - 1
```

### The `using` clause

Add a `using` clause at the end of a function's parameter list to control which outer variables the function may reassign:

- `(x using nil) ->` forbids reassigning any outer variable; any assignment inside the function creates a new local.
- `(x using target) ->` allows reassigning `target`, while all other assignments create new locals.

You can still read outer variables inside the function -- `using` only controls reassignment.
For a zero-argument function, write `(using nil) ->`.

```moonscript
total = 0
bonus = 10

apply_step = (delta using total) ->
  bonus = 999       -- creates a local `bonus`; outer `bonus` stays 10
  total += delta    -- updates outer `total`
  total + bonus

result = apply_step 5
-- `total` is 5, `bonus` is still 10, `result` is 1004
```

### Standalone `do` blocks

A `do` block creates an isolated scope for temporary variables and evaluates to its last expression:

```moonscript
scale = 2

adjusted = do
  padding = 4
  scale * 10 + padding  -- 24

-- `padding` is not visible here
```

### `export` and module tables

MoonScript only creates global variables when you use `export` (such as `export VERSION = 1`).
In practice, returning a module table (`{ :fn }`) is preferred over polluting the global environment.
