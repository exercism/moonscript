# Introduction

## Closures

In MoonScript, functions are ordinary values.
A function can be stored in a variable, passed as an argument, or returned from another function.
A function that remembers the local variables from the place where it was created is called a **closure**.

### Functions are values

Assign a function to a name or pass it to another function:

```moonscript
double = (n) -> n * 2

apply_twice = (fn, value) ->
  once = fn value
  fn once

apply_twice double, 5  -- 20
```

Writing `double` without `!` or arguments does not call it.
In `apply_twice double, 5`, the function itself is passed, and `apply_twice` calls it later by the name `fn`.

### Closures remember their surroundings

A function can read and update local variables defined outside it, either in a surrounding function or at the top level of the file.
These outer variables are called **upvalues**.
Assigning to an upvalue changes the existing variable; it does not create a new local.
An upvalue keeps existing even after the outer function has returned, so the inner function can still use it:

```moonscript
make_counter = ->
  count = 0
  ->  -- a new function with no name; make_counter returns it
    count += 1
    count

next_count = make_counter!
next_count!  -- 1
next_count!  -- 2

other_count = make_counter!
other_count!  -- 1
```

Each call to `make_counter` creates a fresh `count`, so every counter has its own independent state.
The last expression of `make_counter` is the inner function, so that is what it returns.

### Function factories

A function that builds and returns another function is a **factory**.
The factory's arguments control how the returned function behaves:

```moonscript
make_multiplier = (factor) ->
  (n) -> n * factor

triple = make_multiplier 3
triple 7  -- 21
```

The same factory fits on one line.
Read `(factor) -> (n) -> n * factor` as "a function of `factor` that returns a function of `n`":

```moonscript
make_multiplier = (factor) -> (n) -> n * factor
```

### Sharing state

A factory can return several functions that share the same upvalue:

```moonscript
make_cell = ->
  value = 0
  get = -> value
  set = (v) -> value = v
  get, set

get, set = make_cell!
set 42
get!  -- 42
```

`value = v` updates the outer `value` instead of creating a new local, so `get` sees the change.

### Pipelines

A function can call a list of other functions in order, passing each result to the next one.
This is called a **pipeline**:

```moonscript
run_pipeline = (steps, value) ->
  for step in *steps
    value = step value
  value

add_one = (n) -> n + 1
square = (n) -> n * n

run_pipeline {add_one, square}, 2  -- 9
```

A factory can also take functions as arguments and combine them into a new function:

```moonscript
compose = (first, second) -> (x) -> second first x

add_one = (n) -> n + 1
square = (n) -> n * n

add_then_square = compose add_one, square
add_then_square 2  -- 9
```

`second first x` calls `first` with `x`, then passes the result to `second`.

### Predicates and transforms

A **predicate** is a function that returns a truthy or falsy value.
A **transform** is a function that takes a value and returns a new one.
Combine them with list comprehensions to filter and map a sequence:

```moonscript
make_at_least = (minimum) -> (n) -> n >= minimum
double = (n) -> n * 2

at_least_10 = make_at_least 10
big_doubled = [double n for n in *{4, 12, 9, 15} when at_least_10 n]  -- {24, 30}
```

### Passing inline callbacks

A **callback** is a function you pass to another function for it to call.
When the last argument of a call is a function, you can write the function directly in the call, with no parentheses around it:

```moonscript
run_twice = (callback) ->
  callback!
  callback!

hits = 0
run_twice ->
  hits += 1
-- hits is 2
```

The indented block under `run_twice ->` is the body of the callback.
The `hits += 1` inside it updates the outer `hits`, which makes the callback a closure.

If a function is not the last argument, wrap it in parentheses so that MoonScript knows where it ends:

```moonscript
compose = (first, second) -> (x) -> second first x

add_then_double = compose ((n) -> n + 1), ((n) -> n * 2)
add_then_double 4  -- 10
```

### Comparator functions and `table.sort`

`table.sort(list, comp)` accepts a comparator function.
The comparator receives two elements and returns `true` when the first must come before the second.
Use `<` or `>`, **never** `<=` or `>=`, because returning `true` for equal elements can cause an error.
The sort modifies `list` in place.
The comparator can be written inline after the other argument.
This example sorts words by length, using `#` to count the characters in a string:

```moonscript
words = {'pear', 'fig', 'banana'}
table.sort words, (a, b) -> #a < #b
-- words is now {'fig', 'pear', 'banana'}
```

A factory can build a comparator too.
Here, `key_fn` is a function that returns the value to sort by, and the comparator puts the largest first.
The parentheses in `key_fn(a)` are needed, because `key_fn a > key_fn b` would pass the whole comparison to `key_fn`:

```moonscript
by_key_descending = (key_fn) -> (a, b) -> key_fn(a) > key_fn(b)

words = {'fig', 'banana', 'pear'}
longest_first = by_key_descending (w) -> #w
table.sort words, longest_first
-- words is now {'banana', 'pear', 'fig'}
```
