# Instructions

You maintain the software for a network of weather stations.
Raw sensor readings need to be filtered, converted, and ranked, and the rules change often.
Instead of writing a new loop for every rule, you will build small functions that can be combined into a **Pipeline Filter**.

The examples below call your functions through the table your module returns, written as `PipelineFilter.make_range_filter` and so on.

## 1. Build a range filter

Implement `make_range_filter(low, high)`.
It returns a predicate that takes a reading and returns `true` if the reading is between `low` and `high`, including both ends, and `false` otherwise.

```moonscript
is_mild = PipelineFilter.make_range_filter 10, 20
is_mild 15  -- true
is_mild 25  -- false
```

## 2. Limit how many readings pass

Implement `make_limiter(predicate, max_count)`.
It returns a new predicate that returns `true` for only the first `max_count` readings that `predicate` accepts.
In every other case it returns `false` (not `nil`): when `predicate` rejects the reading, and once the limit has been reached.
Readings that `predicate` rejects do not count toward the limit.

```moonscript
is_mild = PipelineFilter.make_range_filter 10, 20
first_two = PipelineFilter.make_limiter is_mild, 2

first_two 12  -- true
first_two 30  -- false (not mild)
first_two 14  -- true
first_two 16  -- false (limit reached)
```

## 3. Chain transforms into a pipeline

Implement `make_pipeline(steps)`, where `steps` is a list of functions that each take one value and return a new one.
It returns a function that passes a value through every step in order and returns the final result.
With no steps, the value is returned unchanged.

```moonscript
double = (n) -> n * 2
add_thirty_two = (n) -> n + 32

to_rough_fahrenheit = PipelineFilter.make_pipeline {double, add_thirty_two}
to_rough_fahrenheit 10  -- 52
```

## 4. Process the readings

Implement `process(readings, predicate, transform)`.
It returns a new list containing the transformed value of each reading that `predicate` accepts, in the original order.

```moonscript
is_mild = PipelineFilter.make_range_filter 10, 20
double = (n) -> n * 2

PipelineFilter.process {5, 12, 25, 18}, is_mild, double  -- {24, 36}
```

## 5. Rank the stations

Implement `make_comparator(key_fn)`, where `key_fn` takes an item and returns the value to sort it by.
It returns a comparator, suitable for `table.sort`, that orders items from the smallest key to the largest.

Then implement `ranked(items, comparator)`.
It returns a new list with the items sorted by `comparator`, and leaves `items` unchanged.

In this example, each station is a table with named fields, and `station.temperature` reads the field called `temperature`.

```moonscript
stations = {
  { name: 'Harbor', temperature: 18 }
  { name: 'Ridge', temperature: 12 }
}

by_temperature = PipelineFilter.make_comparator (station) -> station.temperature
coolest_first = PipelineFilter.ranked stations, by_temperature
coolest_first[1].name  -- "Ridge"
stations[1].name       -- "Harbor"
```

## 6. Act on passing readings

Implement `each_passing(readings, predicate, callback)`.
It calls `callback` once with each reading that `predicate` accepts, in order.

Then implement `total_passing(readings, predicate)`, which returns the sum of the accepted readings.
If no readings are accepted, the sum is `0`.
Use `each_passing` with an inline callback to do the adding.

```moonscript
is_mild = PipelineFilter.make_range_filter 10, 20

PipelineFilter.each_passing {5, 12, 18}, is_mild, (reading) ->
  print reading
-- prints 12, then 18

PipelineFilter.total_passing {5, 12, 18}, is_mild  -- 30
```
