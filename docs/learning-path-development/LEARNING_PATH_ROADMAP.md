# MoonScript Track Learning Path Roadmap

This document defines the proposed Concept Tree (concept map) and Concept Exercise roadmap for the Exercism MoonScript track.
Its goal is to provide a clear progression of ideas from foundational syntax to idiomatic fluency in MoonScript and its Lua runtime.
It targets experienced developers with no prior Lua assumed, using MoonScript 0.8.0 and Lua 5.5 as the first-class baseline.
The structure follows a granular, single-responsibility directed acyclic graph (DAG) modeled on the Exercism Tcl track roadmap.

## Design Principles

- **No prior Lua assumed**: Teach Lua's runtime semantics -- 1-based indexing, `nil` as the absence of a value, truthiness where `0` and `""` are truthy, unified tables, Lua string patterns, and metatables -- directly through MoonScript, referencing compiled Lua where it clarifies the mental model.
- **Expression-oriented mental model first**: Introduce significant whitespace, local-by-default bindings, `->` functions, implicit returns, optional call parentheses, `!` zero-argument calls, and module return tables right from the first concept.
- **MoonScript 0.8.0 and Lua 5.5 first-class**: Teach modern MoonScript 0.7/0.8 features (function parameter destructuring, mixed multi-assignment destructuring, flexible multi-line `import` lists, `moon.is_instance_of`, `moonc --correlate`) alongside Lua 5.5 semantics (64-bit integers and `//` floor division, bitwise operators, read-only loop control variables, `table.create`, two-value `utf8.offset`, and the reserved `global` keyword).
- **Granular concepts**: Each concept focuses on one cohesive language mechanism, runtime protocol, or bundled library rather than bundling unrelated features.
- **Wide, parallel branching**: After the core trunk, learners can explore control flow, tables and comprehensions, lexical scope and modules, object-oriented programming and metatables, text and parsing, and ecosystem libraries in parallel.
- **Consistent track conventions**: Standardize on `snake_case` for variables, functions, and methods, `SCREAMING_SNAKE_CASE` for constants, and `PascalCase` for classes across all concept docs and concept exercises; make all tests in concept exercise `*_spec.moon` suites active (`it`, no `pending`), grouped by numbered task in `describe` blocks.
- **Reuse existing Exercism stories**: Prefer established Exercism concept exercise stories where they fit cleanly, and introduce neutral, general-purpose utility stories only for MoonScript- and Lua-specific mechanisms.

## Concept Tree Overview

```mermaid
flowchart TD
    basics["basics"] --> numbers["numbers"]
    basics --> booleans["booleans"]
    basics --> strings["strings"]

    booleans --> conditionals["conditionals"]
    numbers --> conditionals
    numbers --> sequences["sequences"]

    sequences --> kv_tables["key-value-tables"]
    strings --> kv_tables
    booleans --> kv_tables

    conditionals --> loops["loops"]
    sequences --> loops
    conditionals --> functions["functions"]
    sequences --> functions
    functions --> errors["error-handling"]

    loops --> list_comp["list-comprehensions"]
    loops --> table_comp["table-comprehensions"]
    kv_tables --> table_comp
    table_comp --> iterators["iterators"]
    functions --> iterators

    kv_tables --> destructuring["destructuring"]
    functions --> destructuring
    functions --> closures["closures"]
    list_comp --> closures

    functions --> scope["lexical-scope"]
    scope --> modules["modules-and-imports"]
    kv_tables --> modules
    iterators --> coroutines["coroutines"]
    closures --> coroutines

    destructuring --> classes["classes"]
    classes --> with_stmt["with-statement"]
    classes --> inheritance["inheritance"]
    classes --> class_meta["class-metamethods"]
    class_meta --> metatables["metatables"]
    inheritance --> metatables

    strings --> utf8["utf8-strings"]
    loops --> utf8
    strings --> formatting["string-formatting"]
    numbers --> formatting
    strings --> patterns["lua-patterns"]
    loops --> patterns
    kv_tables --> patterns
    patterns --> re_parsing["re-parsing"]
    modules --> re_parsing

    formatting --> date_time["date-and-time"]
    modules --> date_time
    modules --> moon_utils["moon-utilities"]
    metatables --> moon_utils
    modules --> penlight["penlight"]
    list_comp --> penlight
    classes --> penlight
```

