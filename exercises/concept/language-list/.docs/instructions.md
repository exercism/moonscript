# Instructions

In this exercise, you will manage a list of programming languages you want to learn.
Your task is to implement a module of helper functions that create, update, slice, sort, and format 1-based sequences.

## 1. Create a new language list

Define `new_list` taking no arguments that returns a new empty sequence.

```moonscript
language_list.new_list!
-- => {}
```

## 2. Add a language to the list

Define `add_language(list, language)` that appends `language` to the end of `list` and returns `list`.

```moonscript
language_list.add_language {"Lua"}, "MoonScript"
-- => {"Lua", "MoonScript"}
```

## 3. Insert a language at a specific position

Define `insert_language(list, position, language)` that inserts `language` at the 1-based `position` in `list` and returns `list`.

```moonscript
language_list.insert_language {"Lua", "Elixir"}, 2, "Gleam"
-- => {"Lua", "Gleam", "Elixir"}
```

## 4. Remove the first language

Define `remove_first(list)` that removes and returns the first language from `list` (or `nil` if `list` is empty).

```moonscript
languages = {"Lua", "MoonScript", "Elixir"}
language_list.remove_first languages
-- => "Lua" (and languages is now {"MoonScript", "Elixir"})
```

## 5. Inspect the first language and list length

Define `first_language(list)` to return the first language in `list` (or `nil` if empty), and `count_languages(list)` to return the number of languages in `list`.

```moonscript
language_list.first_language {"MoonScript", "Lua"}
-- => "MoonScript"

language_list.count_languages {"MoonScript", "Lua"}
-- => 2
```

## 6. Slice a range of languages

Define `slice_languages(list, start_pos, stop_pos)` that returns a new sequence containing the elements of `list` from 1-based index `start_pos` through `stop_pos` (inclusive), without modifying `list`.

```moonscript
languages = {"Lua", "Gleam", "Elixir", "MoonScript", "Fennel"}
language_list.slice_languages languages, 2, 4
-- => {"Gleam", "Elixir", "MoonScript"}
```

## 7. Sort and format the list

Define `sort_languages(list)` to sort `list` alphabetically in place and return `list`, and `format_list(list)` to return a string joining the elements of `list` with `", "`.

```moonscript
languages = {"MoonScript", "Elixir", "Lua"}
language_list.sort_languages languages
-- => {"Elixir", "Lua", "MoonScript"}

language_list.format_list languages
-- => "Elixir, Lua, MoonScript"
```
