# Introduction

## Moon Utilities

MoonScript comes with a small library of helpers, the `moon` module, that is not part of Lua.
It helps you look inside classes, build tables with default values, and share methods between classes and objects.
Load it with `require`:

```moonscript
moon = require "moon"
```

You can also import single functions, as in `import p, fold from require "moon"`.
The examples below use the `moon.` form, to show where each function comes from.

### What kind of value is this?

Lua's `type` says `"table"` for every class and every instance.
`moon.type(value)` is more precise:

| `moon.type(value)` for | gives |
| --- | --- |
| a class | the string `"class"` |
| an instance of a class | the class itself, not a string |
| anything else | the same as Lua's `type` |

```moonscript
moon = require "moon"

class Animal
  new: (@name) =>

class Dog extends Animal

pet = Dog "Rex"

moon.type(pet) == Dog   -- true
moon.type(pet).__name   -- "Dog"
moon.type(Dog)          -- "class"
moon.type(42)           -- "number"
moon.type {}            -- "table"
```

`moon.is_instance_of(value, class)` asks whether `value` was made by `class`, or by a subclass of it:

```moonscript
moon = require "moon"

class Animal
  new: (@name) =>

class Dog extends Animal

pet = Dog "Rex"

moon.is_instance_of pet, Dog     -- true
moon.is_instance_of pet, Animal  -- true
moon.is_instance_of Animal("Tom"), Dog  -- false
```

It stops the program with an error if the first argument is not an instance, for example a number or a plain table.
`moon.is_instance(value)` tells you whether it is, so you can check before you ask:

```moonscript
moon = require "moon"

class Animal

moon.is_instance Animal!  -- true
moon.is_instance 42       -- false
moon.is_instance Animal   -- false, a class is not an instance
```

### Looking at a table

`moon.p(value)` prints a table, including the tables inside it, which `print` cannot do.
Instances show the name of their class:

```moonscript
moon = require "moon"

moon.p {10, 20, nested: {1}}
-- {
--     [1] = 10
--     [2] = 20
--     [nested] = {
--         [1] = 1
--     }
-- }
```

### Combining a list: `fold`

`moon.fold(list, fn)` combines the items of a list into one value.
It calls `fn` with the first two items, then with that result and the third item, and so on:

```moonscript
moon = require "moon"

moon.fold {1, 2, 3, 4}, (total, n) -> total + n  -- 10
moon.fold {"a", "b", "c"}, (text, s) -> text .. s  -- "abc"
moon.fold {7}, (a, b) -> a + b                  -- 7, because there is nothing to combine
moon.fold {}, (a, b) -> a + b                   -- nil
```

### Copying a table

`moon.copy(table)` makes a new table with the same keys and values.
It is shallow: tables inside are shared, not copied.

```moonscript
moon = require "moon"

original = {1, 2, inner: {x: 1}}
duplicate = moon.copy original

duplicate[1] = 99
original[1]  -- 1
duplicate.inner == original.inner  -- true
```

### Tables with default values: `defaultbl`

`moon.defaultbl(fn)` makes a table where reading a missing key calls `fn(table, key)`, and stores the result.
It is ideal for collecting items in groups, because every group starts out empty:

```moonscript
moon = require "moon"

groups = moon.defaultbl (tbl, key) -> {}

table.insert groups.fruit, "apple"
table.insert groups.fruit, "pear"
table.insert groups.nut, "walnut"

#groups.fruit  -- 2
#groups.nut    -- 1
```

You can also give it an existing table first: `moon.defaultbl(tbl, fn)`.
`defaultbl` is a ready-made `__index` function, like the ones in the `metatables` concept, which also stores the value it makes.

### Sharing methods

A class normally gets methods from one parent.
These helpers add methods to an object from somewhere else.

`moon.mixin(self, class, ...)` copies the methods of `class` to `self`, and then runs the constructor of `class` on `self`, passing it the extra arguments.
It is used inside a constructor, where `@` is the new object:

```moonscript
moon = require "moon"

class Walker
  new: (@speed = 1) =>

  walk: =>
    "#{@name} walks at #{@speed}"

class Robot
  new: (@name) =>
    moon.mixin @, Walker, 7

Robot("R2")\walk!  -- "R2 walks at 7"
```

The copied `walk` method runs on the robot, so `@name` is the robot's name.

`moon.mixin_object(self, object, names)` gives `self` the methods listed in `names`, and each one calls the method of `object`.
The `=>` and `\` forms work on any table, not only on instances of classes:

```moonscript
moon = require "moon"

engine = {
  power: 100
  start: => "engine with power #{@power} started"
}

car = {}
moon.mixin_object car, engine, {"start"}

car\start!  -- "engine with power 100 started"
```

Inside `start`, `@` is `engine`, not `car`.

`moon.mixin_table(self, source, names)` copies the listed keys of `source` into `self`.
Leave out `names` to copy all the keys.

```moonscript
moon = require "moon"

settings = {}
moon.mixin_table settings, {color: "red", size: 3, shape: "round"}, {"color", "size"}

settings.color  -- "red"
settings.shape  -- nil
```

### Methods without `\`: `bind_methods`

`moon.bind_methods(object)` returns a table whose functions already know their object, so you can call them with a dot, and pass them around.
It is like `object\method`, but for every method of the object at once:

```moonscript
moon = require "moon"

class Greeter
  new: (@greeting) =>

  greet: (name) =>
    "#{@greeting}, #{name}"

bound = moon.bind_methods Greeter "Hello"
bound.greet "Ann"  -- "Hello, Ann"
```