## Branch 0: Core Trunk (Mental Model and Primitives)

This trunk establishes MoonScript's whitespace-significant, expression-oriented syntax and Lua's primitive data types.

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: Significant whitespace (and the track's 2-space indentation convention), `--` comments, local-by-default variable assignment, `->` function literals, implicit return (everything is an expression), optional call parentheses and `!` zero-argument invocation, basic `+`/`-`/`*` arithmetic, and returning a module table (`{ :fn }` shorthand and `{ fn: (x) -> ... }`).
- **Concept Exercise Idea**: *Lucian's Luscious Lasagna* (existing story: `lucians-luscious-lasagna`) -- implement lasagna preparation and baking time functions exported from a MoonScript module table.

### `numbers` ✅

- **Prerequisites**: `basics`
- **Teaches**: Lua 5.5 64-bit integers vs double-precision floats (`math.type`), `/` float division vs `//` floor division, `%` modulo, `^` exponentiation, hexadecimal literals (`0x...`), bitwise operators (`&`, `|`, unary `~` bitwise NOT, `<<`, `>>`), compound update assignments (`+=`, `-=`, `*=`, `/=`, `%=`, `&=`, `|=`, `<<=`, `>>=`), and core `math` functions (`abs`, `floor`, `ceil`, `min`, `max`, `sqrt`, `huge`, `maxinteger`).
- **Concept Exercise Idea**: *Freelancer Rates* (existing story: `freelancer-rates`) -- compute daily rates, discounted monthly billing, and project budgets using float and floor division, compound update operators, and `math` helpers.

### `booleans` ✅

- **Prerequisites**: `basics`
- **Teaches**: `true`, `false`, `nil` (absence of a value), MoonScript and Lua truthiness (only `false` and `nil` are falsy -- `0` and `""` are truthy), equality operators (`==`, `!=` and `~=`), short-circuit value-returning `and`, `or`, and `not`, and `or=` default assignment (including why `or=` overwrites `false`).
- **Concept Exercise Idea**: *Annalyn's Infiltration* (existing story: `annalyns-infiltration`) -- implement rescue-mission boolean predicates and fallback defaults using `and`, `or`, `not`, `or=`, and Lua truthiness rules.

### `strings` ✅

- **Prerequisites**: `basics`
- **Teaches**: Single-quoted vs double-quoted literals, `#{expr}` string interpolation in double quotes, escape sequences (`\#`, `\n`, `\t`), `..` concatenation and `..=`, multi-line indented strings vs raw `[[...]]` / `[=[...]=]` long brackets, `#str` byte length, `\` method-call shorthand on strings (`str\upper!` for `string.upper(str)`), and core `string` functions (`sub` with 1-based and negative indices, `upper`, `lower`, `rep`, `reverse`, `byte`, `char`).
- **Concept Exercise Idea**: *Poetry Club Door Policy* (existing story: `poetry-club-door-policy`) -- slice, normalize case, and assemble door passwords using `#{}` interpolation, `..`, and `string` methods.

## Branch 1: Control Flow, Functions, and Errors

This branch covers expression-oriented branching, looping, custom iterators, multi-return and variadic functions, and structured error handling.

### `conditionals` ✅

- **Prerequisites**: `booleans`, `numbers`
- **Teaches**: `if`/`elseif`/`else`, `unless`, inline `then`, postfix `if` and `unless` modifiers, relational operators (`<`, `<=`, `>`, `>=`), assignment inside conditions (`if val = lookup!`), and `switch`/`when`/`else` (including multi-value `when` clauses) -- all evaluated as value-producing expressions.
- **Concept Exercise Idea**: *Cars, Assemble!* (existing story: `cars-assemble`) -- compute assembly-line production rates and classify speed bands using `if`/`unless` expressions and `switch`/`when`.

### `loops` ✅

- **Prerequisites**: `conditionals`, `sequences`
- **Teaches**: `while`, numeric `for i = start, stop, step`, sequence iteration with `for item in *items` (including sliced `*items[start, stop]`), `break`, MoonScript's `continue`, Lua 5.5 read-only loop control variables, and loops as statements vs. expressions (a loop in expression position accumulates a table, but a trailing loop in a function returns nothing).
- **Concept Exercise Idea**: *Bird Watcher* (existing story: `bird-watcher`) -- tally, search, and update daily garden bird counts using numeric `for`, `*` sequence loops, `while`, `break`, and `continue`.

### `functions` ✅

- **Prerequisites**: `conditionals`, `sequences`
- **Teaches**: Default parameter values (including defaults referencing earlier parameters), multiple return values, variadic arguments (`...`, `{...}`, `select`, `table.pack`, `table.unpack`), and explicit early `return` (including bare `return` to suppress implicit return values).
- **Concept Exercise Idea**: *Lasagna Master* (existing story: `lasagna-master`) -- implement recipe preparation helpers with default arguments, multiple return values, and variadic `...` layer lists.

### `error-handling` ✅

- **Prerequisites**: `functions`
- **Teaches**: Raising errors with `error(msg, level)` and `assert(val, msg)`, catching failures with `pcall` and `xpcall` (`debug.traceback`), and choosing between throwing errors vs Lua's `nil, err` return tuple idiom.
- **Concept Exercise Idea**: *Calculator Conundrum* (existing story: `calculator-conundrum`) -- validate arithmetic operations, raise exact error messages with `error` and `assert`, and recover from failures with `pcall`.

### `iterators` ✅

- **Prerequisites**: `table-comprehensions`, `functions`
- **Teaches**: The generic `for ... in` iterator protocol (iterator function, invariant state, control variable), `next`, `pairs` vs `ipairs` (and why MoonScript prefers `*` for sequences), stateless iterators, and stateful generator functions.
- **Concept Exercise Idea**: *Windowed Stream* (new story) -- implement custom stateless and stateful iterator functions for sliding windows, step ranges, and filtered traversal with `for ... in`.

## Branch 2: Tables, Comprehensions, Destructuring, and Functional Idioms

This branch covers Lua's unified table data structure through MoonScript's sequence, key-value, comprehension, destructuring, and callback idioms.

### `sequences` ✅

- **Prerequisites**: `numbers`
- **Teaches**: 1-based sequence tables, comma-optional and newline-delimited table literals, the `#` length operator and the contiguous non-`nil` sequence rule, MoonScript inclusive slicing (`items[start, stop]`, `items[,stop]`, `items[start,]`), and the `table` library (`insert`, `remove`, `concat`, `sort`, `move`, and Lua 5.5 `table.create`).
- **Concept Exercise Idea**: *Language List* (existing story: `language-list`) -- create, modify, slice, and reorder a 1-based sequence of programming languages using `table` helpers and `[start, stop]` slicing.

### `key-value-tables` ✅

- **Prerequisites**: `sequences`, `strings`, `booleans`
- **Teaches**: Key-value table literals (`key: value`, `:var` variable punning, `[expr]: value` computed keys, brace-free key-value lines), `.key` vs `[key]` access, deleting keys by assigning `nil` (and why `nil` cannot be stored in a table), checking arbitrary table emptiness safely with `next(t) == nil`, nested tables, and Lua's unified sequence-and-map table model.
- **Concept Exercise Idea**: *High Score Board* (existing story: `high-score-board`) -- manage player score records using `:var` punning, computed keys, `nil` key removal, and `next` emptiness checks.

### `list-comprehensions` ✅

- **Prerequisites**: `loops`
- **Teaches**: `[expr for item in *seq]`, numeric `[expr for i = start, stop, step]`, filtering with `when`, nested multi-`for` comprehensions, and preferring list comprehensions over imperative accumulation loops.
- **Concept Exercise Idea**: *Tracks on Tracks on Tracks* (existing story: `tracks-on-tracks-on-tracks`) -- transform, filter, and combine track lists using `*` and numeric list comprehensions with `when` guards.

### `table-comprehensions` ✅

- **Prerequisites**: `loops`, `key-value-tables`
- **Teaches**: Iterating key-value tables with `pairs`, `{key_expr, val_expr for k, v in pairs tbl}`, indexing sequences into lookup maps (`{item, true for item in *seq}`), filtering with `when`, and key-value inversion.
- **Concept Exercise Idea**: *Bonus Board* (new story) -- filter top scores, apply point multipliers, invert player mappings, and index sequence items into lookup tables using `pairs` and `{...}` table comprehensions.

### `destructuring` ✅

- **Prerequisites**: `key-value-tables`, `functions`
- **Teaches**: Key-value and sequence destructuring (`{:name, :role} = record`, `{name: alias} = record`, `{first, second} = items`), nested destructuring, MoonScript 0.7+ mixed destructuring in multiple assignment (`ok, {:payload} = call!`), and MoonScript 0.7+ function parameter destructuring with default parameter values (`configure = (name, {:host, :port}, retries = 3) ->`).
- **Concept Exercise Idea**: *Config Unpacker* (new story) -- extract nested service options with defaults, unpack multi-return status and payload tuples, and accept destructured option tables directly in function parameter lists.

### `closures` ✅

- **Prerequisites**: `functions`, `list-comprehensions`
- **Teaches**: First-class functions, lexical closures capturing mutable upvalues, returning functions from functions (factories and stateful helpers), higher-order comparator and predicate functions (`table.sort`), and passing inline `->` callbacks without parentheses.
- **Concept Exercise Idea**: *Pipeline Filter* (new story) -- compose stateful predicate, transform, and comparator closures and chain higher-order pipeline helpers.

## Branch 3: Scope, Modules, and Coroutines

This branch covers MoonScript's lexical scoping safeguards, module organization, and Lua's cooperative coroutines.

### `lexical-scope` ✅

- **Prerequisites**: `functions`
- **Teaches**: MoonScript's local-by-default rule and the outer-variable reassignment gotcha, explicit `local` declarations (`local x`, `local *`, `local ^`) for deliberate shadowing and mutual recursion, the `using` clause (`(x using nil) ->`, `(x using allowed) ->`) to prevent accidental upvalue mutation, standalone `do ...` block expressions, and `export` (alongside Lua 5.5's reserved `global` keyword and why returning module tables is preferred over globals).
- **Concept Exercise Idea**: *Scope Guard* (new story) -- isolate state from outer-scope shadowing hazards using `local`, `using` clauses, mutually recursive local helpers, and `do` block expressions.

