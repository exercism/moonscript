# Design

## Goal

The goal of this exercise is to introduce metatables.

## Learning objectives

- Attach a metatable with `setmetatable`, and read it with `getmetatable`.
- Use a table as `__index` to provide fallback values.
- Use `rawget` to find out whether a table holds a key.
- Use a function as `__index`, and `rawset` to store a computed value.
- Use a function as `__newindex` to check writes.
- Build a proxy: an empty table that forwards reads and intercepts all writes.

## Out of scope

- `rawequal`, `rawlen`, `__metatable`, `__len`, and `__pairs`.
- A table as `__newindex`.
- How MoonScript classes use metatables.
- Metatables on tables that are also class instances.

## Concepts

The Concepts this exercise unlocks are:

- `metatables`

## Prerequisites

- `class-metamethods`
- `inheritance`
