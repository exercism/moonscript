-- Task 1: Fall back to defaults
with_defaults = (defaults, values) ->
  -- Return values, so that missing keys are found in defaults.

-- Task 2: Find the defaults
defaults_of = (tbl) ->
  -- Return the defaults table, or nil if there is no metatable.

-- Task 3: Tell defaults apart
is_default = (tbl, key) ->
  -- Return true if the value is not held by the table itself, but comes from the defaults.

-- Task 4: Compute values when needed
lazy = (compute) ->
  -- Return an empty table that computes, and stores, a value the first time a key is read.

-- Task 5: Check what is written
record = (validators) ->
  -- Return a table that checks every write against the validators.

-- Task 6: Make a table read-only
read_only = (tbl) ->
  -- Return a table that shows the contents of tbl, but refuses all writes.

{
  :with_defaults
  :defaults_of
  :is_default
  :lazy
  :record
  :read_only
}
