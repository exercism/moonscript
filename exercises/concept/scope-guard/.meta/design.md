# Design

## Goal

The goal of this exercise is to introduce MoonScript's lexical scoping rules and the constructs used to control variable visibility and upvalue mutation (`local`, `local *`, `using`, and `do` block expressions).

## Learning objectives

- Distinguish between creating a new local variable and reassigning an outer variable in MoonScript.
- Use `local <name>` to shadow an outer binding without mutating it.
- Use `using nil` and `using <name>` clauses in function parameter lists to guard outer state against unintended reassignment.
- Use `local *` to forward-declare mutually recursive functions.
- Use a `do` block expression to isolate temporary state inside an inner scope.

## Out of scope

- Bulk exports (`export *`, `export ^`) and `local ^`.
- Lua's `_ENV` table and Lua 5.5's `global` keyword.
- Closures as higher-order factory functions (covered in `closures`) and module imports (`require` / `import`, covered in `modules-and-imports`).

## Concepts

The Concepts this exercise unlocks are:

- `lexical-scope`

## Prerequisites

- `functions`
