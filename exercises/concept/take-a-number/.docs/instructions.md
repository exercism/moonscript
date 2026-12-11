# Instructions

The post office is installing a new Take-a-Number machine.
Customers take a numbered ticket as they arrive, and the clerk serves them in order.
You will build the software for the machine with coroutines.

The examples below call your functions through the table your module returns, written as `TakeANumber.ticket_numbers` and so on.

## 1. Print an endless roll of tickets

Implement `ticket_numbers(start)`.
It returns a function that gives `start` the first time it is called, then `start + 1`, then `start + 2`, and so on for ever.

Use `coroutine.wrap`.

```moonscript
next_ticket = TakeANumber.ticket_numbers 100
next_ticket!  -- 100
next_ticket!  -- 101
next_ticket!  -- 102
```

## 2. Print a book of tickets

Implement `ticket_book(first, last)`.
It returns an iterator for use in a `for` loop.
The loop receives every number from `first` through `last`, and then stops.
If `first` is greater than `last`, the book is empty.

Use `coroutine.wrap`.

```moonscript
for ticket in TakeANumber.ticket_book 5, 7
  print ticket
-- prints 5, then 6, then 7
```

## 3. Build the dispenser

Implement `new_dispenser()`, which returns a new coroutine (made with `coroutine.create`).

Each time the coroutine is resumed with a command, it carries out the command, yields the reply, and waits for the next one.
Tickets are numbered from `1`.

| Command | What happens | Reply |
| --- | --- | --- |
| `"take"` | a customer takes a new ticket | the ticket's number |
| `"serve"` | the clerk serves the waiting customer with the lowest number | that number, or `nil` if nobody is waiting |
| `"waiting"` | nothing changes | how many customers are waiting |

The command `"shutdown"` is different: the coroutine finishes, returning the total number of tickets that were taken.

```moonscript
dispenser = TakeANumber.new_dispenser!

coroutine.resume dispenser, "take"      -- true, 1
coroutine.resume dispenser, "take"      -- true, 2
coroutine.resume dispenser, "serve"     -- true, 1
coroutine.resume dispenser, "waiting"   -- true, 1
coroutine.resume dispenser, "shutdown"  -- true, 2
coroutine.status dispenser              -- "dead"
```

## 4. Press the buttons

Staff should not have to deal with `coroutine.resume` themselves.

Implement `ask(dispenser, command)`, which sends the command to the dispenser and returns just the reply.
If the dispenser can no longer be resumed, return `"out of order"`.

```moonscript
dispenser = TakeANumber.new_dispenser!

TakeANumber.ask dispenser, "take"      -- 1
TakeANumber.ask dispenser, "shutdown"  -- 1
TakeANumber.ask dispenser, "take"      -- "out of order"
```

## 5. Pull the plug

Implement `is_working(dispenser)`, which returns `true` if the dispenser has not finished, and `false` if it has.

Then implement `unplug(dispenser)`, which finishes the dispenser immediately, without sending it a command.

```moonscript
dispenser = TakeANumber.new_dispenser!
TakeANumber.is_working dispenser  -- true

TakeANumber.unplug dispenser
TakeANumber.is_working dispenser  -- false
```

## 6. Announce the next customer

The announcement function is sometimes run inside a coroutine that drives the loudspeaker, and sometimes called directly.

Implement `announce(ticket)`.

- Inside a coroutine, it yields the message `Now serving <ticket>`, and returns `true` after it is resumed.
- Outside a coroutine, it does not yield, and returns `false`.

```moonscript
TakeANumber.announce 7  -- false

speaker = coroutine.create -> TakeANumber.announce 7
coroutine.resume speaker  -- true, "Now serving 7"
coroutine.resume speaker  -- true, true
```
