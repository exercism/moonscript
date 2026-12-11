# Hints

## General

- `coroutine.yield` pauses a coroutine and sends a value out.
- A coroutine's local variables keep their values while it is paused.
- Review the [coroutine functions in the Lua reference manual][coroutine-library].

## 1. Print an endless roll of tickets

- The function you give to `coroutine.wrap` can loop for ever, as long as it yields each time round.

## 2. Print a book of tickets

- A wrapped coroutine can be used directly after `in`.
- Yield each number from inside an ordinary counting loop.
- The `for` loop stops when the coroutine's function finishes without returning a value.

## 3. Build the dispenser

- The command from the first `resume` arrives as the parameter of the coroutine's function.
- Later commands arrive as the return value of `coroutine.yield`.
- Keep looping until the command is `"shutdown"`.
- Two counters are enough: how many tickets have been taken, and how many have been served.
- A `switch` can choose the reply for each command.

## 4. Press the buttons

- [`coroutine.resume`][resume] returns two things here: whether it worked, and the reply.
- The first of those tells you whether the dispenser could be resumed.

## 5. Pull the plug

- One coroutine function tells you the state of a coroutine as a string.
- Another one ends a paused coroutine for good.

## 6. Announce the next customer

- There is a function that tells you whether yielding is possible right now.
- Check it before you try to yield.

[coroutine-library]: https://www.lua.org/manual/5.5/manual.html#6.3
[resume]: https://www.lua.org/manual/5.5/manual.html#pdf-coroutine.resume
