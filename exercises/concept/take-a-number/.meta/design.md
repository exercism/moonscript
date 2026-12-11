# Design

## Goal

The goal of this exercise is to introduce coroutines.

## Learning objectives

- Build an endless generator with `coroutine.wrap`.
- Use a wrapped coroutine as the iterator of a `for` loop.
- Write a coroutine that receives values through `yield` and keeps state between resumes.
- Resume a coroutine and check whether it succeeded.
- Inspect and close a coroutine with `coroutine.status` and `coroutine.close`.
- Check `coroutine.isyieldable` before yielding.

## Out of scope

- Scheduling several coroutines against each other.
- Error handling inside coroutines.
- The `"normal"` and `"running"` statuses.

## Concepts

The Concepts this exercise unlocks are:

- `coroutines`

## Prerequisites

- `iterators`
- `closures`
