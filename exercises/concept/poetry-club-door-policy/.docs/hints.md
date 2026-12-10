# Hints

## General

- Review the `strings` concept introduction for 1-based indexing with `sub`, `upper`, `lower`, `#{}` interpolation, and `..` concatenation.
- Export all four functions in the module table returned at the bottom of `poetry_club_door_policy.moon`.
- See the [MoonScript Language Reference][moonscript-ref] and the [Lua 5.5 string library reference][lua-string] for details on string methods and slicing.

## 1. Get the first letter of a sentence

- Remember that MoonScript and Lua strings use 1-based inclusive indexing, so index `1` is the first byte.
- Use `sub` with 1-based start and end indices (`1, 1`) to extract the first character.

## 2. Capitalize a word

- Extract the first character with `sub(1, 1)` and convert it to uppercase with `\upper!`.
- Extract the rest of the word starting at index `2` with `sub(2)` and convert it to lowercase with `\lower!`.
- Combine the two parts with `#{}` string interpolation or `..`.

## 3. Get the last letter of a sentence

- Negative indices in `sub` count backward from the end of the string, where `-1` is the last byte.
- Use `sub` with index `-1` to extract the last character.

## 4. Be polite

- Reuse `front_door_password` to capitalize the word, then append `", please"` using `#{}` interpolation or `..`.

[moonscript-ref]: https://moonscript.org/reference/
[lua-string]: https://www.lua.org/manual/5.5/manual.html#6.4