### `modules-and-imports` ✅

- **Prerequisites**: `lexical-scope`, `key-value-tables`
- **Teaches**: Loading and `package.loaded` caching with `require`, MoonScript module return patterns, `import a, b from mod` (including MoonScript 0.7+ flexible multi-line `import` lists), and bound method imports (`import \method from obj`).
- **Concept Exercise Idea**: *Unit Registry* (new story) -- organize a multi-helper conversion module and selectively import functions and bound methods using `require` and `import ... from`.

### `coroutines` ✅

- **Prerequisites**: `iterators`, `closures`
- **Teaches**: Cooperative multitasking and demand-driven generators with `coroutine.create`, `coroutine.resume`, `coroutine.yield`, `coroutine.wrap` (integrating directly with `for ... in`), `coroutine.status`, `coroutine.isyieldable`, and `coroutine.close`.
- **Concept Exercise Idea**: *Take-a-Number* (existing story: `take-a-number`, adapted for coroutines) -- build a stateful ticket-dispenser state machine and lazy sequence generator using `coroutine.create`, `yield`, `resume`, and `wrap`.

## Branch 4: Object-Oriented MoonScript and Metatables

This branch introduces MoonScript's class system, `with` blocks, inheritance, operator metamethods, and raw Lua metatables.

### `classes` ✅

