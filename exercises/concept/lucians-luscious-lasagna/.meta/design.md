# Design

## Goal

The goal of this exercise is to introduce MoonScript basics: significant whitespace (using the track's 2-space indentation convention), `--` comments, local-by-default variable and constant assignment, `->` function literals with implicit returns, optional call parentheses and `!` zero-argument invocation, basic `+`, `-`, and `*` arithmetic, and returning a module table.

## Learning objectives

- Structure multi-line MoonScript code with significant whitespace (following the track's 2-space indentation convention) and document code with `--` comments.
- Bind local-by-default variables (`snake_case`) and constants (`SCREAMING_SNAKE_CASE`) with `=`.
- Define zero-argument and parameterized function literals with `->` that implicitly return their final expression.
- Invoke zero-argument functions with `!` and parameterized functions with or without parentheses.
- Perform basic arithmetic with `+`, `-`, and `*`.
- Export functions from a MoonScript file by returning a module table (`{ :fn }` or `{ fn: -> ... }`).

## Out of scope

- Float division (`/`), floor division (`//`), modulo (`%`), exponentiation (`^`), bitwise operators, `math` functions, and compound update assignments (`+=`, `-=`, `*=`), which are covered in `numbers`.
- Booleans, `nil`, equality operators, and truthiness, which are covered in `booleans`.
- String literals, interpolation, and concatenation, which are covered in `strings`.
- Conditional branching (`if`, `unless`, `switch`), which is covered in `conditionals`.
- Default parameter values, multiple return values, variadic arguments, and explicit early `return`, which are covered in `functions`.
- Loading modules with `require` and `import ... from`, which are covered in `modules-and-imports`.

## Concepts

The Concepts this exercise unlocks are:

- `basics`

## Prerequisites

There are no prerequisites for this exercise.
