# Design

## Goal

The goal of this exercise is to introduce the Penlight modules `pl.List`, `pl.Set`, and `pl.tablex`.

## Learning objectives

- Make a `List` and use `slice`, `map`, `filter`, `reduce`, `join`, and `sort`.
- Know that `reduce` gives `nil` for an empty list.
- Make a `Set` from a list, and use the operators for the intersection, the union, and the subset.
- Copy a table with its tables inside using `tablex.deepcopy`.
- Compare tables by content with `tablex.deepcompare`.
- Combine tables with `tablex.merge`, and know what its last argument does.
- Use `tablex.keys` to get the field names of a table.

## Out of scope

- `tablex.index_map`, `tablex.values`, and the other functions of `pl.tablex`.
- Operator names for the function arguments, such as `"+"`.
- Other Penlight modules.
- Changing a table in place, with `tablex.update` or `List(plain)`.

## Concepts

The Concepts this exercise unlocks are:

- `penlight`

## Prerequisites

- `modules-and-imports`
- `list-comprehensions`
- `classes`
