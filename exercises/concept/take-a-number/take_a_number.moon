-- Task 1: Print an endless roll of tickets
ticket_numbers = (start) ->
  -- Return a function that gives the next ticket number on each call.

-- Task 2: Print a book of tickets
ticket_book = (first, last) ->
  -- Return something a `for` loop can use to visit each number in turn.

-- Task 3: Build the dispenser
new_dispenser = ->
  -- Return a new coroutine that replies to one command each time it is resumed.

-- Task 4: Press the buttons
ask = (dispenser, command) ->
  -- Send the command and return the reply, or "out of order".

-- Task 5: Pull the plug
is_working = (dispenser) ->
  -- Return true unless the dispenser has finished.

unplug = (dispenser) ->
  -- Finish the dispenser without sending it a command.

-- Task 6: Announce the next customer
announce = (ticket) ->
  -- Yield the announcement if possible, and say whether you did.

{
  :ticket_numbers
  :ticket_book
  :new_dispenser
  :ask
  :is_working
  :unplug
  :announce
}
