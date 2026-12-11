moon = require 'moon'

kind_of = (value) ->
  if moon.is_instance value
    moon.type(value).__name
  else
    moon.type value

is_kind_of = (value, cls) ->
  moon.is_instance(value) and moon.is_instance_of value, cls

new_groups = ->
  moon.defaultbl (groups, kind) -> {}

add_to_group = (groups, item) ->
  table.insert groups[kind_of item], item
  groups

merge_settings = (layers) ->
  return {} if #layers == 0

  combine = (merged, layer) ->
    result = moon.copy merged
    moon.mixin_table result, layer
    result

  moon.copy moon.fold layers, combine

class Swimmer
  new: (@depth = 1) =>

  swim: =>
    "#{@name} swims at depth #{@depth}"

class Flyer
  new: (@altitude = 10) =>

  fly: =>
    "#{@name} flies at altitude #{@altitude}"

class Duck
  new: (@name, depth) =>
    moon.mixin @, Swimmer, depth
    moon.mixin @, Flyer

attach_log = (target, logger) ->
  moon.mixin_object target, logger, {'log'}
  target

callbacks_of = (object) ->
  moon.bind_methods object

{:kind_of, :is_kind_of, :new_groups, :add_to_group, :merge_settings,
 :Swimmer, :Flyer, :Duck, :attach_log, :callbacks_of}
