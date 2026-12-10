# Design

## Goal

The goal of this exercise is to practice MoonScript key-value tables, `:var` variable punning, computed keys, `nil` key deletion, and `next` emptiness checks.

## Learning objectives

- Construct a key-value table with computed keys (`[expr]: value`) and brace-free syntax.
- Read and update entries dynamically with bracket notation (`tbl[key]`).
- Delete entries from a table by assigning `nil`.
- Check whether an arbitrary table is empty using `next(tbl) == nil`.
- Build records concisely using `:var` variable punning.

## Out of scope

- Iterating key-value tables with `pairs` or table comprehensions.
- `if`/`else` conditionals and `for` loops.
- Key-value destructuring.

## Concepts

The Concepts this exercise unlocks are:

- `key-value-tables`

## Prerequisites

- `sequences`
- `strings`
- `booleans`
