# Introduction

## List Comprehensions

MoonScript **list comprehensions** build a new 1-based sequence from one or more loops in a single concise expression wrapped in square brackets (`[...]`).

### Mapping over sequences and numeric ranges

Write `[expr for item in *seq]` to transform every element of `seq`, or `[expr for i = start, stop]` (with an optional `, step`) to generate values from a numeric range:

```moonscript
nums = {1, 2, 3, 4}
doubled = [n * 2 for n in *nums]          -- {2, 4, 6, 8}
squares = [i * i for i = 1, 5]             -- {1, 4, 9, 16, 25}
evens = [i for i = 2, 8, 2]                -- {2, 4, 6, 8}
```

You can also slice with `*seq[start, stop]` inside a comprehension (`[x for x in *nums[2, 3]]`).

### Filtering with `when`

Add a `when condition` guard at the end of a `for` clause to include only elements where `condition` is truthy:

```moonscript
nums = {1, 2, 3, 4, 5, 6}
even_squares = [n * n for n in *nums when n % 2 == 0]  -- {4, 16, 36}
```

### Nested multi-`for` comprehensions

Chain multiple `for` clauses inside `[...]` to flatten nested iteration into a single sequence.
The leftmost `for` clause is the outer loop, and each subsequent `for` clause is nested inside it:

```moonscript
coords = [{x, y} for x in *{1, 2} for y in *{10, 20}]
-- {{1, 10}, {1, 20}, {2, 10}, {2, 20}}

-- A nested sequence can also be flattened in one expression:
matrix = {{1, 2}, {3, 4}}
flat = [n for row in *matrix for n in *row]  -- {1, 2, 3, 4}
```

### Preferring comprehensions over accumulation loops

By track convention, prefer list comprehensions over creating an empty `{}` table and calling `table.insert` in a `for` loop.
Comprehensions are shorter, avoid setting up and mutating an accumulator table, and work directly as implicit function return values.

```moonscript
-- Avoid an imperative accumulation loop when a comprehension fits:
evens = {}
for n in *{1, 2, 3, 4}
  if n % 2 == 0
    table.insert evens, n * 2

-- Preferred:
evens = [n * 2 for n in *{1, 2, 3, 4} when n % 2 == 0]
```
