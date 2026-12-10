# Introduction

## Sequences

In MoonScript, an ordered list of values is represented as a **sequence** -- a Lua table indexed by consecutive integers starting at `1`.
Create a sequence with curly braces (`{ ... }`), either on one line separated by commas or across multiple lines where commas are optional.

```moonscript
empty = {}
numbers = {10, 20, 30}

languages = {
  "Lua"
  "MoonScript"
  "Elixir"
}
```

### 1-based indexing and length

Sequence indices start at `1`, not `0`.
Read or update an element with square brackets (`[index]`), and use the `#` length operator to get the number of elements in a sequence.
Reading an index outside `1` to `#sequence` evaluates to `nil` (the absence of a value).

```moonscript
languages = {"Lua", "MoonScript", "Elixir"}

first = languages[1]           -- "Lua"
last = languages[#languages]   -- "Elixir"
count = #languages             -- 3
missing = languages[99]        -- nil

languages[2] = "Fennel"        -- replaces "MoonScript"
```

Keep sequences contiguous from `1` to `#sequence` with no `nil` gaps in between, because `#` is only guaranteed to return the true length when a sequence has no holes.

### Modifying sequences with the `table` library

Lua's built-in `table` library provides functions for modifying, combining, and reordering sequences:

- `table.insert(list, value)` appends `value` to the end of `list`, and `table.insert(list, pos, value)` inserts `value` at index `pos`, shifting later elements up.
- `table.remove(list)` removes and returns the last element, and `table.remove(list, pos)` removes and returns the element at `pos`, shifting later elements down.
- `table.concat(list [, sep [, i [, j]]])` joins elements from index `i` (default `1`) to `j` (default `#list`) into a string separated by `sep` (default `""`).
- `table.sort(list)` sorts `list` in place in ascending order (mutating `list` and returning nothing).
- `table.move(src, first, last, dest_pos [, dest])` copies elements `first` through `last` from `src` into `dest` starting at index `dest_pos` (defaulting `dest` to `src`) and returns `dest`.

```moonscript
languages = {"Lua", "Elixir"}

table.insert languages, "MoonScript"      -- {"Lua", "Elixir", "MoonScript"}
table.insert languages, 2, "Gleam"        -- {"Lua", "Gleam", "Elixir", "MoonScript"}
removed = table.remove languages, 3       -- "Elixir"; languages is {"Lua", "Gleam", "MoonScript"}

table.sort languages                      -- {"Gleam", "Lua", "MoonScript"}
joined = table.concat languages, ", "     -- "Gleam, Lua, MoonScript"
copy = table.move languages, 1, 2, 1, {}  -- copies indices 1..2 into a new {}: {"Gleam", "Lua"}
```

Note that `table.insert`, `table.remove`, `table.sort`, and `table.move` (on its destination table) mutate tables in place.
Because `table.insert` and `table.sort` return nothing (`nil`), place the sequence variable on the final line of a function when you want to return the modified sequence.

### Inclusive slicing

MoonScript supports 1-based, **inclusive** slice bounds (`items[start, stop]`) when iterating a sequence with `*`.
Because `items[start, stop]` is not valid as a standalone expression, combine it with a list comprehension (`[item for item in *items[start, stop]]`) to build a new sequence from the slice.
In this pattern, `*` iterates over the sliced elements, `item` is a temporary variable for each element, and `[...]` collects them into a new sequence (you will learn more about loops and comprehensions in later concepts).
Omitting `start` (`items[, stop]`) defaults to `1`, and omitting `stop` (`items[start, ]`) defaults to `#items`.

```moonscript
languages = {"Lua", "Gleam", "Elixir", "MoonScript", "Fennel"}

middle = [lang for lang in *languages[2, 4]]  -- {"Gleam", "Elixir", "MoonScript"}
prefix = [lang for lang in *languages[, 2]]   -- {"Lua", "Gleam"}
suffix = [lang for lang in *languages[4, ]]   -- {"MoonScript", "Fennel"}
```