- **Prerequisites**: `destructuring`
- **Teaches**: `class Name`, calling a class directly to instantiate without a `new` keyword (`Name(args)` / `Name!`), the `new` constructor with `@param` auto-assignment and MoonScript 0.7+ `({x: @x, y: @y}) =>` parameter destructuring, `@` (`self`) instance fields, `=>` fat-arrow methods and `\` method calls, `@@` (`self.__class` and `@@prop`), bound method stubs (`cb = obj\method`), and `local` private class-scoped state inside `class` bodies.
- **Concept Exercise Idea**: *Elon's Toys* (existing story: `elons-toys`) -- model remote-controlled cars with constructor auto-assignment, encapsulated state, `=>` methods, and bound method callbacks.

### `with-statement` ✅

- **Prerequisites**: `classes`
- **Teaches**: `with expr` blocks on plain tables and class instances, implicit receiver `.field` access and `\method!` calls, inline variable binding (`with item = Builder!`), and `with` returning its target expression for fluent configuration.
- **Concept Exercise Idea**: *Request Builder* (new story) -- configure nested option tables and chain builder method calls concisely using `with` blocks.

### `inheritance` ✅

- **Prerequisites**: `classes`
- **Teaches**: Subclassing with `extends`, `super` (`super!` and `super(args)` for overridden methods, `super\other_method!` for sibling parent methods, `super.prop`), the `__inherited` base-class hook, class-level shared properties vs per-instance fields, and anonymous `class` expressions.
- **Concept Exercise Idea**: *Handler Hierarchy* (new story) -- extend base request/task handlers using `extends` and `super`, and auto-register subclasses via `__inherited`.

### `class-metamethods` ✅

- **Prerequisites**: `classes`
- **Teaches**: Defining Lua metamethods directly inside a MoonScript `class`: string conversion (`__tostring`), custom equality and ordering (`__eq`, `__lt`, `__le`), arithmetic operator overloading (`__add`, `__sub`, `__mul`, `__div`, `__unm`), and callable instances (`__call`).
- **Concept Exercise Idea**: *Currency Value* (new story) -- implement an immutable currency amount class supporting `+`, `-`, `*`, `==`, `<`, `tostring`, and callable conversion via `__call`.

### `metatables` ✅

- **Prerequisites**: `class-metamethods`, `inheritance`
- **Teaches**: Raw Lua metatable mechanics on tables: `setmetatable`, `getmetatable`, `__index` (fallback table vs dynamic lookup function), `__newindex` (intercepting writes and read-only proxy tables), `rawget`, `rawset`, `rawequal`, and how MoonScript compiles classes into metatables under the hood.
- **Concept Exercise Idea**: *Read-Only Schema* (new story) -- implement default-valued tables, write-validated records, and read-only proxy wrappers using `setmetatable`, `__index`, `__newindex`, `rawget`, and `rawset`.

## Branch 5: Text, Unicode, Formatting, and Parsing

This branch covers UTF-8 Unicode handling, formatted strings, Lua's built-in pattern matcher, and declarative grammar parsing with the `re` module.

### `utf8-strings` ✅

- **Prerequisites**: `strings`, `loops`
- **Teaches**: Byte strings vs UTF-8 codepoints (why `#str`, `string.sub`, and `string.reverse` operate on raw bytes), and Lua 5.5's `utf8` library (`utf8.len`, `utf8.codes`, `utf8.codepoint`, `utf8.char`, `utf8.charpattern`, and Lua 5.5's two-value `utf8.offset` returning start and final byte positions).
- **Concept Exercise Idea**: *Unicode Inspector* (new story) -- count codepoints, slice multi-byte UTF-8 text safely with `utf8.offset`, and transform characters using `utf8.codes` and `utf8.char`.

