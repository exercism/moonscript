# Hints

## General

- Use explicit `return` for early exits and comma-separated expressions for multiple return values.

## 1. Determine whether the lasagna is done

- Check `remaining_time == nil` and `remaining_time == 0` with early `return` statements before falling through to the default message.

## 2. Estimate the preparation time

- Give `time_per_layer` a default value in the parameter list (`time_per_layer = 2`), and multiply `#layers` by `time_per_layer`.

## 3. Scale an ingredient amount

- Default parameter expressions are evaluated left-to-right, so `portions` can reference `scale` directly in the parameter list.
- You don't need to use `scale` in the function body.

## 4. Add the secret ingredient

- Use `table.insert` to append the last element of `friends_list` to `my_list`, and end the function with a bare `return` so it returns zero values.
- Negative indices like `friends_list[-1]` do not count from the end -- in Lua/MoonScript, `-1` is treated as a literal table key (not present in a 1-based sequence, so `friends_list[-1]` evaluates to `nil`); use `friends_list[#friends_list]` to get the last element.

## 5. Build a layer list from variadic arguments

- Use `select("#", ...)` to count the extra arguments, a table literal containing `base` and `...` to build the combined sequence, and separate the two return expressions with a comma.
- See the [Lua `select` documentation][lua-select] for details.

## 6. Unpack the first three ingredients

- Use `table.unpack` with start index `1` and stop index `3`.
- See the [Lua `table.unpack` documentation][lua-table-unpack] and the [MoonScript functions reference][moonscript-functions] for details.

[lua-select]: https://www.lua.org/manual/5.5/manual.html#pdf-select
[lua-table-unpack]: https://www.lua.org/manual/5.5/manual.html#pdf-table.unpack
[moonscript-functions]: https://moonscript.org/reference/#the-language/function-literals
