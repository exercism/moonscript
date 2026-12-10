---
name: review-concept-exercise
description: >-
  Perform a code review of an Exercism MoonScript track concept exercise
  (exercises/concept/<slug>/) across four areas: instructions and hints
  documentation, stub interface, test completeness, and exemplar idiomaticity.
  Strictly read-only: runs read-only validation checks and reports findings
  with concrete suggested edits without modifying files. Use when asked for a
  code review, or to review, audit, or critique a concept exercise (given
  either an exercise slug or a concept slug).
---

# Review Concept Exercise

Review a MoonScript track concept exercise (`exercises/concept/<slug>/`) for documentation quality, stub interface accuracy, test completeness, and idiomatic MoonScript 0.8.0 / Lua 5.5 exemplar code.

**This is a strictly read-only skill.**
Do not create, edit, or delete any repository files.
Only read files, run read-only validation commands (`bin/verify-exercises`, `bin/configlet lint`), and report your findings.

## Workflow

### 1. Identify the Exercise and Its Concept Context

1. Determine the target `<exercise-slug>` from the user's input (and derive `<snake_slug>` by replacing `-` with `_`):
   - If the user provides a path or slug that matches `exercises/concept/<slug>/`, use `<slug>` as `<exercise-slug>`.
   - If the user provides a concept slug instead (matching `concepts/<slug>/` or `config.json`'s `.exercises.concept[].concepts`), look up the corresponding exercise in `config.json` under `.exercises.concept` whose `concepts` array includes that concept slug (if multiple exercises match, ask the user which one to review).
   - If the user says something contextual such as "review this", infer `<exercise-slug>` from the exercise or concept most recently created or discussed in the conversation (for example, via `add-concept-exercise`).
   - Only ask the user to clarify if no exercise or concept can be identified from input or context.
2. Read `config.json` in the repository root under `.exercises.concept` to find `<exercise-slug>` and its associated `concepts` array, `prerequisites`, and `status`.
3. Read `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` to trace the concept's **Prerequisites**, **Teaches** list, and **Concept Exercise Idea**.
4. Read `concepts/<concept-slug>/introduction.md` (and `concepts/<prereq>/introduction.md` when needed) to establish exactly what the learner knows before starting the exercise.
5. Read [docs/track_topics/moonscript-conventions.md](../../../docs/track_topics/moonscript-conventions.md), [STYLE.md](../../../STYLE.md), [AGENTS.md](../../../AGENTS.md), and the **Learner Workflow and Persona** section of [review-concept-docs](../review-concept-docs/SKILL.md) so the documentation review adopts the same junior-developer persona.

### 2. Read All Exercise Files

Read the following files under `exercises/concept/<exercise-slug>/`:

1. `.docs/instructions.md`
2. `.docs/hints.md` (if present)
3. `.docs/introduction.md` and `.docs/introduction.md.tpl` (confirm `.docs/introduction.md.tpl` only contains `# Introduction` and `%{concept:<concept-slug>}` without extra/duplicate content, and `.docs/introduction.md` is in sync with `concepts/<concept-slug>/introduction.md`)
4. `.meta/design.md` (if present)
5. `.meta/config.json`
6. `<snake_slug>.moon` (the student stub)
7. `<snake_slug>_spec.moon` (the test suite)
8. `.meta/exemplar.moon` (the reference solution)
9. Confirm `.busted` exists and matches `exercises/practice/hello-world/.busted`.

### 3. Run Read-Only Validation Checks

Run the track's read-only validation commands from the repository root and record their exact output:

1. Run `bin/verify-exercises <exercise-slug>` to verify `.meta/config.json` and that `.meta/exemplar.moon` passes all tests in `<snake_slug>_spec.moon` (if `busted` or the `moonscript` runtime is unavailable locally, record the exact error without installing global dependencies).
2. If `bin/configlet` is present, run `bin/configlet lint` (or note if `bin/configlet` is not installed, without fetching or installing anything).

### 4. Evaluate Across the Four Review Areas

#### A. Document Review (`.docs/instructions.md`, `.docs/hints.md`, `.meta/design.md`, and Metadata)

Check `.docs/instructions.md` (adopting the junior-developer learner persona from [review-concept-docs](../review-concept-docs/SKILL.md)):

- **Learner level and readability**: Evaluate from the perspective of a junior developer who knows basic mainstream programming concepts, has no prior Lua or MoonScript background, and has only read `concepts/<concept-slug>/introduction.md` and its prerequisites.
  Flag abrupt transitions, unclear or dense sentences, jargon without context, or cognitive overload.
- **Task completeness and clarity**: Opens with a clear story followed by numbered tasks (`## 1. ...`, `## 2. ...`).
  Every task clearly specifies the exported function, constant, class, or method name(s), parameter names/types/order, return value, edge cases, and error behavior (if any), with short `moonscript` code examples (2-space indentation) where helpful.
- **Prerequisite alignment and language accuracy**: Uses only MoonScript syntax, Lua runtime rules, and library functions taught in `concepts/<concept-slug>/introduction.md` and its prerequisites in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, without assuming untaught concepts.
  Does not present track style conventions ([STYLE.md][style], [moonscript-conventions.md][moonscript-conventions]) as MoonScript language requirements -- check the [MoonScript Language Reference][moonscript-reference] when in doubt.
- **Markdown style ([AGENTS.md](../../../AGENTS.md))**:
  - Level-1 heading (`# ...`) and heading levels increase by at most 1.
  - Blank line before and after every heading and every list.
  - Ventilated prose (one sentence per line).
  - Reference-style markdown links (`[label][id]`) rather than inline links.

Check `.docs/hints.md`, `.meta/design.md`, and metadata:

- `.docs/hints.md` has a `## General` section and task sections mirroring `.docs/instructions.md` headings.
- Hints nudge learners toward MoonScript syntax, operators, and library functions without spoiling exact solution lines or copy-pasteable expressions.
- Links point to the official MoonScript Language Reference (`https://moonscript.org/reference/`), official Lua 5.5 Reference Manual (`https://www.lua.org/manual/5.5/manual.html`), bundled library docs, or track concept docs, using ventilated prose and reference-style links.
- Every learning objective in `.meta/design.md` is taught and/or practiced in the exercise, and no task requires topics listed under "Out of scope".
- `.meta/config.json` defines `authors`, `files.solution` (`["<snake_slug>.moon"]`), `files.test` (`["<snake_slug>_spec.moon"]`), `files.exemplar` (`[".meta/exemplar.moon"]`), and a one-sentence `blurb`, and matches `config.json`.
- `.docs/introduction.md.tpl` contains `# Introduction` and `%{concept:<concept-slug>}` without duplicated or out-of-sync prose, and `.docs/introduction.md` matches the generated output.

#### B. Stub File Review (`<snake_slug>.moon`)

- **Interface match**: Every exported function, class, constructor, or method expected by `<snake_slug>_spec.moon` (unless creating the export itself is an explicit beginner task) matches the exact identifier name, parameter names, parameter order, and default values in `.docs/instructions.md`.
- **Guiding comments only (no spoilers)**: Concise guiding `--` comments describe purpose and structure without spoiling exact solution lines, commented-out answer code, or copy-pasteable expressions.
- **No solution or `error 'Implement me'`**: Never contains working solution code, and does not raise placeholder `error 'Implement me'` errors.
- **Formatting and naming**: 2-space indentation, LF line endings, `snake_case` for variables/functions/methods, `SCREAMING_SNAKE_CASE` for constants, and `PascalCase` for classes.

#### C. Test Suite Review (`<snake_slug>_spec.moon`)

- **Boilerplate and structure**:
  - Requires `<snake_slug>` cleanly and confirms `.busted` is present.
  - Contains **no `pending` calls** (concept exercise tests must all use `it`).
  - Groups `it` tests inside nested `describe` blocks ordered and titled to match the numbered tasks in `.docs/instructions.md` (e.g., `describe '1. <Task Title>', ->`).
  - Uses appropriate `busted` assertions (`assert.are.equal`, `assert.are.same` for tables, `assert.is.near` for floats, `assert.has.errors (-> ...), 'exact message'` for errors).
- **Completeness**:
  - Every function/method/constant and every task in `.docs/instructions.md` has test coverage.
  - Every example shown in `.docs/instructions.md` is consistent with (and ideally covered by) the tests.
  - Boundary and edge cases (empty tables/strings, 1-based boundary indices, `0` and `""` truthiness cases, zero/negative numbers, missing keys/`nil`, etc.) and any documented error cases are tested.

#### D. Exemplar Review (`.meta/exemplar.moon`)

- **Idiomatic MoonScript 0.8.0 and Lua 5.5**:
  - Follows [STYLE.md](../../../STYLE.md) and [docs/track_topics/moonscript-conventions.md](../../../docs/track_topics/moonscript-conventions.md): implicit returns, `!` for zero-argument calls, omitted `()` on zero-argument `->` definitions, `*` instead of `ipairs` for sequence iteration, list/table comprehensions where clearer than imperative loops, `@` instead of `self` in methods, and `not next t` rather than `#t == 0` for general table emptiness.
  - Uses only standard Lua 5.5 / MoonScript libraries (or bundled test-runner libraries explicitly taught by the concept or its prerequisites).
  - Clear variable names (`snake_case` / `SCREAMING_SNAKE_CASE` / `PascalCase`), minimal complexity, no dead code or diagnostic `print` / `io.stderr\write` statements.
- **Pedagogical alignment**:
  - Models clean style for learners using the target concept and its prerequisites.
  - Avoids untaught MoonScript or Lua features from later concepts in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` unless already covered by prerequisites.
- **Formatting**: 2-space indentation and LF line endings.

### 5. Present the Review

Organize the report into these sections:

1. **Summary**: Overall readiness of the exercise and a quick count of findings by severity.
2. **Validation Checks**: Exact commands run and their pass/fail results (or note if `busted` / `bin/configlet` could not run).
3. **Instructions, Hints, Design, and Metadata**: Findings for `.docs/instructions.md`, `.docs/hints.md`, `.meta/design.md`, and `.meta/config.json`.
4. **Stub Interface (`<snake_slug>.moon`)**: Findings for signatures, comments, naming, and formatting.
5. **Test Completeness (`<snake_slug>_spec.moon`)**: Findings for coverage, edge/error cases, and `busted` structure.
6. **Exemplar Idiomaticity (`.meta/exemplar.moon`)**: Findings for MoonScript 0.8.0 / Lua 5.5 idioms, pedagogical alignment, and formatting.

Tag every finding with a severity level:

- **Must Fix**: Correctness bugs, failing tests, interface mismatches, missing task/edge-case coverage, `pending` tests in a concept exercise, working code or `error 'Implement me'` in the stub, or untaught concepts that block learners.
- **Suggestion**: Clarity improvements, more idiomatic MoonScript patterns, better hints, or stronger edge-case tests.
- **Nit**: Minor style, formatting, or ventilated-prose issues.

For every finding, include file path and line numbers, explain the issue clearly, and provide a concrete suggested edit or rewrite (without modifying any files).
If a section has no issues, state `No issues found.` explicitly.

[style]: ../../../STYLE.md
[moonscript-conventions]: ../../../docs/track_topics/moonscript-conventions.md
[moonscript-reference]: https://moonscript.org/reference/
