make_range_filter = (low, high) ->
  (reading) -> reading >= low and reading <= high

make_limiter = (predicate, max_count) ->
  passed = 0
  (reading) ->
    return false if passed >= max_count or not predicate reading
    passed += 1
    true

make_pipeline = (steps) ->
  (value) ->
    for step in *steps
      value = step value
    value

process = (readings, predicate, transform) ->
  [transform reading for reading in *readings when predicate reading]

make_comparator = (key_fn) ->
  (a, b) -> key_fn(a) < key_fn(b)

ranked = (items, comparator) ->
  copy = [item for item in *items]
  table.sort copy, comparator
  copy

each_passing = (readings, predicate, callback) ->
  for reading in *readings
    callback reading if predicate reading

total_passing = (readings, predicate) ->
  total = 0
  each_passing readings, predicate, (reading) ->
    total += reading
  total

{
  :make_range_filter
  :make_limiter
  :make_pipeline
  :process
  :make_comparator
  :ranked
  :each_passing
  :total_passing
}