### `string-formatting` ✅

- **Prerequisites**: `strings`, `numbers`
- **Teaches**: `string.format` (`%s`, `%d`, `%i`, `%x`/`%02X`, `%o`, `%.2f`, `%e`, `%q`, width, zero-padding, and left-alignment flags), `tostring`, and `tonumber(str, base)` for base-2 through base-36 parsing.
- **Concept Exercise Idea**: *Logs, Logs, Logs!* (existing story: `logs-logs-logs`, adapted for `string.format` and `tonumber`) -- parse numeric and hexadecimal severity codes and format aligned diagnostic log entries.

### `lua-patterns` ✅

- **Prerequisites**: `strings`, `loops`, `key-value-tables`
- **Teaches**: `string.find`, `string.match`, `string.gmatch`, `string.gsub` (with string, table, and function replacements), character classes (`%a`, `%d`, `%s`, `%w`, `%p`, uppercase complements, `[set]`), quantifiers (`*`, `+`, `-` non-greedy, `?`), anchors (`^`, `$`), captures and position captures `()`, `%bxy` balanced delimiters, `%f[set]` frontier patterns, and key differences from PCRE regular expressions.
- **Concept Exercise Idea**: *Parsing Log Files* (existing story: `parsing-log-files`) -- validate record prefixes, extract fields, match balanced bracket tags, and redact tokens using Lua patterns.

### `re-parsing` ✅

