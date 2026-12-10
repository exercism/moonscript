# Design

## Goal

The goal of this exercise is to practice raising errors with `error` and `assert`, catching errors in protected mode with `pcall`, and returning or unwrapping `nil, err` pairs.

## Learning objectives

- Validate inputs and raise exact error messages with `assert` and `error`.
- Catch raised errors safely using `pcall`.
- Convert a protected-call failure into a `nil, err` return tuple.
- Unwrap a `nil, err` return tuple with `assert`.

## Out of scope

- Custom `xpcall` message handlers and `debug.traceback`.
- String pattern matching on error messages.
- Custom error tables or metatables.

## Concepts

The Concepts this exercise unlocks are:

- `error-handling`

## Prerequisites

- `functions`
