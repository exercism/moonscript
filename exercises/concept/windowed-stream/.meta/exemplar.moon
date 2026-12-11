step_iter = (state, current) ->
  return nil if state.step <= 0
  next_val = if current == nil then state.start else current + state.step
  return nil if next_val > state.stop
  next_val

step_range = (start, stop, step = 1) ->
  step_iter, { :start, :stop, :step }, nil

sliding_window = (seq, size) ->
  index = 0
  ->
    return nil if size <= 0
    index += 1
    return nil if index + size - 1 > #seq
    win = {}
    for item in *seq[index, index + size - 1]
      table.insert win, item
    win

above_threshold = (seq, min_value) ->
  index = 0
  ->
    while index < #seq
      index += 1
      val = seq[index]
      return val if val >= min_value
    nil

next_entry = (tbl, key) ->
  next tbl, key

{
  :step_range
  :sliding_window
  :above_threshold
  :next_entry
}
