# Instructions

A small application keeps its settings in tables.
You are building the tools that make those tables safer to use: tables with default values, values that are worked out when first needed, records that check what is written into them, and tables that cannot be changed at all.

Your module returns a table with the functions `with_defaults`, `defaults_of`, `is_default`, `lazy`, `record`, and `read_only`.

## 1. Fall back to defaults

Implement `with_defaults(defaults, values)`.
It returns the table `values`, set up so that reading a key it does not have gives the value from the table `defaults`.
If `values` is not given, use a new empty table.

The defaults are not copied: later changes to `defaults` show up in the result.
Assigning a key stores it in the result, and does not change `defaults`.

```moonscript
defaults = {color: "red", size: 10}
settings = ReadOnlySchema.with_defaults defaults, {size: 5}

settings.size   -- 5
settings.color  -- "red"
settings.other  -- nil
```

## 2. Find the defaults

Implement `defaults_of(tbl)`.
For a table made by `with_defaults`, it returns the `defaults` table.
For a table with no metatable, it returns `nil`.

```moonscript
ReadOnlySchema.defaults_of settings  -- the table {color: "red", size: 10}
ReadOnlySchema.defaults_of {}        -- nil
```

## 3. Tell defaults apart

Implement `is_default(tbl, key)`.
It returns `true` if `tbl[key]` has a value, but the table does not hold the key itself, so the value comes from its defaults.
It returns `false` if the table holds the key, or if the key is found nowhere.

```moonscript
ReadOnlySchema.is_default settings, "color"  -- true
ReadOnlySchema.is_default settings, "size"   -- false
ReadOnlySchema.is_default settings, "other"  -- false
```

## 4. Compute values when needed

Implement `lazy(compute)`.
It returns an empty table.
The first time you read a key, the table calls `compute(key)`, stores the result under that key, and gives it to you.
Reading the same key again gives the stored value without calling `compute` again.

```moonscript
squares = ReadOnlySchema.lazy (n) -> n * n

squares[12]  -- 144, computed
squares[12]  -- 144, stored, so not computed again
```

## 5. Check what is written

Implement `record(validators)`.
The table `validators` maps each allowed field name to a function that is given a value, and returns `true` if the value is acceptable.

The table that `record` returns:

- starts empty, and reading a field that was never set gives `nil`.
- accepts a write if the field has a validator that returns `true`, and stores the value, so that reading it gives the value back.
- raises an error with the message `unknown field <name>` if the field has no validator.
- raises an error with the message `invalid value for <name>` if the validator returns `false`.

This applies to every write, including a change to a field that already has a value.
A write that raises an error leaves the table as it was.

```moonscript
person = ReadOnlySchema.record {
  name: (value) -> type(value) == "string"
  age: (value) -> type(value) == "number" and value >= 0
}

person.name = "Ada"
person.name   -- "Ada"
person.age = -1     -- raises the error "invalid value for age"
person.email = "x"  -- raises the error "unknown field email"
```

## 6. Make a table read-only

Implement `read_only(tbl)`.
It returns a table that shows the contents of `tbl`, but cannot be changed.

Reading a key gives the value in `tbl`, including a later change to `tbl`.
Assigning any key, new or existing, raises an error with the message `table is read-only`.

```moonscript
config = ReadOnlySchema.read_only {port: 8080}

config.port         -- 8080
config.port = 9090  -- raises the error "table is read-only"
config.host = "x"   -- raises the error "table is read-only"
```
