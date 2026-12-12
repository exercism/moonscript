# Idiomatic Practice Exercise Upgrades Plan

This document plans future updates to existing `exercises/practice/<slug>/.meta/example.moon` reference solutions so that more concepts (and key sub-features) in [LEARNING_PATH_ROADMAP.md][roadmap] are authentically demonstrated in difficulty <= 6 practice exercises.

## Scope and Guardrails

- **Touch only `.meta/example.moon`**: Do not modify `*_spec.moon`, `.meta/generator.tmpl`, or student stubs, which avoids triggering unnecessary test re-runs of published student solutions on Exercism.
- **Target difficulty <= 6**: A practice exercise that lists a concept in `practices` should generally be difficulty 6 or lower.
- **Idiomatic fit over forced usage**: Only introduce a language feature or library where it simplifies or clarifies the solution in keeping with [STYLE.md][style].
- **Naming consistency**: Follow the learning-path convention (`snake_case` for variables, functions, and methods unless the existing test suite calls `camelCase` exports, `SCREAMING_SNAKE_CASE` for constants, and `PascalCase` for classes).
- **Verification**: After updating each exercise, run `bin/verify-exercises <slug>` (and `BONUS_TESTS=true bin/verify-exercises <slug>` where bonus tests exist) to confirm all tests pass.

## Coverage Gaps Summary

An audit of the 126 active `.meta/example.moon` files against the 30 roadmap concepts identified four tiers of gaps at difficulty <= 6:

1. **Zero coverage (0 exercises)**: `metatables`.
2. **Above difficulty threshold only (0 exercises at difficulty <= 6)**: `inheritance` (currently only `react` at difficulty 8).
3. **Thin coverage (1--2 exercises at difficulty <= 6)**: `with-statement` (1), `re-parsing` (1, `wordy`), `iterators` (1 custom iterator), `coroutines` (2, `coroutine.wrap` only), and `utf8-strings` (2, neither using `utf8.offset` or `utf8.len`).
4. **Sub-feature gaps inside otherwise-practiced concepts**:
   - `destructuring`: 0 exercises use MoonScript 0.7+ function parameter destructuring.
   - `moon-utilities`: all 6 difficulty <= 6 exercises only import `fold` (0 use `defaultbl`, `copy`, `extend`, `mixin`, `moon.type`, or `is_instance_of`).
   - `penlight`: all 5 difficulty <= 6 exercises only use `pl.List` (0 use `pl.Set` or `pl.tablex`).
   - `lexical-scope`: 0 exercises use `using` clauses or standalone `do` block expressions.
   - `error-handling`: 0 exercises use `pcall` or `xpcall` (no upgrade is planned, see below).

## Planned `.meta/example.moon` Upgrades

### 1. `metatables`

Currently practiced in **0** exercises.

- **`word-count`** (difficulty 4): Initialize the word counter with `setmetatable {}, __index: -> 0` so each word tally becomes `result[w] += 1` without `(result[w] or 0) + 1` boilerplate.
  Return `setmetatable result, nil`, so that callers do not get `0` for a missing word.

### 2. `inheritance`

Currently practiced in **0** exercises at difficulty <= 6 (only `react` at difficulty 8).

- **`split-second-stopwatch`** (difficulty 4): Refactor the string-flagged `@_state` conditionals across `start`, `stop`, `lap`, `reset`, and `advanceTime` into the classic OOP State pattern -- a base `StopwatchState` class with default invalid-transition errors and `ReadyState`, `RunningState`, and `StoppedState` subclasses using `extends` and `super`.
  This adds a lot of structure for a few string checks, so keep it only if `super` has a natural use in the result.

### 3. `with-statement`

Currently practiced in **1** exercise (`swift-scheduling`, difficulty 5).

- **`dnd-character`** (difficulty 3): Construct the character table in `character` using a `with` block that populates the six ability scores, computes `.hitpoints = 10 + modifier .constitution`, and implicitly returns the table.
- **`tournament`** (difficulty 5): Use `with Tournament!` in `tally` to record parsed match lines and return `\standings!`.

### 4. `re-parsing`

Currently practiced in **1** exercise at difficulty <= 6 (`wordy`, difficulty 6), which already demonstrates a `re` grammar.
No upgrade is needed.

The `lpeg-patterns` and `lpeg-captures` concepts are deferred to Potential Future Concepts in the roadmap.
If they are added, candidate upgrades are `bob` (difficulty 3, predicates and ordered choice), `matching-brackets` (difficulty 5, recursive grammar), and `run-length-encoding` (difficulty 4) or `markdown` (difficulty 3, captures).

### 5. `iterators`

Currently practiced via a custom iterator in **1** exercise (`series`, difficulty 4).

