# Design

## Goal

The goal of this exercise is to introduce MoonScript strings, 1-based inclusive slicing, `\` string method calls, and `#{}` interpolation / `..` concatenation.

## Learning objectives

- Slice strings using 1-based inclusive indices (`sub 1, 1` and `sub 2`) and negative indices (`sub -1`).
- Transform string casing using `\` method calls (`\upper!` and `\lower!`) and method chaining.
- Combine strings using `#{}` interpolation or `..` concatenation.
- Reuse module-local helper functions across exported functions.

## Out of scope

- Multi-line strings and raw long brackets (`[[...]]`, `[=[...]=]`).
- Whitespace trimming and pattern matching (`lua-patterns`).
- Multi-byte UTF-8 character slicing (`utf8-strings`).

## Concepts

The Concepts this exercise unlocks are:

- `strings`

## Prerequisites

- `basics`
