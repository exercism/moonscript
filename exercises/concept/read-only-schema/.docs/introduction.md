# Introduction

## Metatables

Every Lua table can have a **metatable**, which is another table.
The metatable tells Lua what to do when the table cannot handle an operation itself, such as reading a key that is not there.
Metamethods such as `__tostring` in a `class` work because MoonScript stores them in a metatable.
Here, you will use metatables directly on plain tables.

### Setting and reading a metatable

`setmetatable(table, metatable)` attaches the metatable and returns the same table.
`getmetatable(table)` returns the metatable, or `nil` if there is none:

```moonscript
meta = {}
scores = setmetatable {}, meta
getmetatable(scores) == meta  -- true
getmetatable {}               -- nil
```

A metatable is a normal table, and the special keys in it start with two underscores, like the metamethods in a class.

### Fallbacks with `__index`

When you read a key that a table does not have, Lua looks at the `__index` entry of its metatable.
If `__index` is a table, Lua looks for the key in that table instead:

```moonscript
defaults = {color: "red", size: 10}
settings = setmetatable {size: 5}, {__index: defaults}

settings.size   -- 5, the table has its own value
settings.color  -- "red", found in defaults
settings.other  -- nil, found nowhere
```

The fallback table is not copied, so later changes to `defaults` are seen through `settings`.
Assigning to `settings.color` stores the value in `settings` and leaves `defaults` alone.
`__index` is only consulted for a key that the table does not have.

### Skipping the metatable with `rawget`

`rawget(table, key)` reads a key from the table itself, ignoring the metatable.
It tells you whether the table really holds a value:

```moonscript
defaults = {color: "red"}
settings = setmetatable {}, {__index: defaults}

settings.color                -- "red"
rawget settings, "color"      -- nil
```

### Computing values with an `__index` function

`__index` can also be a function.
It receives the table and the missing key, and the result is the value that is read:

```moonscript
shout = setmetatable {}, {
  __index: (tbl, key) -> key\upper! .. "!"
}

shout.hello  -- "HELLO!"
```

### Intercepting writes with `__newindex`

When you assign to a key that the table does not have, Lua looks at `__newindex`.
If it is a function, Lua calls it with the table, the key, and the value, instead of storing anything.
Assigning to a key that already exists does not call it.
`__newindex` can also be a table, but you will not need that here.

To store a value from inside `__newindex`, use `rawset(table, key, value)`, which writes to the table and ignores the metatable.
A plain `tbl[key] = value` would call `__newindex` again, forever:

```moonscript
log = {}
tracked = setmetatable {}, {
  __newindex: (tbl, key, value) ->
    table.insert log, key
    rawset tbl, key, value
}

tracked.a = 1
tracked.b = 2
tracked.a = 3
tracked.a  -- 3
log        -- {"a", "b"}, the second assignment to `a` did not call __newindex
```

### Read-only tables

Since `__newindex` is not called for keys that exist, a table cannot stop writes to keys it already holds.
The usual solution is a **proxy**: an empty table that forwards reads to the real data, and refuses writes.
`error "message"` stops the program with that message:

```moonscript
read_only = (data) ->
  setmetatable {}, {
    __index: data
    __newindex: (tbl, key, value) ->
      error "table is read-only"
  }

config = read_only {port: 8080}
config.port  -- 8080

-- config.port = 9090 would raise the error "table is read-only"
```

Because the proxy is always empty, every write finds an absent key, so `__newindex` always runs.

### Classes are built from metatables

A MoonScript `class` uses exactly these tools.
The methods of a class are kept in a table, `Class.__base`, which is also the metatable of every instance, and its `__index` points to itself:

```moonscript
class Animal
  new: (@name) =>

  speak: =>
    "#{@name} makes a sound"

pet = Animal "Tom"
getmetatable(pet) == Animal.__base  -- true
rawget pet, "name"                  -- "Tom", stored in the instance
rawget pet, "speak"                 -- nil, found through the metatable
pet\speak!                          -- "Tom makes a sound"
```

For a subclass, the base table has its own metatable, and that metatable's `__index` is the parent's base table.
A method lookup follows these links one after another until it finds the key.
