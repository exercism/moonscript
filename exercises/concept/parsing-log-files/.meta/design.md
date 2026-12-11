# Design

## Goal

The goal of this exercise is to introduce Lua string patterns.

## Learning objectives

- Use anchors, character classes, and escaped characters to check the shape of a string.
- Extract part of a match with a capture.
- Collect repeated matches with `gmatch`.
- Match balanced delimiters with `%b`.
- Replace text with `gsub`, using a capture in the replacement string and a table as the replacement.
- Find whole words with the frontier pattern.

## Out of scope

- Position captures and back-references.
- A function as the replacement in `gsub`.
- The `re` module and LPeg (covered in `re-parsing`, `lpeg-patterns`, and `lpeg-captures`).

## Concepts

The Concepts this exercise unlocks are:

- `lua-patterns`

## Prerequisites

- `strings`
- `loops`
- `key-value-tables`
