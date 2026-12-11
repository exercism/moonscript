# Introduction

## Penlight

Penlight is a popular library of helpers for Lua.
You do not have to install it, because `busted`, which runs your tests, needs it, so it is already there.
Each part of Penlight is its own module, which you load with `require`:

```moonscript
List = require "pl.List"
Set = require "pl.Set"
tablex = require "pl.tablex"
```

### Lists with `pl.List`

`pl.List` is a class for sequences.
A `List` is still a table, so `list[1]`, `#list`, and `for item in *list` work as before, but it also has methods:

```moonscript
List = require "pl.List"

numbers = List {10, 20, 30, 40, 50}

numbers\slice 2, 4                 -- {20, 30, 40}
numbers\slice -2                   -- {40, 50}, the last two
numbers\map (n) -> n * 2           -- {20, 40, 60, 80, 100}
numbers\filter (n) -> n > 25       -- {30, 40, 50}
numbers\reduce (a, b) -> a + b     -- 150
numbers\join ", "                  -- "10, 20, 30, 40, 50"
numbers\contains 30                -- true
```

`slice(first, last)` takes the items from `first` to `last`, and both ends are included.
A negative number counts from the end, and a missing `last` means the end.
`map`, `filter`, and `slice` return a new `List`, so you can chain them, and the original list does not change:

```moonscript
List = require "pl.List"

List({1, 2, 3, 4, 5, 6})\filter((n) -> n % 2 == 0)\map((n) -> n * n)\join ","  -- "4,16,36"
```

`reduce` takes no starting value: it starts with the first item.
It gives `nil` for an empty list, and the item itself for a list of one.

Take care with `List` and a table that you already have.
A plain table that has items at 1, 2, 3, and so on becomes the `List` itself: it is not copied, and it gets the methods.
Make the list from a new table when you need the original to stay as it is:

```moonscript
List = require "pl.List"

original = {1, 2, 3}
shared = List original
shared\append 4
#original  -- 4

original = {1, 2, 3}
separate = List [n for n in *original]
separate\append 4
#original  -- 3
```

### Sets with `pl.Set`

`pl.Set` is a class for a collection of different values, without an order.
A duplicate is stored once.
You ask whether a value is in a set with an index, which gives `true` or `nil`, and you add or remove a value by assigning to it:

```moonscript
Set = require "pl.Set"

tags = Set {"red", "round", "red"}

tags.red     -- true
tags.blue    -- nil
#tags        -- 2

tags.blue = true   -- add
tags.round = nil   -- remove
```

Penlight lets you use operators on sets.
The operators make new sets, and the operands do not change:

| Operator | Result |
| --- | --- |
| `a + b` | union: the values that are in `a` or in `b` |
| `a * b` | intersection: the values that are in both |
| `a - b` | difference: the values that are in `a` and not in `b` |
| `a ^ b` | symmetric difference: the values that are in only one of them |
| `a < b` | `true` if every value of `a` is in `b` |
| `a == b` | `true` if the sets have the same values |

```moonscript
Set = require "pl.Set"

small = Set {"red", "round"}
large = Set {"red", "round", "shiny"}

is_subset = small < large   -- true
only_large = large - small
only_large.shiny            -- true
everyone = small + large
#everyone                   -- 3
```

A set has no methods, so write `Set.values(tags)` and not `tags\values!`.
`Set.values` gives a `List`, and its order is not fixed, so sort it before you compare it.

### Tables with `pl.tablex`

`pl.tablex` is a collection of functions for tables of any kind:

```moonscript
tablex = require "pl.tablex"

record = {name: "Ada", tags: {"a", "b"}}

tablex.size record               -- 2, the number of keys
tablex.keys {x: 1, y: 2}         -- a List of "x" and "y", in any order
tablex.values {x: 1, y: 2}       -- a List of 1 and 2, in any order

copy = tablex.deepcopy record
copy.tags[1] = "z"
record.tags[1]                   -- "a", because the tables inside are copied too

tablex.deepcompare {1, {2}}, {1, {2}}  -- true
```

`tablex.copy` is a shallow copy: it copies the top level only, and the tables inside are shared with the original.
`tablex.deepcopy` also copies the tables inside.
`tablex.deepcompare(a, b)` is `true` when `a` and `b` have the same keys and values, and it compares the tables inside by their content.

`tablex.merge(a, b, all)` returns a new table:

- when `all` is `true`, it has the keys of both tables, and `b` wins when a key is in both.
- when `all` is `false` or missing, it has only the keys that are in both tables, with the values of `a`.

```moonscript
tablex = require "pl.tablex"

defaults = {volume: 5, theme: "light"}
mine = {theme: "dark"}

settings = tablex.merge defaults, mine, true
settings.volume  -- 5
settings.theme   -- "dark"
```

`tablex.index_map(list)` makes a table from the values of a list to their positions:

```moonscript
tablex = require "pl.tablex"

positions = tablex.index_map {"a", "b", "c"}
positions.b  -- 2
```
