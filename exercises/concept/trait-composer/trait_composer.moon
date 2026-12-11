moon = require 'moon'

-- Task 1: Name the kind
kind_of = (value) ->
  -- Return the name of the class of an instance, "class" for a class,
  -- and the Lua type name for anything else.

-- Task 2: Check the kind
is_kind_of = (value, cls) ->
  -- Return true if the value is an instance of cls or of one of its subclasses.
  -- Return false for a value that is not an instance.

-- Task 3: Group the creatures
new_groups = ->
  -- Return a table where a missing group starts as an empty list.

add_to_group = (groups, item) ->
  -- Add the item to the group named by its kind, and return the groups.

-- Task 4: Merge the settings
merge_settings = (layers) ->
  -- Combine the list of tables into one new table.
  -- Later tables win, and none of the tables in the list may change.

-- Tasks 5 and 6 use these traits, which are provided and do not need to change.
class Swimmer
  new: (@depth = 1) =>

  swim: =>
    "#{@name} swims at depth #{@depth}"

class Flyer
  new: (@altitude = 10) =>

  fly: =>
    "#{@name} flies at altitude #{@altitude}"

-- Task 5: Compose a duck
class Duck
  new: (@name, depth) =>
    -- Give the duck the abilities of Swimmer and Flyer.

-- Task 6: Share a logger
attach_log = (target, logger) ->
  -- Give the target a log method that uses the logger, and return the target.

-- Task 7: Hand out callbacks
callbacks_of = (object) ->
  -- Return a table of the methods of the object, which can be called without \

{:kind_of, :is_kind_of, :new_groups, :add_to_group, :merge_settings,
 :Swimmer, :Flyer, :Duck, :attach_log, :callbacks_of}
