# Idiomatic Practice Exercise Upgrades Plan

This document plans future updates to existing `exercises/practice/<slug>/.meta/example.moon` reference solutions so that every concept (and key sub-feature) in [LEARNING_PATH_ROADMAP.md][roadmap] is authentically demonstrated in difficulty <= 6 practice exercises.

## Scope and Guardrails

- **Touch only `.meta/example.moon`**: Do not modify `*_spec.moon`, `.meta/generator.tmpl`, or student stubs, which avoids triggering unnecessary test re-runs of published student solutions on Exercism.
- **Target difficulty <= 6**: Exercism `practices` links on concept exercises should generally point to practice exercises of difficulty 6 or lower.
- **Idiomatic fit over forced usage**: Only introduce a language feature or library where it simplifies or clarifies the solution in keeping with [STYLE.md][style].
- **Naming consistency**: Follow the learning-path convention (`snake_case` for variables, functions, and methods unless the existing test suite calls `camelCase` exports, `SCREAMING_SNAKE_CASE` for constants, and `PascalCase` for classes).
- **Verification**: After updating each exercise, run `bin/verify-exercises <slug>` (and `BONUS_TESTS=true bin/verify-exercises <slug>` where bonus tests exist) to confirm all tests pass.

## Coverage Gaps Summary

An audit of the 126 active `.meta/example.moon` files against the 30 roadmap concepts identified four tiers of gaps at difficulty <= 6:

1. **Zero coverage (0 exercises)**: `metatables`.
2. **Above difficulty threshold only (0 exercises at difficulty <= 6)**: `inheritance` (currently only `react` at difficulty 8).
3. **Thin coverage (1--2 exercises at difficulty <= 6)**: `with-statement` (1), `re-parsing` (1, `wordy`), `lpeg-patterns` (0), `lpeg-captures` (0), `iterators` (1 custom iterator), `coroutines` (2, `coroutine.wrap` only), and `utf8-strings` (2, neither using `utf8.offset` or `utf8.len`).
4. **Sub-feature gaps inside otherwise-practiced concepts**:
   - `destructuring`: 0 exercises use MoonScript 0.7+ function parameter destructuring.
   - `moon-utilities`: all 6 difficulty <= 6 exercises only import `fold` (0 use `defaultbl`, `copy`, `extend`, `mixin`, `moon.type`, or `is_instance_of`).
   - `penlight`: all 5 difficulty <= 6 exercises only use `pl.List` (0 use `pl.Set` or `pl.tablex`).
   - `lexical-scope`: 0 exercises use `using` clauses or standalone `do` block expressions.
   - `error-handling`: 0 exercises use `pcall` or `xpcall`.

## Planned `.meta/example.moon` Upgrades

### 1. `metatables`

Currently practiced in **0** exercises.

- **`word-count`** (difficulty 4): Initialize the word counter with `setmetatable {}, __index: -> 0` so each word tally becomes `result[w] += 1` without `(result[w] or 0) + 1` boilerplate.
- **`relative-distance`** (difficulty 5): Use `setmetatable` with an auto-vivifying `__index` function and `rawset` when building the parent lookup graph in `buildTree`.

### 2. `inheritance`

Currently practiced in **0** exercises at difficulty <= 6 (only `react` at difficulty 8).

- **`split-second-stopwatch`** (difficulty 4): Refactor the string-flagged `@_state` conditionals across `start`, `stop`, `lap`, `reset`, and `advanceTime` into the classic OOP State pattern -- a base `StopwatchState` class with default invalid-transition errors and `ReadyState`, `RunningState`, and `StoppedState` subclasses using `extends` and `super`.

### 3. `with-statement`

Currently practiced in **1** exercise (`swift-scheduling`, difficulty 5).

- **`dnd-character`** (difficulty 3): Construct the character table in `character` using a `with` block that populates the six ability scores, computes `.hitpoints = 10 + modifier .constitution`, and implicitly returns the table.
- **`tournament`** (difficulty 5): Use `with Tournament!` in `tally` to record parsed match lines and return `\standings!`.

### 4. `re-parsing`, `lpeg-patterns`, and `lpeg-captures`

`re-parsing` is currently practiced in **1** exercise at difficulty <= 6 (`wordy`, difficulty 6).
`lpeg-patterns` and `lpeg-captures` are each currently practiced in **0** exercises at difficulty <= 6 (`sgf-parsing` uses core `lpeg` but is above the threshold).

- **`phone-number`** (difficulty 3, `lpeg-patterns`): Replace the `gsub` and length checks that validate the NANP shape with `lpeg` primitives and combinators (`P`, `S`, `R`, `^`, `-`) matched against the whole input (`* -1`), with no captures.
- **`matching-brackets`** (difficulty 5, `lpeg-captures`): Replace the manual character stack loop with a recursive `lpeg` grammar (`lpeg.P`, `lpeg.V`, `lpeg.S`) that matches arbitrarily nested `[]`, `{}`, and `()` pairs across the entire input (`* -1`).
- **`run-length-encoding`** (difficulty 4) or **`markdown`** (difficulty 3), both `lpeg-captures`: Use `lpeg` pattern captures (`C`, `Ct`, `/`) for tokenizing runs or inline emphasis tags so core `lpeg` combinators are demonstrated at difficulty 3--4 alongside `wordy`'s `re` grammar.

