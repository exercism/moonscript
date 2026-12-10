# Introduction

## Booleans

MoonScript has a `boolean` type with two literal values: `true` and `false`.
It also has `nil`, a distinct value that represents the absence of a value (such as an omitted function argument).

### Truthiness

In MoonScript and Lua, **only `false` and `nil` are falsy**.
Every other value is **truthy**, including `0`, empty strings `""`, and empty tables `{}`.

```moonscript
is_ready = true
is_empty = false
missing = nil
zero = 0          -- truthy in MoonScript and Lua!
```

### Logical operators

MoonScript uses keyword logical operators: `and`, `or`, and `not`.
Note that `!` is used to call a zero-argument function, not for logical negation.

Unlike languages where `and` and `or` always produce `true` or `false`, MoonScript's `and` and `or` **short-circuit and return one of their operands**:

- `a and b` evaluates `a`; if `a` is falsy (`false` or `nil`), it returns `a` without evaluating `b`; otherwise, it evaluates and returns `b`.
- `a or b` evaluates `a`; if `a` is truthy, it returns `a` without evaluating `b`; otherwise, it evaluates and returns `b`.
- `not a` always returns a boolean: `true` if `a` is falsy, and `false` if `a` is truthy.

```moonscript
can_enter = (has_key, is_open) ->
  has_key and is_open

can_enter true, false   -- false
can_enter false, true   -- false
can_enter true, true    -- true

fallback = nil or "default"   -- "default"
kept = 0 or 42                -- 0 (because 0 is truthy)
negated = not nil             -- true
```

Among the logical operators, `not` has the highest precedence, followed by `and`, and then `or`.
Use parentheses `(...)` whenever you want to make grouping explicit or override precedence.

### Equality operators

Use `==` to test whether two values are equal, and `!=` (or Lua's `~=`) to test whether they are unequal.
MoonScript never coerces types during equality checks, so values of different types are never equal.

```moonscript
5 == 5          -- true
5 != 6          -- true
5 ~= 6          -- true (equivalent to !=)
0 == false      -- false (number vs. boolean)
nil == false    -- false (nil vs. boolean)
```

### Default assignment with `or=`

MoonScript provides the `or=` update operator to assign a fallback value when a variable is falsy:

```moonscript
greet_name = (name) ->
  name or= "stranger"
  name

greet_name "Annalyn"   -- "Annalyn"
greet_name nil         -- "stranger"
```

Because `name or= "stranger"` compiles to `name = name or "stranger"`, it replaces **both `nil` and `false`**.
If `false` is a meaningful input that should not be overwritten, check `value == nil` explicitly (for example with `if`, covered in the `conditionals` concept) instead of using `or=`.
