# Design

## Goal

The goal of this exercise is to introduce booleans, `nil`, MoonScript/Lua truthiness, logical operators (`not`, `and`, `or`), and `or=` default assignment.

## Learning objectives

- Negate boolean values with `not`.
- Combine boolean conditions using short-circuit `and` and `or` with explicit grouping.
- Apply `or=` to assign a fallback value when an argument is `nil` or `false`.
- Observe MoonScript and Lua truthiness rules (specifically that `""` is truthy while `nil` and `false` are falsy).

## Out of scope

- Conditional branching statements (`if`, `elseif`, `else`, `unless`).
- Equality and inequality operators (`==`, `!=`, `~=`) beyond boolean predicates.
- Guarding `or=` against `false` when `false` should be preserved.

## Concepts

The Concepts this exercise unlocks are:

- `booleans`

## Prerequisites

- `basics`