- **Prerequisites**: `lua-patterns`, `modules-and-imports`
- **Teaches**: The bundled `re` module (`require 're'`) for Parsing Expression Grammars written as text: `re.match`, `re.find`, `re.gsub`, and `re.compile`, the pattern syntax (literals, `[sets]`, `.`, `*`/`+`/`?`/`^n`/`^+n`/`^-n` repetition, ordered choice `/`, predicates `&` and `!`, named rules and `<name>` references), captures (`{ }`, `{: :}`, `{~ ~}`, `->` with a string, table, or function, `=>`, `>>`), definitions tables for passing in functions and named patterns, and how PEG semantics differ from Lua patterns (ordered choice, no backtracking into a completed choice, recursion for nested structures).
- **Concept Exercise Idea**: *Regular Chatbot* (existing story: `regular-chatbot`, adapted for `re`) -- check a command prefix, strip encrypted emoji with `re.gsub`, validate a fixed phone-number format, collect domain names, capture a greeting name, split simple CSV into a list capture, total a duration with a definitions table, and check nested brackets with a recursive grammar.
  `re` has no ignore-case flag, so the case-insensitive command check needs an idiom such as `[Cc][Hh]...` or lower-casing the input first.

## Branch 6: Ecosystem and Standard Utilities

This branch covers MoonScript's built-in utility module and the core LuaRocks libraries bundled with the MoonScript test environment.

### `date-and-time` ✅

- **Prerequisites**: `string-formatting`, `modules-and-imports`
- **Teaches**: `os.time`, `os.date` (`*t` and UTC `!*t` date tables, format specifiers, date-table normalization and `isdst` DST caveats), `os.difftime`, and timezone-aware parsing and formatting with bundled `lua-tz` (`require 'tz'`).
- **Concept Exercise Idea**: *Booking Up for Beauty* (existing story: `booking-up-for-beauty`) -- parse appointment timestamps, compute date offsets, and format UTC and timezone-aware confirmations with `os.time`, `os.date`, and `tz`.

### `moon-utilities` ✅

- **Prerequisites**: `modules-and-imports`, `metatables`
- **Teaches**: MoonScript's built-in `moon` helper module (`require 'moon'`): value inspection (`p`), MoonScript class and instance introspection (`moon.type`, MoonScript 0.6+ `is_instance_of`), table helpers (`fold`, `copy`, `defaultbl`, `extend`), and mixin/method composition (`mixin`, `mixin_object`, `mixin_table`, `bind_methods`).
- **Concept Exercise Idea**: *Trait Composer* (new story) -- inspect class hierarchies with `moon.type` and `is_instance_of`, group records with `defaultbl` and `fold`, and compose reusable traits across classes and objects with `mixin` and `bind_methods`.

### `penlight` ✅

- **Prerequisites**: `modules-and-imports`, `list-comprehensions`, `classes`
- **Teaches**: Bundled Penlight collection and table utilities: `pl.List` (slicing, `map`, `filter`, `reduce`, `join`, `contains`), `pl.Set` (membership, union `+`, intersection `*`, difference `-`, subset `<`), and `pl.tablex` (`deepcopy`, `deepcompare`, `merge`, `index_map`, `keys`, `values`).
- **Concept Exercise Idea**: *Tag Catalog* (new story) -- manipulate ordered item lists with `pl.List`, compute tag set algebra with `pl.Set`, and diff or merge nested metadata tables with `pl.tablex`.

## Potential Future Concepts

- `files-and-paths` / `file-io`: Standard Lua `io` (`io.open`, `lines`, `read`, `write`, `close`) paired with bundled `LuaFileSystem` (`lfs.dir`, `lfs.attributes`, `lfs.mkdir`).
- `dynamic-compilation-and-env`: Lexical environments (`_ENV`), `load`, `moon.run_with_scope`, runtime MoonScript compilation via `moonscript.base` (`to_lua`, `loadstring`), and `moonc --transform` AST transforms.
- `weak-tables-and-gc`: Weak/ephemeron tables via `__mode` (`'k'`, `'v'`, `'kv'`) for caches and memoization, `__gc` finalizers, and `collectgarbage`.
- `testing-with-busted`: Writing `busted` test suites (`describe`, `it`, `pending`, `before_each`, `luassert` matchers `assert.are.same`, `assert.has.errors`, spies, and stubs).

