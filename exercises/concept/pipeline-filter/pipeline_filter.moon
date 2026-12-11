-- Task 1: Build a range filter
make_range_filter = (low, high) ->
  -- Return a predicate that accepts a reading from `low` to `high`, inclusive.

-- Task 2: Limit how many readings pass
make_limiter = (predicate, max_count) ->
  -- Return a predicate that accepts only the first `max_count` readings
  -- that `predicate` accepts.

-- Task 3: Chain transforms into a pipeline
make_pipeline = (steps) ->
  -- Return a function that passes a value through every function in `steps`, in order.

-- Task 4: Process the readings
process = (readings, predicate, transform) ->
  -- Return a new list of transformed readings, keeping only those `predicate` accepts.

-- Task 5: Rank the stations
make_comparator = (key_fn) ->
  -- Return a comparator that orders items from the smallest key to the largest.

ranked = (items, comparator) ->
  -- Return a sorted copy of `items`, leaving the original unchanged.

-- Task 6: Act on passing readings
each_passing = (readings, predicate, callback) ->
  -- Call `callback` with each reading that `predicate` accepts.

total_passing = (readings, predicate) ->
  -- Use `each_passing` to add up the readings that `predicate` accepts.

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
