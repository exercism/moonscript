# Design

## Goal

The goal of this exercise is to introduce 1-based sequence tables, the `#` length operator, MoonScript inclusive slicing, and core `table` library functions.

## Learning objectives

- Create an empty sequence literal (`{}`).
- Index and count elements in a 1-based sequence (`list[1]`, `#list`).
- Insert and remove elements with `table.insert` and `table.remove` without leaving `nil` holes.
- Extract a sub-sequence using MoonScript inclusive slicing (`*list[start, stop]`) or `table.move`.
- Sort and join sequences in place or into strings with `table.sort` and `table.concat`.

## Out of scope

- Key-value tables, `:var` punning, and `next` emptiness checks.
- Generic `for` loops and general list comprehensions with `when` filters.
- Custom `table.sort` comparator functions.
- Pre-allocating tables with `table.create`.

## Concepts

The Concepts this exercise unlocks are:

- `sequences`

## Prerequisites

- `numbers`
- `booleans`
- `strings`
