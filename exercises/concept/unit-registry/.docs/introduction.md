# Introduction

## Modules and Imports

A **module** is a file of code that other files can load and use.
In MoonScript, a module usually ends with a table of the things it wants to share.

### Writing a module

Suppose this file is saved as `shapes.moon`:

```moonscript
PI = 3.14159

square_area = (side) -> side * side
circle_area = (radius) -> PI * square_area(radius)

{ :PI, :square_area, :circle_area }
```

The last expression of the file is its return value.
Here it is a table, and only what is in that table can be reached from other files.
Every other variable stays private, because variables are local by default.

You can also define functions directly inside the returned table:

```moonscript
{
  double: (n) -> n * 2
  triple: (n) -> n * 3
}
```

### Loading a module with `require`

`require` takes a module name, runs that file, and returns whatever the file returned.
The module name is the filename without `.moon`:

```moonscript
shapes = require "shapes"

shapes.square_area 3  -- 9
```

For a file inside a directory, use a dot in place of the slash: `require "geometry.shapes"` loads `geometry/shapes.moon`.

### Modules are loaded only once

The first `require` of a module runs the file.
It saves the result in `package.loaded`, a built-in table that maps module names to loaded values.
Later calls return that saved value without running the file again:

```moonscript
first = require "shapes"
second = require "shapes"

first == second                  -- true: the very same table
package.loaded["shapes"] == first  -- true
```

Because everyone shares the same table, a change made through one variable is visible through all of them:

```moonscript
first = require "shapes"
second = require "shapes"

first.PI = 3
second.PI  -- 3
```

Setting the entry to `nil` makes the next `require` run the file again and produce a new value:

```moonscript
old = require "shapes"
package.loaded["shapes"] = nil
reloaded = require "shapes"

old == reloaded  -- false
```

This is rarely needed, but it gives you a fresh copy of the module's state.

### Importing names

`import` copies fields out of a table into local variables with the same names:

```moonscript
import square_area, circle_area from require "shapes"

square_area 4  -- 16
```

The source can be any table, including a built-in library:

```moonscript
import floor, max from math

floor 7.8   -- 7
max 3, 9    -- 9
```

A long list can be split over several lines, with or without commas:

```moonscript
import
  PI
  square_area
  circle_area
  from require "shapes"
```

Importing a name that the table does not have gives `nil`.

### Importing methods

You have already called string methods such as `word\upper!`, where `\` passes `word` to the function as its first argument.
You can write methods for your own tables too.

Define the function with `=>` instead of `->`, and it receives the table as a hidden first argument.
Inside it, `@count` means the `count` field of that table:

```moonscript
tally = {
  count: 0
  add: (n) =>
    @count += n
    @count
}

tally\add 5         -- 5
tally.add tally, 2  -- 7, the same kind of call written out in full
```

A plain `import add from tally` copies only the function.
When you then call `add 5`, the `5` lands where the table should be, so the call fails.
Put `\` before the name to import a **bound method**, which remembers its table:

```moonscript
tally = {
  count: 0
  add: (n) =>
    @count += n
    @count
}

import \add from tally

add 5        -- 5
add 2        -- 7
tally.count  -- 7
```
