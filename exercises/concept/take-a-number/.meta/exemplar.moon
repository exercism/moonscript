ticket_numbers = (start) ->
  coroutine.wrap ->
    number = start
    while true
      coroutine.yield number
      number += 1

ticket_book = (first, last) ->
  coroutine.wrap ->
    for number = first, last
      coroutine.yield number

new_dispenser = ->
  coroutine.create (command) ->
    taken = 0
    served = 0
    while command != "shutdown"
      reply = switch command
        when "take"
          taken += 1
          taken
        when "serve"
          if served < taken
            served += 1
            served
        when "waiting"
          taken - served
      command = coroutine.yield reply
    taken

ask = (dispenser, command) ->
  ok, reply = coroutine.resume dispenser, command
  if ok
    reply
  else
    "out of order"

is_working = (dispenser) -> coroutine.status(dispenser) != "dead"

unplug = (dispenser) -> coroutine.close dispenser

announce = (ticket) ->
  return false unless coroutine.isyieldable!
  coroutine.yield "Now serving #{ticket}"
  true

{
  :ticket_numbers
  :ticket_book
  :new_dispenser
  :ask
  :is_working
  :unplug
  :announce
}
