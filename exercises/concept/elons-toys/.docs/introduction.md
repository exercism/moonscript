# Introduction

## Classes

A **class** is a blueprint for making objects that share the same behaviour but each have their own data.
Each object made from a class is called an **instance**.

### Defining a class

Write `class`, a name, and an indented body:

```moonscript
class Lamp
  new: (colour) =>
    @colour = colour
    @lit = false

  toggle: =>
    @lit = not @lit

  describe: =>
    state = if @lit then "on" else "off"
    "#{@colour} lamp is #{state}"
```

Here `new` sets up each new lamp, `=>` marks a method, and `@colour` means "this lamp's colour".
Each is explained below.

Class names are written in `PascalCase` by convention.

### Creating instances

Call the class as if it were a function.
You don't write `new` when creating an instance:

```moonscript
class Lamp
  new: (colour) =>
    @colour = colour

desk = Lamp "green"
hall = Lamp("white")

desk.colour  -- "green"
hall.colour  -- "white"
```

If a constructor takes no arguments, create an instance with `!` (or `()`), as in `Counter!`.

### The constructor and `@`

The method named `new` is the **constructor**.
It runs each time an instance is created.

Write methods with a fat arrow, `=>`, so they can reach the instance.
It gives the function a hidden first parameter called `self`.
`self` is the instance the method was called on.
`@name` is short for `self.name`, so use it to read and write the instance's own fields.

Assigning constructor arguments to fields is so common that there is a shortcut.
Put `@` in front of a parameter name, and the argument is stored in that field automatically:

```moonscript
class Lamp
  new: (@colour, @watts = 40) =>
    @lit = false

lamp = Lamp "red"
lamp.colour  -- "red"
lamp.watts   -- 40
lamp.lit     -- false
```

### Methods

A function that belongs to a class is a **method**.
Call it on an instance with a backslash, `\`, which passes the instance in as `self`:

```moonscript
class Counter
  new: =>
    @count = 0

  add: (amount = 1) =>
    @count += amount

  report: =>
    "count: #{@count}"

  add_and_report: =>
    @\add!
    @\report!

counter = Counter!
counter\add!
counter\add 5
counter\report!          -- "count: 6"
counter\add_and_report!  -- "count: 7"
```

Fields are read with a dot (`counter.count`), and methods are called with a backslash (`counter\report!`).
Inside a method, call another method on the same instance with `@\`, as `add_and_report` does.

If you write `counter.add 5` by mistake, `5` is passed as `self` and you get an `attempt to index a number value` error.

### Destructuring in the constructor

A constructor can take a table of options and destructure it straight into fields.
In the pattern, `width: @width` means "take the `width` key from the table and store it in this instance's `width` field":

```moonscript
class Window
  new: (@title, {width: @width, height: @height} = {}) =>
    @width or= 80
    @height or= 24

window = Window "log", {width: 120}
window.width   -- 120
window.height  -- 24
```

The `= {}` default lets the caller leave the options out entirely.
For example, `Window "log"` creates a window with both default sizes.

### Class properties and `@@`

Some data belongs to the class as a whole, not to any one instance.
Inside the class body, `@name: value` creates a **class property**.
Inside a method, `@@` refers to the class:

```moonscript
class Ticket
  @issued: 0

  new: =>
    @@issued += 1
    @number = @@issued

first = Ticket!
second = Ticket!

first.number   -- 1
second.number  -- 2
Ticket.issued  -- 2
```

Read it as `Ticket.issued` outside the class and `@@issued` inside a method.
Plain `@issued` would look on the instance, not the class.

### Private state

A variable assigned with `=` in the class body is local to the class.
The methods can use it, but code outside the class cannot.
As with any assignment, if a variable with that name already exists above the class, this changes that variable instead, so pick a new name.

```moonscript
class Diary
  entries = {}  -- private

  write: (text) =>
    entries[@] = text

  read: =>
    entries[@]

diary = Diary!
diary\write "Dear diary"
diary\read!    -- "Dear diary"
diary.entries  -- nil
```

There is only one `entries` table, shared by all instances.
Any value except `nil` can be a table key, including another table.
So using the instance itself (`@`) as the key gives each instance its own entry.

The three kinds of line in a class body look similar:

| You write | Belongs to | Visible outside the class |
| --- | --- | --- |
| `name: value` | shared by all instances | yes, as `instance.name` |
| `@name: value` | the class | yes, as `ClassName.name` |
| `name = value` | private to the class body | no |

### Bound methods

Writing `instance\method` without arguments or `!` does not call the method.
It produces a **bound method**: an ordinary function that remembers the instance, which you can store or pass around:

```moonscript
class Counter
  new: =>
    @count = 0

  add: =>
    @count += 1

counter = Counter!
click = counter\add

click!
click!
counter.count  -- 2
```
