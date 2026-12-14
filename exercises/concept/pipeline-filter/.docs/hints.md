# Hints

## General

- A function's last expression is its return value, so a function can return another function by ending with a function literal.
- The returned function can use the parameters and local variables of the function that created it.
- Review the [MoonScript function literals reference][functions-ref].

## 1. Build a range filter

- The function you return takes one argument, the reading.
- It needs two comparisons joined with a logical operator.

## 2. Limit how many readings pass

- You need to remember how many readings have been accepted so far.
- Where you create that variable matters: it must survive between calls, but each limiter needs its own.
- Only update the count when a reading is actually accepted.

## 3. Chain transforms into a pipeline

- Loop over the steps inside the function you return.
- Each step's result becomes the input of the next step.

## 4. Process the readings

- A list comprehension can filter and transform at the same time.

## 5. Rank the stations

- A comparator takes two items and answers whether the first one belongs *strictly* before the second: use `<`, not `<=`, because `table.sort` errors if the comparator returns `true` for equal keys.
- Call `key_fn` on each item, using parentheses so that the comparison applies to the two results.
- The [`table.sort` function][table-sort] sorts the list in place and returns `nil` (not the sorted list), so make a copy first and return that copy explicitly.

## 6. Act on passing readings

- `each_passing` does not need to return anything.
- In `total_passing`, create the running total before calling `each_passing`.
- The inline callback can update that total because it is a closure.

[functions-ref]: https://moonscript.org/reference/#the-language/function-literals
[table-sort]: https://www.lua.org/manual/5.5/manual.html#pdf-table.sort
