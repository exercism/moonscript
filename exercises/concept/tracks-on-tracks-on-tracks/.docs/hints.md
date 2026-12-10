# Hints

## General

- Every function in this exercise can be written as a single list comprehension `[...]` without creating an empty `{}` or calling `table.insert`.
- See the [MoonScript comprehensions reference][moonscript-comp] for details.

## 1. Tag languages with their 1-based index

- Use a numeric range comprehension from `1` to `#languages` and build `{i, languages[i]}` for each index.

## 2. Filter languages by minimum length

- Iterate over `*languages` and add a `when` guard comparing `#lang` to `min_length`.

## 3. Collect languages at odd positions

- Use a numeric range comprehension with a step of `2`.

## 4. Slice a range of tracks

- Clamp the bounds with `math.max` and `math.min` before iterating `*languages[first, last]`.
- See the [MoonScript slicing reference][moonscript-slicing] for details.

## 5. Flatten grouped tracks

- Chain two `for ... in *...` clauses inside a single `[...]` comprehension: the outer loop iterates over `track_groups`, and the inner loop iterates over each group.

## 6. Pair tracks from two groups

- Chain two `for` clauses over `*first_group` and `*second_group`, and add a `when` guard comparing the two elements with `!=`.

[moonscript-comp]: https://moonscript.org/reference/#the_language/comprehensions
[moonscript-slicing]: https://moonscript.org/reference/#the_language/comprehensions/slicing
