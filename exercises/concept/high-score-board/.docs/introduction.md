# Introduction

## Key-Value Tables

In MoonScript, the same Lua **table** type used for 1-based sequences also represents key-value maps (dictionaries).
Create a key-value table with `key: value` pairs using colons (`:`) inside `{ ... }`.
When assigning to a variable, returning from a function, or passing an argument, you can also omit the braces and write `key: value` pairs on indented lines.
Unquoted keys like `Alice:` and `host:` automatically create string keys (`"Alice"` and `"host"`):

```moonscript
scores = {Alice: 120, Bob: 95}

config =
  host: "localhost"
  port: 8080
```

### Variable punning and computed keys

- **Variable punning (`:var`)** creates a key-value pair using the variable's name as the key and its value as the value (`:name` is shorthand for `name: name`).
- **Computed keys (`[expr]: value`)** evaluate `expr` (such as a variable, string with spaces, or number) to use as the key.

```moonscript
player = "Ada"
points = 250
dynamic_key = "high score"

entry = {
  :player
  :points
  [dynamic_key]: true  -- key is "high score", not "dynamic_key"
}
```

### Reading, updating, and deleting keys

Use dot notation (`tbl.key`) for fixed identifier keys, and bracket notation (`tbl[key_expr]`) when the key is stored in a variable or is not a valid identifier (such as `"high score"`).
Reading a missing key evaluates to `nil`.

Assigning a value creates or updates that key, and assigning `nil` **deletes** the key from the table:

```moonscript
scores = {Alice: 120, Bob: 95}

alice_score = scores.Alice      -- 120
name = "Bob"
bob_score = scores[name]        -- 95
missing = scores.Carol          -- nil

scores.Carol = 150              -- adds Carol: 150
scores.Bob = nil                -- removes Bob from scores
```

Because assigning `nil` removes a key, `nil` itself cannot be stored as a value in a table.

### Checking if a table is empty

The `#` length operator only works reliably on contiguous 1-based sequences -- `#scores` is `0` for `{Alice: 120, Carol: 150}` even though it has two entries.
To check whether any table is empty, use Lua's built-in `next` function, which returns `nil` when the table has no keys and one of its keys otherwise:

```moonscript
empty_table = {}
scores = {Alice: 120}

is_empty_a = next(empty_table) == nil  -- true
is_empty_b = next(scores) == nil       -- false
```
