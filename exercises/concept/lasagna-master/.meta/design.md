# Design

## Goal

The goal of this exercise is to practice MoonScript default parameter values, multiple return values, variadic arguments (`...`), and explicit early or bare `return`.

## Learning objectives

- Handle missing arguments and early exits with `return`.
- Define default parameter values, including defaults that reference earlier parameters.
- Return multiple values from a function and capture them on the caller side.
- Suppress MoonScript's implicit return value with a bare `return`.
- Accept variadic arguments (`...`) and inspect or collect them with `select` and `{...}`.
- Unpack a sequence into multiple return values with `table.unpack`.

## Out of scope

- `for` and `while` loops over variadic tables.
- Key-value tables and named options tables.
- Closures and higher-order callbacks.

## Concepts

The Concepts this exercise unlocks are:

- `functions`

## Prerequisites

- `conditionals`
- `sequences`
