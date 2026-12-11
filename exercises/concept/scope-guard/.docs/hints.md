# Hints

## General

- Remember that MoonScript assignments update an existing variable if that name is already visible in an enclosing scope.
- Review the [MoonScript scoping reference][scoping-ref] and [MoonScript `using` clause reference][using-ref] if you are unsure how a binding resolves.

## 1. Shadow outer state with `local`

- Declare `local base_limit` on its own line inside `preview_limit`, then assign `base_limit = ...` on the next line.
- Remember that `local base_limit = ...` on a single line is not valid MoonScript syntax.

## 2. Guard outer variables with `using`

- Place `using` inside the parameter list after the parameters: `(value using audit_count) ->`.
- With `(n using nil) ->`, assigning to any outer name creates a fresh local inside the function.

## 3. Mutually recursive helpers with `local *`

- Place `local *` above both `is_even_step` and `is_odd_step` so each function can reference the other before it is defined.
- Use `if`/`else` expressions to handle `n == 0`, `n < 0`, and `n <= 0`.

## 4. Isolate private state with a `do` block

- A `do` block evaluates to its final expression, so the last line inside `do` can be a `->` function literal that updates `counter` and returns `"GUARD-#{counter}"`.
- See the [MoonScript `do` reference][do-ref] for more examples.

[scoping-ref]: https://moonscript.org/reference/#the-language/assignment
[using-ref]: https://moonscript.org/reference/#the-language/the-using-clause-controlling-destructive-assignment
[do-ref]: https://moonscript.org/reference/#the-language/do