- **`prime-factors`** (difficulty 3): Extract factor generation into a custom stateful iterator function consumed by `for factor in factor_iter number` (or a list comprehension).
- **`collatz-conjecture`** (difficulty 3): Count steps with a stateless iterator, where the next value is computed from the previous one, so that learners see both stateless and stateful iterators at difficulty 3.

### 6. `coroutines`

Currently practiced in **2** exercises (`nth-prime`, difficulty 4; `rail-fence-cipher`, difficulty 6), both using `coroutine.wrap` only.

- **`flatten-array`** (difficulty 4): Yield non-`"null"` leaf values recursively from a coroutine using `coroutine.create`, `coroutine.resume`, `coroutine.yield`, and `coroutine.status` so explicit coroutine lifecycle management is demonstrated alongside `coroutine.wrap`.
- **`binary-search-tree`** (difficulty 5): Implement in-order tree traversal in `sorted` via a recursive `coroutine.wrap` generator (`[v for v in @each!]`).

### 7. `utf8-strings`

Currently practiced in **2** exercises (`reverse-string`, difficulty 3; `micro-blog`, difficulty 3), neither using `utf8.offset` or `utf8.len`.

- **`micro-blog`** (difficulty 3): Replace unpacking every codepoint of the entire input string (`{ utf8.codepoint str, 1, #str }`) with `utf8.offset(str, size + 1)` and `string.sub`, demonstrating constant-memory UTF-8 truncation with `utf8.offset`.
  `utf8.offset` returns `nil` when the string has fewer than `size` characters, so return the whole string in that case.

### 8. Sub-Feature Upgrades

- **`destructuring` (MoonScript 0.7+ parameter destructuring)**:
  - **`robot-simulator`** (difficulty 4): Replace `new: (params) =>` field assignments with `new: ({x: @_x, y: @_y, direction: @_dir}) =>`.
  - **`grade-school`** (difficulty 4): Replace `add: (student) =>` + `{name, grade} = student` with `add: ({name, grade}) =>`.
- **`moon-utilities` (beyond `fold`)**:
  - **`tournament`** (difficulty 5): Use `defaultbl` from `require 'moon'` for `@teams` auto-initialization instead of manual `or Team name` checks and reassignments.
    The default function receives the table and then the key.
  - `is_instance_of`, `moon.type`, and `mixin` have no natural fit here, so leave them to the `moon-utilities` concept exercise (*Trait Composer*).
- **`penlight` (`pl.Set` and `pl.tablex`)**:
  - **`protein-translation`** (difficulty 3): Hold the stop codons in a `pl.Set` and test membership with `STOP_CODONS[codon]`.
  - **`sublist`** (difficulty 4): Compare `tablex.sub` slices with `tablex.deepcompare`.
  - **`anagram`** (difficulty 3), as an alternative: Compare `tablex.count_map` results with `tablex.deepcompare`.
    `count_map` takes a table, so first split each word into a list of characters.
- **`lexical-scope` (`using` and `do`)**:
  - **`luhn`** (difficulty 4): Build the `doubled` lookup table inside a `do` block expression, so that any intermediate values stay local to it.
  - **`luhn`** or **`isbn-verifier`** (difficulty 4): Declare `is_valid` as `(input using nil) ->`, so that no assignment in its body can overwrite an outer variable.
    An assignment to an outer name creates a new local that shadows it.
- **`error-handling` (`pcall`)**:
  - No upgrade is planned.
    The `problem-specifications` tests generally expect errors to be raised to the caller, `grains` already practices `error-handling`, and `pcall` is covered by the concept exercise (*Calculator Conundrum*).

## Execution Checklist

When implementing these upgrades later:

- [ ] Upgrade `metatables` example (`word-count`) and run `bin/verify-exercises`.
- [ ] Upgrade `inheritance` example (`split-second-stopwatch`) and run `bin/verify-exercises`.
- [ ] Upgrade `with-statement` examples (`dnd-character`, `tournament`) and run `bin/verify-exercises`.
- [ ] Upgrade `iterators` and `coroutines` examples (`prime-factors`, `collatz-conjecture`, `flatten-array`, `binary-search-tree`) and run `bin/verify-exercises`.
- [ ] Upgrade `utf8-strings` example (`micro-blog`) and run `bin/verify-exercises`.
- [ ] Upgrade sub-feature examples (`robot-simulator`, `grade-school`, `tournament`, `protein-translation`, `sublist` or `anagram`, `luhn` or `isbn-verifier`) and run `bin/verify-exercises`.
- [ ] Record the resulting `practices` mappings in `config.json`.

[roadmap]: ./LEARNING_PATH_ROADMAP.md
[style]: ../../STYLE.md
