# Design

## Goal

The goal of this exercise is to introduce Lua's generic `for ... in` iterator protocol in MoonScript using stateless iterators, stateful generator functions, and `next`.

## Learning objectives

- Return the three-value `(iter_fn, state, initial_control)` protocol from a stateless iterator factory.
- Implement a stateful generator function that tracks traversal state across calls and returns `nil` when exhausted.
- Use `next` to inspect key-value entries in a table.
- Combine custom iterators with MoonScript's generic `for ... in` loop.

## Out of scope

- Coroutine-based iterators (`coroutine.wrap`, covered in `coroutines`).
- Custom `__pairs` metamethods (covered in `metatables`).
- List comprehensions over custom iterators (covered in `list-comprehensions`).

## Concepts

The Concepts this exercise unlocks are:

- `iterators`

## Prerequisites

- `table-comprehensions`
- `functions`
