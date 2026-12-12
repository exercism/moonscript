# Design

## Goal

The goal of this exercise is to introduce class metamethods.

## Learning objectives

- Define a metamethod in a class body.
- Customize string conversion with `__tostring`.
- Customize equality with `__eq`.
- Overload arithmetic with `__add`, `__sub`, `__unm`, and `__mul`, returning new objects.
- Customize ordering with `__lt` and `__le`, and get `>` and `>=` for free.
- Make instances callable with `__call`.

## Out of scope

- Multiplication with a number on the left, which requires a function written with `->`.
- Metamethods in subclasses.
- `__index` and `__newindex`, which belong to the `metatables` concept.

## Concepts

The Concepts this exercise unlocks are:

- `class-metamethods`

## Prerequisites

- `inheritance`
