# Introduction

## Iterators

MoonScript's generic `for ... in` loop is built on Lua's three-value iterator protocol.
You can use built-in iterators like `pairs` and `next`, or write your own stateless and stateful iterator functions.

### The generic `for ... in` protocol

When you write `for a, b in expr_list`, MoonScript evaluates `expr_list` to obtain up to three values.
`expr_list` can be either a single call that returns multiple values or up to three comma-separated expressions:

1. An **iterator function** `iter(state, control)`.
2. An **invariant state** value `state` (passed unchanged on every step).
3. An initial **control variable** `control`.

On each iteration, the loop calls `iter(state, control)`.
The first returned value becomes the new `control` variable (and the first loop variable `a`), and any additional returned values fill `b`, `c`, and so on.
When the first returned value is `nil`, the loop stops.
When an iterator returns only one value per step (as in the example below), use a single loop variable.

```moonscript
step_iter = (limit, current) ->
  next_val = current + 2
  return nil if next_val > limit
  next_val

evens = {}
for n in step_iter, 6, 0
  table.insert evens, n
-- {2, 4, 6}
```

### `next`, `pairs`, and `ipairs`

Lua's built-in table iterators implement this protocol:

- `next(tbl [, key])` returns the next `key, value` pair after `key` (or the first pair when `key` is `nil`), and returns `nil` when there are no more keys.
- `pairs(tbl)` returns `next, tbl, nil`, iterating over all key-value entries in arbitrary order.
- `ipairs(tbl)` iterates over contiguous 1-based integer keys `1, 2, ...` until the first `nil` value.

By track convention, prefer `*seq` (`for item in *seq`) over `ipairs(seq)` for sequences because `*seq` compiles to a direct numeric index loop without function-call overhead.

### Stateless iterators

A **stateless iterator** keeps all traversal state in the invariant `state` and `control` arguments, so it allocates no per-loop function.
A factory function simply returns the three values `iter_fn, state, initial_control`.
By convention, `_` is used as a regular variable name for parameters you do not need to read (here, the unused invariant `state`):

```moonscript
-- `_` ignores the unused invariant state
countdown_iter = (_, current) ->
  next_val = current - 1
  return nil if next_val < 0
  next_val

countdown = (start) -> countdown_iter, nil, start + 1  -- start + 1 so the first step yields start

ticks = {}
for n in countdown 3
  table.insert ticks, n
-- {3, 2, 1, 0}
```

If you need extra configuration (such as a `stop` and `step`), pack it into `state` (for example, `{ :stop, :step }`) so `iter_fn` can remain a single shared function with no per-loop local state.

### Stateful generator functions

A **stateful iterator** (generator) is an inner function, implicitly returned at the end of a factory function, that stores its progress in local variables declared in the enclosing factory call.
Each call to the returned inner function remembers and updates those outer local variables.
Because the inner `->` ignores `(state, control)`, it takes no parameters, and the factory returns only the inner function (leaving `state` and `control` as `nil`):

```moonscript
sliding_pairs = (seq) ->
  index = 0
  ->
    index += 1
    return nil if index >= #seq
    {seq[index], seq[index + 1]}

pairs_list = {}
for pair in sliding_pairs {10, 20, 30, 40}
  table.insert pairs_list, pair
-- {{10, 20}, {20, 30}, {30, 40}}
```

Each call to `sliding_pairs` creates a fresh `index`, advances it on every step, and returns `nil` when the sequence is exhausted.
