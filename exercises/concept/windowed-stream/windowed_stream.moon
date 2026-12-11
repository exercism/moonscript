-- Task 1: Stateless step range iterator
step_range = (start, stop, step = 1) ->
  -- Return (iter_fn, state, initial_control) for integers from `start` to `stop` by `step`.

-- Task 2: Stateful sliding window generator
sliding_window = (seq, size) ->
  -- Return a generator function yielding consecutive slices of length `size`.

-- Task 3: Stateful filtered traversal
above_threshold = (seq, min_value) ->
  -- Return a generator function yielding values in `seq` that are >= `min_value`.

-- Task 4: Inspect table entries with `next`
next_entry = (tbl, key) ->
  -- Return the next `key, value` pair after `key` in `tbl`.

{
  :step_range
  :sliding_window
  :above_threshold
  :next_entry
}
