# Hints

## General

- Review the [MoonScript loops reference][loops-ref] and the [Lua 5.5 generic for reference][lua-for-ref] for details on the `(iter_fn, state, initial_control)` protocol.

## 1. Stateless step range iterator

- The invariant `state` is passed unchanged on every call, so put everything the iterator needs to read there.
- The iterator function sees only `(state, current)`, so it must work out the next value from those two.
- Think about what `current` is on the very first call, and which initial control value you want to return.

## 2. Stateful sliding window generator

- Track the current 1-based start index in a local variable outside the returned `->` function.
- On each call, increment the index and return `nil` if `index + size - 1 > #seq`.
- Build each window as a new table so callers cannot change the original sequence by modifying a window.
- MoonScript's `*seq[start, stop]` slice form can iterate over part of a sequence.

## 3. Stateful filtered traversal

- Keep the current position in a local variable outside the returned `->` function.
- Each call may need to skip several elements before it finds one to yield.
- Return `nil` once the end of `seq` is reached.

## 4. Inspect table entries with `next`

- Lua's built-in `next(tbl, key)` function returns both the next key and its associated value (or `nil` when the table is empty or `key` is the last key); see the [Lua 5.5 basic functions reference][lua-basic-ref].

[loops-ref]: https://moonscript.org/reference/#the-language/for-loop
[lua-for-ref]: https://www.lua.org/manual/5.5/manual.html#3.3.5
[lua-basic-ref]: https://www.lua.org/manual/5.5/manual.html#6.1
