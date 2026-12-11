# Design

## Goal

The goal of this exercise is to introduce MoonScript table comprehensions (`{key_expr, val_expr for ...}`) for transforming, filtering, indexing, and inverting key-value tables.

## Learning objectives

- Iterate over key-value tables with `pairs` inside a `{...}` table comprehension.
- Transform values across a table without mutating the original table.
- Filter table comprehension entries using `when` guards.
- Index a sequence into a `true`-valued lookup table using `{item, true for item in *seq}`.
- Invert key-value mappings by swapping the key and value expressions.

## Out of scope

- List comprehensions (`[...]`) and numeric range comprehensions.
- Custom iterators (`next`, stateless, or stateful generators).
- Destructuring patterns in `for` loops or function parameters.
- Handling duplicate-key collisions during table inversion.

## Concepts

The Concepts this exercise unlocks are:

- `table-comprehensions`

## Prerequisites

- `loops`
- `key-value-tables`
