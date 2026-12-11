# Hints

## General

- Remember that assigning a key in a table does not return the table, so place `score_board` on the final line when a function needs to return the updated board.

## 1. Create a new high score board

- Keys containing spaces cannot be written unquoted -- wrap a string key with spaces in square brackets (`["key with spaces"]: value`).

## 2. Add players to a high score board

- Use bracket notation (`tbl[key] = value`) when the key is held in a variable.

## 3. Remove players from a score board

- Assigning `nil` to a key removes that key from the table completely.

## 4. Increase a player score

- Reading a missing key evaluates to `nil`, so you can combine `tbl[key]` with `or 0` to supply a default starting score before adding `points`.

## 5. Check if a score board is empty

- `#tbl` is `0` for key-value tables even when keys are present; use `next(tbl) == nil` instead.
- See the [Lua `next` documentation][lua-next] for details.

## 6. Create a player record

- Use MoonScript's `:var` variable punning shorthand inside `{ ... }` to create `var: var` pairs concisely.
- See the [MoonScript table literals reference][moonscript-tables] for details.

[lua-next]: https://www.lua.org/manual/5.5/manual.html#pdf-next
[moonscript-tables]: https://moonscript.org/reference/#the-language/table-literals
