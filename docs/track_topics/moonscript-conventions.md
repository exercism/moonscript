# MoonScript conventions

- Follow [STYLE.md][style] while matching the surrounding file's established style.
- Indent with two spaces.
- A solution is a module that returns a table of functions or a class.
  The test file `require`s it, so exported names must match what the tests use.
- Tests that expect a failure use `assert.has.errors` (existing specs also use its `luassert` aliases `assert.has.error` and `assert.has_error`) with an exact message.
  Raise exactly that message, for example `error 'empty stack'`; a partial match fails.
- Compare tables with `assert.are.same`, values (including objects with `__eq`) with `assert.are.equal`, and floating-point numbers with `assert.is.near`.
- Avoid unnecessary dependencies and unrelated rewrites.
  See [exercise-maintenance.md][libraries] before using a module.
- Preserve LF line endings.

## Language rules vs. track conventions

All MoonScript code in this repository follows the track conventions in [STYLE.md][style] (2-space indentation without tabs, `snake_case` / `SCREAMING_SNAKE_CASE` / `PascalCase` naming, omitting `()` on zero-argument `->` definitions, preferring `fn!` over `fn()`, `*` over `ipairs`, `@` over `self`, list comprehensions over accumulation loops, and returning a module table or class).
When writing or reviewing concept documentation and exercise prose, never present a track style convention as a MoonScript language rule.
Explain what MoonScript permits, and label track preferences as conventions.
When in doubt about whether a rule comes from the language or from track conventions, check the [MoonScript Language Reference][moonscript-reference] (and the [Lua 5.5 Reference Manual][lua-manual] for runtime semantics) alongside [STYLE.md][style].

## Diagnostic output

`busted` does not capture output, so anything printed is mixed into the test report, including TAP output.
When debugging exercise code or tests, write diagnostics to stderr:

```moonscript
io.stderr\write "debug: value=#{value}\n"
```

To inspect a table:

```moonscript
import dump from require 'moonscript.util'
io.stderr\write dump(tbl), '\n'
```

Track tooling written in MoonScript, such as `bin/generate-spec`, also writes diagnostics to stderr.
In shell scripts under `bin/`, use `>&2`.

Remove temporary diagnostic output before finishing unless the user explicitly asks to retain it.

[style]: ../../STYLE.md
[libraries]: ./exercise-maintenance.md#libraries
[moonscript-reference]: https://moonscript.org/reference/
[lua-manual]: https://www.lua.org/manual/5.5/manual.html
