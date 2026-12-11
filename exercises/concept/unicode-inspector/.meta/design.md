# Design

## Goal

The goal of this exercise is to introduce UTF-8 text handling.

## Learning objectives

- Tell the difference between the number of bytes and the number of characters in a string.
- Count characters and detect invalid text with `utf8.len`.
- Visit codepoints with `utf8.codes`.
- Build text from codepoints with `utf8.char`.
- Slice text at character boundaries with `utf8.offset`.

## Out of scope

- Combining characters and grapheme clusters.
- `utf8.charpattern` and Lua patterns (covered in `lua-patterns`).
- `utf8.codepoint`.

## Concepts

The Concepts this exercise unlocks are:

- `utf8-strings`

## Prerequisites

- `strings`
- `loops`
