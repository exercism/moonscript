# Introduction

## Table Comprehensions

MoonScript **table comprehensions** build a new key-value table in a single expression wrapped in curly braces (`{...}`).
Inside the braces, provide both a key expression and a value expression separated by a comma before the `for` clause: `{key_expr, val_expr for ...}`.

### Iterating key-value tables with `pairs`

Use Lua's `pairs(tbl)` iterator inside a table comprehension to loop over every key-value pair in a table:

```moonscript
prices = {apple: 2, banana: 1, cherry: 5}
doubled = {item, cost * 2 for item, cost in pairs prices}
-- {apple: 4, banana: 2, cherry: 10}
```

Because Lua hash tables do not preserve insertion order, `pairs` yields entries in an unspecified order.

### Filtering with `when`

Add a `when condition` clause at the end of a `for` clause to include only entries where `condition` is truthy:

```moonscript
scores = {alice: 92, bob: 58, carol: 85}
passing = {name, score for name, score in pairs scores when score >= 70}
-- {alice: 92, carol: 85}
```

### Inverting keys and values

Swap the key and value expressions to invert a mapping:

```moonscript
codes = {red: 1, green: 2, blue: 3}
by_code = {code, name for name, code in pairs codes}
-- {[1]: "red", [2]: "green", [3]: "blue"}
```

### Indexing sequences into lookup tables

A table comprehension can iterate over a sequence with `*seq` (or a numeric range) and produce a key-value lookup table:

```moonscript
allowed = {"read", "write", "admin"}
lookup = {role, true for role in *allowed}
-- {read: true, write: true, admin: true}
```

This turns repeated membership checks into constant-time `lookup[role]` lookups instead of scanning the sequence with a loop.
