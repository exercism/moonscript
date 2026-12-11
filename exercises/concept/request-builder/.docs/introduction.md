# Introduction

## With Statement

When you create an object and then set up several things on it, you end up repeating its name on every line.
A `with` block removes the repetition.
Inside the block, a leading `.` or `\` refers to the object you gave to `with`.

### Setting up an object

`with expression` runs the expression once, and keeps the result as the **target** of the block.
Inside the block:

| You write | It means |
| --- | --- |
| `.name` | `target.name` |
| `.name = value` | `target.name = value` |
| `\method arg` | `target\method arg` |
| `[key] = value` | `target[key] = value` |

```moonscript
class Counter
  new: =>
    @count = 0

  add: (amount) =>
    @count += amount

counter = Counter!

with counter
  \add 5
  \add 2
  .label = "visits"
  print .count, .label  -- prints 7 and visits
```

Without `with`, the same block would be `counter\add 5`, `counter\add 2`, `counter.label = "visits"`, and so on.

A dot call such as `.method!` calls the function without passing the object, like `target.method!`.
Use the backslash for methods that use `@`.

### Getting the object back

A `with` block can be used as a value, and its value is always the target.
Even if the last line is a method call that returns something else, the value of the block is the target.
This is a neat way to create and configure an object in one step:

```moonscript
class Counter
  new: =>
    @count = 0

  add: (amount) =>
    @count += amount

counter = with Counter!
  \add 10

counter.count  -- 10
```

As the last expression of a function, it is the function's result:

```moonscript
class Counter
  new: =>
    @count = 0

  add: (amount) =>
    @count += amount

make_counter = (start) ->
  with Counter!
    \add start

make_counter(3).count  -- 3
```

It works for plain tables too, and the `{}` is the target:

```moonscript
options = with {}
  .color = "red"
  .size = 3

options.color  -- "red"
```

So a method that only changes the object does not need to return `@` for the caller to use the object afterwards.

### Naming the target

`with name = expression` also stores the target in the variable `name`.
The variable exists only inside the block:

```moonscript
settings = with config = {mode: "fast"}
  .retries = 3
  .description = "mode #{config.mode}"

settings.description  -- "mode fast"
```

This is useful when you need the whole object, for example to pass it to a function or to reach it from a nested block.

### Nested blocks

Inside a `with` block, you can start another `with`, for example to set up a table that is a field of the target.
In the inner block, `.` and `\` mean the inner object:

```moonscript
request = {headers: {}}

with request
  .method = "GET"
  with .headers
    .accept = "text/html"
    ["x-id"] = "42"

request.headers.accept  -- "text/html"
```

The square brackets set a key that is not a valid name, such as `"x-id"`, which has a hyphen.
They also set a key that is stored in a variable, as in `[name] = value`.
