# Introduction

## Loops

MoonScript provides `for` and `while` loops for repeating work over numeric ranges, sequences, or dynamic conditions.

### Numeric `for` loops

A numeric `for` loop counts from `start` through `stop` (inclusive) with an optional `step` (defaulting to `1`):

```moonscript
sum = 0
for i = 1, 5
  sum += i
-- sum is 15

countdown = {}
for i = 6, 2, -2
  table.insert countdown, i
-- countdown is {6, 4, 2}
```

In Lua 5.5, the loop variable (`i`) is read-only inside the loop body -- do not reassign it.

### Iterating sequences with `*`

To iterate over every element of a sequence in order without managing an index, use `for item in *items`.
You can also combine `*` with MoonScript's inclusive slice bounds (`*items[start, stop]`, `*items[, stop]`, or `*items[start, ]`) to loop over a subrange:

```moonscript
languages = {"Lua", "Gleam", "Elixir", "MoonScript"}

copy = {}
for lang in *languages
  table.insert copy, lang
-- copy is {"Lua", "Gleam", "Elixir", "MoonScript"}

middle = {}
for lang in *languages[2, 3]
  table.insert middle, lang
-- middle is {"Gleam", "Elixir"}
```

By track convention, use `*` instead of Lua's `ipairs` iterator function (covered in a later concept) when iterating sequences.

### `while` loops

A `while` loop repeats its body as long as its condition is truthy:

```moonscript
remaining = 3
steps = 0
while remaining > 0
  remaining -= 1
  steps += 1
```

### `break` and `continue`

Use `break` to exit the innermost loop immediately, and `continue` to skip the rest of the current iteration and move to the next one:

```moonscript
values = {3, -1, 4, 0, 5}
positive_sum = 0

for v in *values
  continue if v < 0
  break if v == 0
  positive_sum += v
-- positive_sum is 7 (3 + 4)
```

### Returning a value after a loop

Unlike `if` and `switch`, a `for` or `while` loop at the end of a function does not implicitly return a value -- the function returns `nil` instead.
When accumulating a result inside a loop, place the result expression on the line after the loop:

```moonscript
total = (counts) ->
  sum = 0
  for count in *counts
    sum += count
  sum
```
