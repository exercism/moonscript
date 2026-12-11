# Introduction

## Class Metamethods

A **metamethod** is a method with a special name that starts with two underscores.
Lua calls it for you when an object is used with an operator or a built-in function.
You define metamethods in a `class` body just like ordinary methods.
They let your own objects work with `print`, `==`, `+`, `<`, and even `()`.

### Converting to a string with `__tostring`

`tostring` converts any value to a string.
`tostring`, `print`, and string interpolation all call `__tostring`:

```moonscript
class Point
  new: (@x, @y) =>

  __tostring: =>
    "(#{@x}, #{@y})"

point = Point 3, 4
tostring point  -- "(3, 4)"
print point     -- prints (3, 4)
"at #{point}"   -- "at (3, 4)"
```

Without it, an object prints as something like `table: 0x5581a3c0`, which is Lua's default text for a table.

### Arithmetic

Each arithmetic operator has a metamethod:

| Operator | Metamethod |
| --- | --- |
| `a + b` | `__add` |
| `a - b` | `__sub` |
| `a * b` | `__mul` |
| `a / b` | `__div` |
| `-a` | `__unm` |

With `=>`, `self` is the left operand, and the parameter is the right operand.
This assumes the left operand is one of your objects.
Return a **new** object rather than changing `self`, so `a + b` leaves both `a` and `b` unchanged:

```moonscript
class Point
  new: (@x, @y) =>

  __add: (other) =>
    Point @x + other.x, @y + other.y

  __unm: =>
    Point -@x, -@y

a = Point 1, 2
b = Point 10, 20
sum = a + b
sum.x  -- 11
a.x    -- 1
(-a).y -- -2
```

The parentheses make `.y` apply to the negated point.

### Comparison

Three metamethods control comparison:

| Operator | Metamethod |
| --- | --- |
| `a == b` and `a ~= b` | `__eq` |
| `a < b` and `a > b` | `__lt` |
| `a <= b` and `a >= b` | `__le` |

You never write `__gt` or `__ge`.
Lua turns `a > b` into `b < a`, and `a >= b` into `b <= a`.
You do still write `__lt` and `__le` yourself.
`__le` is not worked out from `__lt`, so a class that supports `<=` needs both.

```moonscript
class Version
  new: (@major, @minor) =>

  __eq: (other) =>
    @major == other.major and @minor == other.minor

  __lt: (other) =>
    @major < other.major or (@major == other.major and @minor < other.minor)

  __le: (other) =>
    @ == other or @ < other

Version(1, 2) == Version(1, 2)  -- true
Version(1, 2) < Version(1, 10)  -- true
Version(2, 0) >= Version(1, 9)  -- true
```

Inside `__le`, `@` is `self`, so `@ == other` calls `__eq` and `@ < other` calls `__lt`.

Without `__eq`, two different objects are never equal, even if all their fields match.
`__eq` is only used when both sides are tables, so `Version(1, 2) == 5` is just `false`.

### Calling an object with `__call`

If a class has a `__call` method, you can call its instances like functions.
The arguments you pass arrive after `self`:

```moonscript
class Multiplier
  new: (@factor) =>

  __call: (value) =>
    value * @factor

triple = Multiplier 3
triple 14  -- 42
```

`triple 14` calls the object itself, so there is no `\` and no method name.
