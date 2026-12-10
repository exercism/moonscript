# Hints

## General

- Remember that MoonScript functions implicitly return the value of their final expression.
- Functions like `table.insert` and `table.sort` modify the table in place and return `nil`, so place the table variable on the last line of the function when you need to return it.

## 1. Create a new language list

- In MoonScript, `{}` creates an empty table (whereas `[]` is not an empty table literal).
- By track convention, zero-argument functions omit `()` before `->`.

## 2. Add a language to the list

- `table.insert` with two arguments appends a value to the end of a sequence.
- See the [Lua `table.insert` documentation][lua-table-insert] for details.

## 3. Insert a language at a specific position

- `table.insert` with three arguments takes `(list, position, value)` and shifts existing elements from `position` onward up by one.

## 4. Remove the first language

- `table.remove` takes `(list, position)` and returns the removed element (or `nil` if the list is empty), shifting later elements down without leaving a hole.
- See the [Lua `table.remove` documentation][lua-table-remove].

## 5. Inspect the first language and list length

- Sequences are 1-based, so the first element is at index `1` (`list[1]`).
- The `#` length operator returns the number of elements in a contiguous sequence.

## 6. Slice a range of languages

- You can use MoonScript's inclusive slice syntax inside a list comprehension (`[item for item in *items[start, stop]]`), or copy the range into a fresh `{}` using `table.move`.
- See the [MoonScript slicing reference][moonscript-slicing] and the [Lua `table.move` documentation][lua-table-move].

## 7. Sort and format the list

- `table.sort` sorts a sequence in place in ascending order and returns nothing.
- `table.concat` joins sequence elements into a string using an optional separator.
- See the [Lua `table.sort` documentation][lua-table-sort] and [Lua `table.concat` documentation][lua-table-concat].

[lua-table-insert]: https://www.lua.org/manual/5.5/manual.html#pdf-table.insert
[lua-table-remove]: https://www.lua.org/manual/5.5/manual.html#pdf-table.remove
[lua-table-move]: https://www.lua.org/manual/5.5/manual.html#pdf-table.move
[lua-table-sort]: https://www.lua.org/manual/5.5/manual.html#pdf-table.sort
[lua-table-concat]: https://www.lua.org/manual/5.5/manual.html#pdf-table.concat
[moonscript-slicing]: https://moonscript.org/reference/#the_language/comprehensions/slicing
