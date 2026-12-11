# Instructions

You are working on the creature system of a small game.
Creatures are made from classes, and they get extra abilities from small classes called **traits**.
You use the `moon` module to look at them, to group them, and to share abilities.

Your module returns a table with the functions `kind_of`, `is_kind_of`, `new_groups`, `add_to_group`, `merge_settings`, `attach_log`, and `callbacks_of`.
It also has the classes `Swimmer`, `Flyer`, and `Duck`.
The examples below call the functions as `Traits.kind_of` and so on.
The traits `Swimmer` and `Flyer` are already written for you in the stub.

## 1. Name the kind

Implement `kind_of(value)`, which says what kind of value it is:

- for an instance of a class, the name of its class, as a string.
- for a class, the string `"class"`.
- for anything else, the name that Lua's `type` gives, such as `"number"`, `"string"`, or `"table"`.

```moonscript
class Cat
class Kitten extends Cat

Traits.kind_of Kitten!  -- "Kitten"
Traits.kind_of Cat      -- "class"
Traits.kind_of 42       -- "number"
Traits.kind_of {}       -- "table"
```

## 2. Check the kind

Implement `is_kind_of(value, cls)`, which is `true` when `value` is an instance of `cls` or of a subclass of `cls`, and a false value (`false` or `nil`) in every other case.
A value that is not an instance of any class, such as a number, a plain table, or a class, gives a false value.

```moonscript
Traits.is_kind_of Kitten!, Cat  -- true
Traits.is_kind_of Cat!, Kitten  -- false
Traits.is_kind_of 42, Cat       -- false value
Traits.is_kind_of Cat, Cat      -- false value
```

## 3. Group the creatures

Implement `new_groups`, which returns a new table of groups.
Each group is a list, and a group that does not exist yet starts as an empty list.

Implement `add_to_group(groups, item)`, which adds `item` to the end of the group named by `kind_of item`, and returns `groups`.

```moonscript
class Cat

groups = Traits.new_groups!
Traits.add_to_group groups, Cat!
Traits.add_to_group groups, Cat!
Traits.add_to_group groups, 7

#groups.Cat    -- 2
#groups.number -- 1
#groups.Dog    -- 0
```

## 4. Merge the settings

The game reads its settings from several layers, such as the defaults, the player's file, and the command line.
Each layer is a table.

Implement `merge_settings(layers)`, which takes a list of layers and returns one new table with all of their keys.
When a key is in more than one layer, the value from the later layer wins.
None of the layers may change, and the result is always a new table, also when there is only one layer.
An empty list gives an empty table.

```moonscript
Traits.merge_settings {{volume: 5, theme: "light"}, {theme: "dark"}}
-- {volume: 5, theme: "dark"}
```

## 5. Compose a duck

A duck can both swim and fly, but a class can only extend one parent.
Instead, the `Duck` class takes the abilities from the traits `Swimmer` and `Flyer`.

Complete the constructor of `Duck`, which takes a `name` and an optional `depth`.
A duck can `swim`, with the given depth, and `fly`, with the default altitude of the trait.
A duck is not a `Swimmer` and not a `Flyer`.

```moonscript
duck = Traits.Duck "Donald", 3
duck\swim!  -- "Donald swims at depth 3"
duck\fly!   -- "Donald flies at altitude 10"
```

## 6. Share a logger

Several objects need to write to the same logger.
A logger is any table with a `log` method, and it keeps its own list of messages.

Implement `attach_log(target, logger)`, which gives `target` a `log` method that calls the `log` method of `logger`, and returns `target`.
The messages go to the logger, so many targets can share one logger.
The target does not get anything else from the logger.

```moonscript
logger = {
  entries: {}
  log: (message) =>
    @entries[#@entries + 1] = message
}

player = Traits.attach_log {}, logger
player\log "joined"
logger.entries  -- {"joined"}
```

## 7. Hand out callbacks

A button in the user interface calls a plain function when it is clicked, and it has no object to call it on.

Implement `callbacks_of(object)`, which returns a table with the methods of `object`, and each one can be called with a dot instead of a backslash.

```moonscript
class Counter
  new: =>
    @count = 0

  increment: =>
    @count += 1

counter = Counter!
click = Traits.callbacks_of(counter).increment
click!
click!
counter.count  -- 2
```
