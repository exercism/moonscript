# Introduction

## Basics

MoonScript is a dynamic language that compiles to Lua.
It is expression-oriented, meaning most code constructs evaluate to a value.
Instead of curly braces or `end` keywords, MoonScript uses **significant whitespace** -- line breaks and consistent indentation -- to group blocks of code.
The language accepts any consistent indentation (spaces or tabs); by convention, this track uses 2 spaces per indentation level and avoids tabs.

### Comments and variables

Single-line comments start with `--` and continue to the end of the line.

Variables are dynamically typed and created by assigning a value with `=`.
Every newly assigned variable is **local by default** to the file or indented block where it first appears.
By convention, variable and function names use `snake_case`, while values intended to remain constant use `SCREAMING_SNAKE_CASE`.

```moonscript
-- Constants and variables are local by default
PIXELS_PER_UNIT = 16
grid_width = 10
grid_width = 12 -- updates the existing variable
```

### Basic arithmetic

MoonScript supports standard arithmetic operators including addition (`+`), subtraction (`-`), unary negation (`-x`), and multiplication (`*`).
Multiplication (`*`) has higher precedence than addition (`+`) and subtraction (`-`), and parentheses `(...)` group operations when you need a different evaluation order.

```moonscript
subtotal = 20 + 5 * 3     -- 35
adjusted = (20 + 5) * 3   -- 75
remaining = 100 - subtotal -- 65
```

### Functions and implicit returns

Functions are values created with the thin arrow `->` and assigned to variables.
List any parameters inside parentheses before `->`.
When a function takes no arguments, the empty `()` parameter list is optional in MoonScript and omitted by convention on this track.
For a multi-line function, indent its body on the lines below `->`.

MoonScript functions **implicitly return** the value of the last expression evaluated in their body -- no `return` keyword is needed.
Note that variable assignment (`=`) does not return a value, so the final line of a function must be the expression you want to return rather than an assignment.

```moonscript
DEFAULT_MARGIN = 8

-- Zero-argument function (no parentheses before ->)
default_margin = -> DEFAULT_MARGIN

-- Single-line function with one parameter
double_span = (span) -> span * 2

-- Multi-line function with an indented body
framed_width = (content_width, border_width) ->
  total_borders = border_width * 2
  content_width + total_borders
```

### Calling functions

Call a zero-argument function by placing `!` right after its name (`default_margin!`) or by using empty parentheses (`default_margin()`); this track prefers `!`.
When passing arguments, you can attach parentheses directly to the function name with no space in between, as in `framed_width(120, 4)`.
Alternatively, omit the parentheses and separate the function name from its arguments with a space, as in `framed_width 120, 4`.

When using a function call inside an arithmetic expression, either write `double_span(10)` with argument parentheses or group the call as `(double_span 10)`.
Without parentheses, `double_span 10 + 5` passes `10 + 5` as the argument to `double_span` instead of adding `5` to the result.

```moonscript
margin = default_margin!              -- 8
box = framed_width 120, 4             -- 128

padded_a = double_span(10) + margin   -- 28
padded_b = (double_span 10) + margin  -- 28
```

### Returning a module table

Each MoonScript file acts as a module that implicitly returns its final expression when loaded by another file.
To export functions or constants, a module ends with a **table** (`{ ... }`), which is MoonScript and Lua's built-in container for `name: value` entries.

When functions in a module reference constants or one another, a clean pattern is to define local bindings first, then export them on the final line using `:name` shorthand (which expands to `name: name`).
Note that the leading `:` on each name is required to export it as a named table entry:

```moonscript
BASE_POINTS = 50

default_lives = -> 3

streak_bonus = (wins) -> wins * 10

total_score = (wins) ->
  BASE_POINTS + streak_bonus(wins)

{ :BASE_POINTS, :default_lives, :streak_bonus, :total_score }
```

When exported entries do not need to reference one another, you can also define them directly inside the returned table using `name: value` pairs (commas are optional when entries appear on separate lines):

```moonscript
{
  BASE_POINTS: 50
  default_lives: -> 3
  streak_bonus: (wins) -> wins * 10
}
```

Entries defined inline inside `{ ... }` are table fields rather than local variables, so they cannot refer to sibling entries by bare name.

When another file (such as a test suite) loads the module into a variable like `scoring`, it accesses exported entries on the returned table with dot notation: `scoring.BASE_POINTS`, `scoring.default_lives!`, or `scoring.streak_bonus 3`.
