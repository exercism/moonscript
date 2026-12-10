---
name: review-concept-docs
description: >-
  Review Exercism MoonScript track concept documents (introduction.md and
  about.md) from the perspective of a junior developer with no prior Lua or
  MoonScript background who has completed prerequisite concepts in the learning
  path. Strictly read-only: reports confusing sections, untaught ideas, and
  hard-to-read sentences without editing files. Use when asked to review,
  critique, or audit concept docs for readability and prerequisite alignment.
---

# Review Concept Docs

Review a concept's documentation (`concepts/<slug>/introduction.md` and `concepts/<slug>/about.md`) from the perspective of a junior developer learning MoonScript.

**This is a strictly read-only skill.**
Do not create, edit, or delete any files, and do not run any commands that modify the repository.
Only read files and report your findings.

## Learner Workflow and Persona

Keep the Exercism learner's workflow in mind throughout the review:

1. The learner has completed all prerequisite concepts in the learning path graph.
2. The learner reads `concepts/<slug>/introduction.md` before and during the Concept Exercise.
3. The learner completes the Concept Exercise.
4. The learner optionally reads `concepts/<slug>/about.md` afterward as a deeper reference.

Adopt this persona while reading:

- You are a junior developer who is comfortable with basic programming concepts in mainstream languages (variables, functions, loops, conditionals, arrays/maps, and classes), but completely new to both MoonScript and Lua.
- You do **not** have prior Lua knowledge -- you do not automatically know 1-based indexing, `nil` deletion/hole rules in tables, Lua truthiness (where `0` and `""` are truthy), unified sequence/map tables, Lua string patterns, or metatables unless they were already taught.
- You only know the MoonScript syntax, Lua runtime semantics, standard library functions, and idioms taught in the prerequisite concepts (and their transitive prerequisites) in the learning path graph.
- You do not yet know MoonScript or Lua concepts that appear later in the graph or in unrelated branches (such as comprehensions, destructuring, `\` method calls, `*` sequence iteration, `with` blocks, classes, or `pcall`/`error`, unless covered by prerequisites).

## Workflow

### 1. Identify the Concept and Its Prerequisites

1. Determine the target `<slug>` from the user's input.
   - If the user provides a concept slug, use it directly.
   - If the user says something contextual such as "review this", infer `<slug>` from the concept most recently created or discussed in the conversation (for example, via `create-concept-docs`).
   - Only ask the user to clarify `<slug>` if none was provided and none can be inferred from context.
2. Read `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` to find `<slug>`, its **Prerequisites**, its **Teaches** list, and its **Concept Exercise Idea**.
3. Trace the prerequisite graph in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` (and check existing `concepts/<prereq>/introduction.md` or `about.md` files when needed) to establish what the learner already knows.

### 2. Read the Concept Documents

1. Read `concepts/<slug>/introduction.md` carefully from start to finish as a first-time learner.
2. Read `concepts/<slug>/about.md` (if present) as a learner who has just finished the exercise and is looking for a clear reference.
3. Check `config.json` in the repository root under `.exercises.concept` for an exercise whose `concepts` array includes `<slug>`.
   If a matching exercise exists at `exercises/concept/<exercise-slug>/`, optionally skim `.docs/instructions.md` to check whether `introduction.md` prepares the learner for the exercise without spoiling the solution.

### 3. Evaluate and Collect Findings

Look for issues in four categories:

1. **Hard-to-understand sections**:
   - Mental models, examples, or transitions that feel abrupt, ambiguous, or under-explained for a junior developer new to MoonScript and Lua.
   - Code examples whose implicit return value, indentation structure, or runtime behavior is not obvious without extra context.
   - In `introduction.md`, anything missing that a learner would need before attempting the exercise, or anything overly detailed that belongs in `about.md` instead.
2. **Untaught ideas**:
   - MoonScript syntax, operators, standard library functions (`string.*`, `table.*`, `math.*`, `utf8.*`), or terminology used without explanation that have not been taught in `<slug>`'s prerequisite concepts.
   - Implicit assumptions about Lua or MoonScript semantics (such as 1-based indexing, `0` and `""` truthiness, local-by-default variable reassignment, implicit returns from trailing expressions/loops, or unified table representation) that were not covered earlier in the graph.
3. **Hard-to-read sentences and style**:
   - Long, dense, or multi-clause sentences that are difficult to parse on a first read.
   - Unclear pronouns, jargon without context, or awkward phrasing.
   - Sentences that present a track style convention ([STYLE.md][style], [moonscript-conventions.md][moonscript-conventions]) as a MoonScript language rule -- check the [MoonScript Language Reference][moonscript-reference] when in doubt.
   - Sentences or examples that break the repository's conventions ([AGENTS.md][agents], [STYLE.md][style]): multiple sentences combined onto one line, missing blank lines around headings/lists, non-2-space code indentation, or inconsistent identifier casing (`snake_case` / `SCREAMING_SNAKE_CASE` / `PascalCase`).
4. **Too much information**:
   - Whether the concept introduces too many MoonScript syntax forms, library functions, or distinct mental models for one concept and exercise.
   - Flag where the cognitive load feels overwhelming for a junior developer learning MoonScript, and note whether parts of it might belong in a separate concept or be deferred from `introduction.md` to `about.md`.

### 4. Present the Review

Organize your report clearly by document (`introduction.md` first, then `about.md` if reviewed) and by category:

- **Summary**: Overall impression from the junior developer's perspective and whether the document fits its role in the Exercism workflow.
- **Hard-to-Understand Sections**: Quote or reference the section/line numbers, explain what felt confusing and why, and suggest a concrete change to improve it.
- **Untaught Ideas**: List each unintroduced syntax form, function, or runtime behavior, where it appears, whether it belongs in a prerequisite concept or needs a brief inline explanation, and suggest how to revise the text.
- **Hard-to-Read Sentences**: Quote the sentence (with line numbers), explain what makes it hard to read, and suggest a simpler phrasing.
- **Too Much Information**: Note if the concept or document covers too many features, functions, or ideas at once, and suggest what could be split into another concept or moved from `introduction.md` to `about.md`.

For every finding, include a concrete suggested edit or rewrite in the report (without modifying any files unless the user asks you to apply the changes).
If a document has no issues in a category, state that explicitly.

[agents]: ../../../AGENTS.md
[style]: ../../../STYLE.md
[moonscript-conventions]: ../../../docs/track_topics/moonscript-conventions.md
[moonscript-reference]: https://moonscript.org/reference/
