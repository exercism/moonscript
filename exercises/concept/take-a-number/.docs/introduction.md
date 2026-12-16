# Introduction

## Coroutines

A normal function runs from start to finish every time you call it.
A **coroutine** is a function that can pause in the middle and hand back a value.
Later, it carries on from where it stopped, and its local variables keep their values.

### Creating, resuming, and yielding

Three functions do most of the work:

- `coroutine.create fn` makes a new coroutine from a function.
  Nothing runs yet.
- `coroutine.resume co` starts the coroutine, or continues it.
- `coroutine.yield value`, called inside the coroutine, pauses it and sends `value` back to whoever resumed it.

`resume` returns `true` followed by the yielded value:

```moonscript
greeter = coroutine.create ->
  coroutine.yield "hello"
  coroutine.yield "goodbye"
  "done"

ok1, first = coroutine.resume greeter   -- true, "hello"
ok2, second = coroutine.resume greeter  -- true, "goodbye"
ok3, third = coroutine.resume greeter   -- true, "done"
ok4, message = coroutine.resume greeter
-- false, "cannot resume dead coroutine"
```

When the function returns, `resume` delivers the return value.
The coroutine is now finished, which Lua calls **dead**.
Resuming a dead coroutine returns `false` and a message explaining why.

### Sending values in

Values passed to `resume` go into the coroutine:

- The first `resume` passes them as the function's arguments.
- On each later `resume`, the paused `yield` returns them.

```moonscript
adder = coroutine.create (number) ->
  total = 0
  while true
    total += number
    number = coroutine.yield total

_, a = coroutine.resume adder, 5   -- 5
_, b = coroutine.resume adder, 10  -- 15
_, c = coroutine.resume adder, 1   -- 16
```

Follow what happens to `number = coroutine.yield total`:

1. `resume adder, 5` starts the function with `number` set to 5.
   It adds 5 to `total`, then pauses at `yield`, sending out 5.
2. `resume adder, 10` wakes it.
   The paused `yield` returns 10, which is stored in `number`.
   The loop adds it and yields 15.

The loop never ends, but that is fine: the coroutine only runs when it is resumed, and pauses again at the next `yield`.

### Checking on a coroutine

`coroutine.status` reports what a coroutine is doing:

| Status | Meaning |
| --- | --- |
| `"suspended"` | not started yet, or paused at a `yield` |
| `"running"` | currently running |
| `"normal"` | waiting for another coroutine that it resumed |
| `"dead"` | finished |

```moonscript
co = coroutine.create ->
  print "before yield"
  coroutine.yield!
  print "after yield"

coroutine.status co  -- "suspended"
coroutine.resume co  -- prints "before yield"
coroutine.status co  -- "suspended"
coroutine.resume co  -- prints "after yield"
coroutine.status co  -- "dead"
```

If you are done with a paused coroutine, `coroutine.close co` makes it dead without running any more of it.

### Generators with `wrap`

`coroutine.wrap fn` also creates a coroutine, but returns it as an ordinary function.
Calling that function resumes the coroutine and returns the yielded value directly, without the `true`:

```moonscript
squares = coroutine.wrap ->
  n = 1
  while true
    coroutine.yield n * n
    n += 1

squares!  -- 1
squares!  -- 4
squares!  -- 9
```

Each value is computed only when you ask for it, so the sequence can be endless.

As you saw with iterators, `for ... in` can call a function repeatedly until it returns `nil`.
A wrapped coroutine is such a function.

When the coroutine's function finishes, whatever it returns is handed to the loop as one more value.
If that value is not `nil`, the loop then calls the finished coroutine again, which is an error.
A function ending in a `for` loop returns nothing, so `countdown` below stops cleanly:

```moonscript
countdown = (start) ->
  coroutine.wrap ->
    for i = start, 1, -1
      coroutine.yield i

seen = {}
for n in countdown 3
  table.insert seen, n
-- seen is {3, 2, 1}
```

If your function might end with some other value, add `nil` as its last line.

Calling a wrapped coroutine after it has finished stops your program with an error.

### Am I inside a coroutine?

`coroutine.yield` only works inside a coroutine.
`coroutine.isyieldable!` returns `true` if it is safe to yield right now:

```moonscript
check = -> coroutine.isyieldable!

check!  -- false

inside = coroutine.wrap ->
  coroutine.yield check!  -- check runs inside the coroutine

inside!  -- true
```
