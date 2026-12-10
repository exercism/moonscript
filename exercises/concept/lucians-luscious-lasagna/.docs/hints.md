# Hints

## General

- MoonScript uses significant whitespace to group code blocks (2 spaces per indentation level by track convention) and `--` for single-line comments.
- Variables and functions are local by default when assigned with `=`; use `snake_case` for variables and functions and `SCREAMING_SNAKE_CASE` for constants.
- Functions are created with the thin arrow `->` and implicitly return the value of their last expression (make sure the final line of a function is an expression rather than a `=` assignment).
- Because later functions in this exercise call earlier ones, a clean module layout is to define local constants and functions first, then return a module table at the bottom of the file using `:name` shorthand (remembering the leading `:` on every exported name).
- See the [MoonScript Language Reference][moonscript-ref] and the [Lua 5.5 Reference Manual on arithmetic operators][lua-arithmetic] for syntax details.

## 1. Define the expected oven time in minutes

- Consider binding the cookbook's expected baking duration to a local `SCREAMING_SNAKE_CASE` constant first so the number's meaning is self-documenting.
- Define a zero-argument function with `->` (empty parentheses `()` before the arrow are optional in MoonScript and omitted by track convention).
- Remember to include `:expected_minutes_in_oven` in the module table returned on the last line of the file.

## 2. Calculate the remaining oven time in minutes

- Define a one-parameter function `(actual_minutes_in_oven) ->` and add `:remaining_minutes_in_oven` to the returned module table.
- Call `expected_minutes_in_oven` with the `!` zero-argument call operator rather than repeating the literal number `40`.
- Use the `-` subtraction operator to compute the remaining minutes.

## 3. Calculate the preparation time in minutes

- Consider binding the preparation time per layer to a local `SCREAMING_SNAKE_CASE` constant.
- Define a one-parameter function `(number_of_layers) ->` and add `:preparation_time_in_minutes` to the returned module table.
- Use the `*` multiplication operator to calculate total preparation minutes.

## 4. Calculate the elapsed working time in minutes

- Define a two-parameter function `(number_of_layers, actual_minutes_in_oven) ->` and add `:elapsed_time_in_minutes` to the returned module table.
- Call `preparation_time_in_minutes` to reuse your preparation-time calculation, then combine the result with `actual_minutes_in_oven` using `+`.
- Remember that parenthesis-free calls swallow trailing `+` expressions: either store the preparation minutes in a local variable inside an indented multi-line function body before adding, attach parentheses to the call, or group the call in parentheses.

[moonscript-ref]: https://moonscript.org/reference/
[lua-arithmetic]: https://www.lua.org/manual/5.5/manual.html#3.4.1
