TakeANumber = require 'take_a_number'

collect = (first, last) ->
  numbers = {}
  for number in TakeANumber.ticket_book first, last
    table.insert numbers, number
  numbers

send = (dispenser, command) ->
  ok, reply = coroutine.resume dispenser, command
  assert.is_true ok
  reply

describe 'take-a-number', ->
  describe '1. Print an endless roll of tickets', ->
    it 'begins with the starting number', ->
      next_ticket = TakeANumber.ticket_numbers 100
      assert.are.equal 100, next_ticket!

    it 'counts up by one on each call', ->
      next_ticket = TakeANumber.ticket_numbers 1
      assert.are.equal 1, next_ticket!
      assert.are.equal 2, next_ticket!
      assert.are.equal 3, next_ticket!

    it 'keeps going', ->
      next_ticket = TakeANumber.ticket_numbers 1
      for _ = 1, 999
        next_ticket!
      assert.are.equal 1000, next_ticket!

    it 'keeps each roll separate', ->
      red = TakeANumber.ticket_numbers 10
      blue = TakeANumber.ticket_numbers 50
      assert.are.equal 10, red!
      assert.are.equal 50, blue!
      assert.are.equal 11, red!

  describe '2. Print a book of tickets', ->
    it 'visits every number in the book', ->
      assert.are.same {5, 6, 7}, collect 5, 7

    it 'handles a book with one ticket', ->
      assert.are.same {3}, collect 3, 3

    it 'handles an empty book', ->
      assert.are.same {}, collect 4, 3

  describe '3. Build the dispenser', ->
    it 'returns a coroutine that has not started', ->
      dispenser = TakeANumber.new_dispenser!
      assert.are.equal 'thread', type dispenser
      assert.are.equal 'suspended', coroutine.status dispenser

    it 'hands out tickets in order', ->
      dispenser = TakeANumber.new_dispenser!
      assert.are.equal 1, send dispenser, 'take'
      assert.are.equal 2, send dispenser, 'take'
      assert.are.equal 3, send dispenser, 'take'

    it 'serves the lowest waiting number first', ->
      dispenser = TakeANumber.new_dispenser!
      send dispenser, 'take'
      send dispenser, 'take'
      assert.are.equal 1, send dispenser, 'serve'
      assert.are.equal 2, send dispenser, 'serve'

    it 'replies nil when there is nobody to serve', ->
      dispenser = TakeANumber.new_dispenser!
      assert.is_nil send dispenser, 'serve'
      send dispenser, 'take'
      send dispenser, 'serve'
      assert.is_nil send dispenser, 'serve'

    it 'serves new customers after an empty queue', ->
      dispenser = TakeANumber.new_dispenser!
      send dispenser, 'serve'
      send dispenser, 'take'
      assert.are.equal 1, send dispenser, 'serve'

    it 'counts the waiting customers', ->
      dispenser = TakeANumber.new_dispenser!
      assert.are.equal 0, send dispenser, 'waiting'
      send dispenser, 'take'
      send dispenser, 'take'
      assert.are.equal 2, send dispenser, 'waiting'
      send dispenser, 'serve'
      assert.are.equal 1, send dispenser, 'waiting'

    it 'finishes on shutdown with the number of tickets taken', ->
      dispenser = TakeANumber.new_dispenser!
      send dispenser, 'take'
      send dispenser, 'take'
      send dispenser, 'serve'
      assert.are.equal 2, send dispenser, 'shutdown'
      assert.are.equal 'dead', coroutine.status dispenser

    it 'can be shut down straight away', ->
      dispenser = TakeANumber.new_dispenser!
      assert.are.equal 0, send dispenser, 'shutdown'
      assert.are.equal 'dead', coroutine.status dispenser

    it 'keeps each dispenser separate', ->
      first = TakeANumber.new_dispenser!
      second = TakeANumber.new_dispenser!
      send first, 'take'
      send first, 'take'
      assert.are.equal 1, send second, 'take'

  describe '4. Press the buttons', ->
    it 'returns just the reply', ->
      dispenser = TakeANumber.new_dispenser!
      assert.are.equal 1, TakeANumber.ask dispenser, 'take'
      assert.are.equal 1, TakeANumber.ask dispenser, 'waiting'

    it 'returns nil when the reply is nil', ->
      dispenser = TakeANumber.new_dispenser!
      assert.is_nil TakeANumber.ask dispenser, 'serve'

    it 'says out of order after a shutdown', ->
      dispenser = TakeANumber.new_dispenser!
      TakeANumber.ask dispenser, 'shutdown'
      assert.are.equal 'out of order', TakeANumber.ask dispenser, 'take'

    it 'says out of order after being unplugged', ->
      dispenser = TakeANumber.new_dispenser!
      coroutine.close dispenser
      assert.are.equal 'out of order', TakeANumber.ask dispenser, 'take'

  describe '5. Pull the plug', ->
    it 'says a new dispenser is working', ->
      assert.is_true TakeANumber.is_working TakeANumber.new_dispenser!

    it 'says a dispenser in use is working', ->
      dispenser = TakeANumber.new_dispenser!
      coroutine.resume dispenser, 'take'
      assert.is_true TakeANumber.is_working dispenser

    it 'says a shut down dispenser is not working', ->
      dispenser = TakeANumber.new_dispenser!
      coroutine.resume dispenser, 'shutdown'
      assert.is_false TakeANumber.is_working dispenser

    it 'unplugs a dispenser in use', ->
      dispenser = TakeANumber.new_dispenser!
      coroutine.resume dispenser, 'take'
      TakeANumber.unplug dispenser
      assert.are.equal 'dead', coroutine.status dispenser
      assert.is_false TakeANumber.is_working dispenser

    it 'unplugs a new dispenser', ->
      dispenser = TakeANumber.new_dispenser!
      TakeANumber.unplug dispenser
      assert.is_false TakeANumber.is_working dispenser

  describe '6. Announce the next customer', ->
    it 'returns false outside a coroutine', ->
      assert.is_false TakeANumber.announce 7

    it 'yields the message inside a coroutine', ->
      speaker = coroutine.create -> TakeANumber.announce 7
      ok, message = coroutine.resume speaker
      assert.is_true ok
      assert.are.equal 'Now serving 7', message
      assert.are.equal 'suspended', coroutine.status speaker

    it 'returns true after being resumed', ->
      speaker = coroutine.create -> TakeANumber.announce 12
      _, message = coroutine.resume speaker
      assert.are.equal 'Now serving 12', message
      ok, result = coroutine.resume speaker
      assert.is_true ok
      assert.is_true result
