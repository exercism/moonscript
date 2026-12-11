# Instructions

You are building **Windowed Stream**, a small data-streaming utility that provides custom iterators for `for ... in` loops.
Your module needs to support stateless step ranges, stateful sliding windows, filtered value traversal, and `next`-based key inspection.
The examples below call your functions through the table your module returns, written as `WindowedStream.step_range` and so on.

## 1. Stateless step range iterator

Implement `step_range(start, stop, step = 1)` as a **stateless iterator** factory that returns `(iter_fn, state, initial_control)` for use in a `for ... in` loop.
The iterator yields integers starting at `start`, adding `step` on each iteration, and stopping once the next value would exceed `stop`.
If `start > stop` or `step <= 0`, the iterator yields nothing.

```moonscript
results = {}
for n in WindowedStream.step_range 2, 8, 3
  table.insert results, n
-- results is {2, 5, 8}
```

## 2. Stateful sliding window generator

Implement `sliding_window(seq, size)` as a **stateful generator** that returns an iterator function yielding consecutive slices of length `size` from `seq`.
Each slice should be a sequence table containing `seq[i]` through `seq[i + size - 1]`.
If `size <= 0` or `size > #seq`, the generator yields nothing.

```moonscript
results = {}
for win in WindowedStream.sliding_window {10, 20, 30, 40}, 2
  table.insert results, win
-- results is {{10, 20}, {20, 30}, {30, 40}}
```

## 3. Stateful filtered traversal

Implement `above_threshold(seq, min_value)` as a **stateful generator** that yields each element in `seq` that is greater than or equal to `min_value`, preserving order.

```moonscript
results = {}
for v in WindowedStream.above_threshold {3, 12, 7, 15}, 10
  table.insert results, v
-- results is {12, 15}
```

## 4. Inspect table entries with `next`

Implement `next_entry(tbl, key)` to return the next `key, value` pair in `tbl` after `key` (or the first pair when `key` is `nil`), returning `nil` when there are no more entries.

```moonscript
k, v = WindowedStream.next_entry {a: 1}, nil  -- "a", 1
```
