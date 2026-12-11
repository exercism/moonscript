# Design

## Goal

The goal of this exercise is to introduce closures and higher-order functions.

## Learning objectives

- Return a function from a factory that remembers the factory's arguments.
- Keep mutable state in an upvalue that persists between calls.
- Take functions as arguments and combine them into a pipeline.
- Build a comparator function and use it with `table.sort`.
- Pass an inline `->` callback that updates an outer variable.

## Out of scope

- The `using` clause and explicit `local` declarations (covered in `lexical-scope`).
- Variadic functions.
- Closures created inside loops.
- Coroutines (covered in `coroutines`).

## Concepts

The Concepts this exercise unlocks are:

- `closures`

## Prerequisites

- `functions`
- `list-comprehensions`
