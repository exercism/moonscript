# Design

## Goal

The goal of this exercise is to introduce Parsing Expression Grammars with the `re` module.

## Learning objectives

- Match literal text and sets at the start of a string, handling letter case without a flag.
- Use the not-predicate to end a word or require the whole string.
- Replace text with `re.gsub`.
- Use counted repetition to check a fixed format.
- Search for repeated items with named rules and collect them in a table capture.
- Build a string from captures with `->`.
- Call a function from a grammar using `re.compile` and a definitions table.
- Match nested structures with a recursive rule.

## Out of scope

- Named captures, substitution captures, back-references, folding, and match-time captures.
- Using LPeg directly (a possible future `lpeg-patterns` concept).

## Concepts

The Concepts this exercise unlocks are:

- `re-parsing`

## Prerequisites

- `lua-patterns`
- `modules-and-imports`