### 5. `iterators`

Currently practiced via a custom iterator in **1** exercise (`series`, difficulty 4).

- **`prime-factors`** (difficulty 3): Extract factor generation into a custom stateful iterator function consumed by `for factor in factor_iter number` (or a list comprehension).
- **`collatz-conjecture`** (difficulty 3) or **`pascals-triangle`** (difficulty 4): Implement a stateless or closure-backed row/step iterator consumed with `for ... in` to give learners both stateless and stateful iterator examples at difficulty 3--4.

### 6. `coroutines`

Currently practiced in **2** exercises (`nth-prime`, difficulty 4; `rail-fence-cipher`, difficulty 6), both using `coroutine.wrap` only.

- **`flatten-array`** (difficulty 4): Yield non-`"null"` leaf values recursively from a coroutine using `coroutine.create`, `coroutine.resume`, `coroutine.yield`, and `coroutine.status` so explicit coroutine lifecycle management is demonstrated alongside `coroutine.wrap`.
- **`binary-search-tree`** (difficulty 5): Implement in-order tree traversal in `sorted` via a recursive `coroutine.wrap` generator (`[v for v in @each!]`).

### 7. `utf8-strings`

Currently practiced in **2** exercises (`reverse-string`, difficulty 3; `micro-blog`, difficulty 3), neither using `utf8.offset` or `utf8.len`.

- **`micro-blog`** (difficulty 3): Replace unpacking every codepoint of the entire input string (`{ utf8.codepoint str, 1, #str }`) with `utf8.offset(str, size + 1)` and `string.sub`, demonstrating constant-memory UTF-8 truncation with `utf8.offset`.

### 8. Sub-Feature Upgrades

- **`destructuring` (MoonScript 0.7+ parameter destructuring)**:
  - **`robot-simulator`** (difficulty 4): Replace `new: (params) =>` field assignments with `new: ({x: @_x, y: @_y, direction: @_dir}) =>`.
  - **`grade-school`** (difficulty 4): Replace `add: (student) =>` + `{name, grade} = student` with `add: ({name, grade}) =>`.
- **`moon-utilities` (beyond `fold`)**:
  - **`tournament`** (difficulty 5): Use `defaultbl` from `require 'moon'` for `@teams` auto-initialization instead of manual `or Team name` checks and reassignments.
  - **`split-second-stopwatch`** (difficulty 4) or **`custom-set`** (difficulty 5): Use `is_instance_of` / `moon.type` or `mixin` where type verification or shared trait methods fit cleanly.
- **`penlight` (`pl.Set` and `pl.tablex`)**:
  - **`pangram`** (difficulty 2): Use `Set = require 'pl.Set'` to collect lowercase ASCII letters and check set cardinality / subset inclusion.
  - **`anagram`** (difficulty 3) or **`sublist`** (difficulty 4): Use `pl.tablex` (`count_map`, `deepcompare`, or `sub`) for concise structural table comparison.
- **`lexical-scope` (`using` and `do`)**:
  - **`luhn`** (difficulty 4) or **`isbn-verifier`** (difficulty 4): Annotate pure inner helper functions with `using nil` to demonstrate preventing accidental outer-variable shadowing, and use a `do` block expression where an isolated intermediate computation clarifies scope.
- **`error-handling` (`pcall`)**:
  - **`wordy`** (difficulty 6) or **`forth`** (difficulty 8) / **`isbn-verifier`** (difficulty 4): Use `pcall` only if wrapping a fallible internal parser step genuinely simplifies error normalization; otherwise keep `pcall` focused in the `error-handling` concept exercise (*Calculator Conundrum*), since `problem-specifications` tests generally assert uncaught errors raised by student code.

## Execution Checklist

When implementing these upgrades later:

- [ ] Upgrade `metatables` examples (`word-count`, `relative-distance`) and run `bin/verify-exercises`.
- [ ] Upgrade `inheritance` example (`split-second-stopwatch`) and run `bin/verify-exercises`.
- [ ] Upgrade `with-statement` examples (`dnd-character`, `tournament`) and run `bin/verify-exercises`.
- [ ] Upgrade `lpeg-patterns` and `lpeg-captures` examples (`phone-number`, `matching-brackets`, plus `run-length-encoding` or `markdown`) and run `bin/verify-exercises`; `wordy` already covers `re-parsing`.
- [ ] Upgrade `iterators` and `coroutines` examples (`prime-factors`, `collatz-conjecture` or `pascals-triangle`, `flatten-array`, `binary-search-tree`) and run `bin/verify-exercises`.
- [ ] Upgrade `utf8-strings` example (`micro-blog`) and run `bin/verify-exercises`.
- [ ] Upgrade sub-feature examples (`robot-simulator`, `grade-school`, `pangram`, `anagram` or `sublist`, `luhn` or `isbn-verifier`) and run `bin/verify-exercises`.
- [ ] Record the resulting `practices` mappings in `config.json` once the corresponding concepts and concept exercises exist.

[roadmap]: ./LEARNING_PATH_ROADMAP.md
[style]: ../../STYLE.md