- `lpeg-patterns`
  - **Prerequisites**: `re-parsing`
  - **Teaches**: Matching with bundled `lpeg` and no captures: primitives (`P` for strings, counts, and booleans, `S`, `R`, `B`), combinators (`*` sequence, `+` ordered choice, `-` difference, `^` repetition including `^-n`, `#` and `-patt` predicates), operator precedence pitfalls, `lpeg.match` (including the init position and its return of the end position), `lpeg.locale`, `lpeg.type`, and how each `re` construct maps to its `lpeg` function.
  - **Concept Exercise Idea**: *Token Checker* (new story) -- validate identifiers, numbers, and delimited tokens with `lpeg` primitives and combinators, anchoring with `* -1` and reporting match positions.

- `lpeg-captures`
  - **Prerequisites**: `lpeg-patterns`, `closures`
  - **Teaches**: Building values with `lpeg` captures (`C`, `Ct`, `Cg`, `Cc`, `Cp`, `Cs`, `Cf`, and `/` with a function, table, or string), and recursive grammars (`lpeg.V` and grammar tables) that fold results into nested tables.
  - **Concept Exercise Idea**: *Expression Parser* (new story) -- parse structured query filters and parenthesized expressions into AST tables using `lpeg` captures and recursive grammars.

- `binary-packing`
  - **Prerequisites**: `string-formatting`, `sequences`
  - **Teaches**: Binary data serialization with `string.pack`, `string.unpack` (including threading the returned next-read byte index), and `string.packsize` (endianness `<`/`>`, fixed-width signed/unsigned integers, IEEE floats, fixed-length strings `cN`, and length-prefixed strings `sN`).
  - **Concept Exercise Idea**: *Packet Codec* (new story) -- encode and decode binary message headers and length-prefixed payloads using `string.pack`, `string.unpack`, and `string.packsize`.

- `json`
  - **Prerequisites**: `error-handling`, `modules-and-imports`, `metatables`
  - **Teaches**: JSON serialization and parsing with bundled `dkjson` (`dkjson.encode`, `dkjson.decode`), resolving Lua's empty sequence vs empty object ambiguity (`__jsontype` metatable field), handling JSON `null` (`dkjson.null`), deterministic formatting (`indent`, `keyorder`), and inspecting decode errors (`obj, pos, err`).
  - **Concept Exercise Idea**: *Webhook Payload* (new story) -- decode JSON payloads with error handling, preserve `null` and empty arrays/objects via `__jsontype`, and emit ordered JSON responses with `dkjson`.

## Cleanup and Infrastructure Tasks

Before and after building out the concepts and concept exercises:

- [x] Confirm `exercism/moonscript-test-runner` runs MoonScript 0.8.0 on Lua 5.5 to match CI.
- [ ] Update `.github/workflows/pr.yml` so changed `.moon` files under `exercises/concept/<slug>/` also trigger `bin/verify-exercises` on pull requests (`bin/verify-exercises` itself already checks `exercises/{concept,practice}`).
- [ ] Update `docs/track_topics/track-structure.md` and `STYLE.md` to document the `docs/learning-path-development/` directory, concept exercise layout, active-`it` test rule for concept exercises, and learning-path `snake_case` / `SCREAMING_SNAKE_CASE` / `PascalCase` naming convention.
- [ ] Update Lua reference manual links across track documentation from Lua 5.4 to Lua 5.5 where appropriate.
- [ ] Compare the completed concepts against the official MoonScript Language Guide and Lua 5.5 Reference Manual to verify completeness.
- [ ] Apply the idiomatic `.meta/example.moon` updates planned in [PRACTICE_EXERCISE_UPGRADES.md][practice-upgrades] so zero- and thin-coverage concepts are demonstrated in difficulty <= 6 practice exercises.
- [ ] Scan practice exercises to determine which concepts they practice, and populate `practices` and `prerequisites` in `config.json`:
  - `practices` exercises should generally be difficulty 6 or less.
  - Keep each exercise's `practices` array under 10 items (most relevant concepts only).
  - Minimize unnecessary duplication across exercises.
- [ ] Review existing `.docs/instructions.append.md` files (`complex-numbers`, `flatten-array`, `gigasecond`, `markdown`, `meetup`, `series`) to check whether any are superseded by concept documentation.
- [ ] Flip `"concept_exercises": true` in `config.json` and update any track docs stating the track does not yet have a learning path.

[practice-upgrades]: ./PRACTICE_EXERCISE_UPGRADES.md
