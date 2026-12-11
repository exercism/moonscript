class Handler
  @registry: {}

  @__inherited: (child) =>
    table.insert @registry, child.__name

  priority: 1

  new: (@name) =>

  boost: =>
    @priority += 10

  can_handle: (request) =>
    false

  handle: (request) =>
    "#{@name} ignored #{request}"

  describe: =>
    "Handler #{@name}"

class EchoHandler extends Handler
  priority: 0

  can_handle: (request) =>
    true

  handle: (request) =>
    "#{@name} echoes #{request}"

class PrefixHandler extends Handler
  priority: 5

  new: (name, @prefix) =>
    super name

  can_handle: (request) =>
    request\sub(1, #@prefix) == @prefix

  handle: (request) =>
    if @can_handle request
      "#{@name} accepts #{request}"
    else
      super request

  describe: =>
    super! .. " (prefix: #{@prefix})"

class LoudHandler extends EchoHandler
  handle: (request) =>
    super request\upper!

  quietly: (request) =>
    super\handle request

{
  :Handler
  :EchoHandler
  :PrefixHandler
  :LoudHandler
}
