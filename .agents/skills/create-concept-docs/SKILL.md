---
name: create-concept-docs
description: >-
  Create Exercism concept documentation (concepts/<slug>/about.md,
  introduction.md, links.json, .meta/config.json) and register the concept in
  config.json based on docs/learning-path-development/LEARNING_PATH_ROADMAP.md.
  Use when asked to create, draft, or scaffold concept docs for a topic in the
  MoonScript track learning path.
---

# Create Concept Docs

Create the Exercism concept documentation and `config.json` registration for a concept in the MoonScript track learning path.

## Guiding Principles

- **Pathway to fluency**: Concepts are the things a programmer needs to understand to be fluent in MoonScript and its Lua runtime, ordered in the concept map from simple to complex ideas.
- **No prior Lua assumed**: Teach Lua runtime semantics -- such as 1-based indexing, `nil` as the absence of a value, truthiness where `0` and `""` are truthy, unified tables, Lua string patterns, and metatables -- directly through MoonScript, showing compiled Lua only where it clarifies the mental model.
- **Right-sized concepts**: The corresponding Concept Exercise will practice what the concept document covers.
  Concept Exercises are intended to be easy for a MoonScript expert and challenging -- but not too difficult -- for someone learning MoonScript.
  Keep each concept focused on a single cohesive slice so it does not force the exercise to become too large.
- **Tone, voice, and conventions**: Keep prose clear, direct, practical, and idiomatic, without unnecessary fluff.
  Follow [docs/track_topics/moonscript-conventions.md][moonscript-conventions] and [STYLE.md][style] in all code examples: 2-space indentation, `snake_case` for variables, functions, and methods, `SCREAMING_SNAKE_CASE` for constants, and `PascalCase` for classes.
  In prose, clearly distinguish MoonScript language rules from track style conventions -- when in doubt, verify against the [MoonScript Language Reference][moonscript-reference] (see [docs/track_topics/moonscript-conventions.md][moonscript-conventions]).
- **Suggest splitting when too large**: In Step 1 (or while drafting), if a concept's **Teaches** list covers too many distinct features, idioms, or mental models for one exercise, **stop and suggest splitting it into multiple smaller concepts** before writing the files.

## Workflow

### 0. Check the current branch

Before starting, check the current git branch (e.g., `git branch --show-current`).
If you are on `main`, suggest creating a new branch named `concept-<slug>` before making any changes.

### 1. Look up the concept in the roadmap

1. Read `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` to locate the requested concept slug.
2. Note its **Prerequisites**, **Teaches** list (including MoonScript 0.8.0 and Lua 5.5 features), and **Concept Exercise Idea**.
3. If the topic is not in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, stop and confirm the slug, prerequisites, and scope with the user before writing files.
4. Check whether `concepts/<slug>/` already exists so you do not overwrite existing work unintentionally.

### 2. Gather metadata

1. Determine the author handle for `.meta/config.json`:
   - Check `git config user.name` (or existing `.meta/config.json` files) and confirm the GitHub handle if it is ambiguous.
2. Generate a lowercase UUID v4 for `config.json`:
   - Run `bin/configlet uuid` (or `uuidgen | tr '[:upper:]' '[:lower:]'`).

### 3. Write `concepts/<slug>/introduction.md`

`introduction.md` is shown to learners before and during the Concept Exercise.

- Keep it concise and focused on what the learner needs to solve the exercise.
- Target experienced developers with no prior Lua assumed: explain MoonScript's expression-oriented syntax, Lua runtime mental model, and MoonScript 0.8.0 / Lua 5.5 idioms clearly without over-explaining basic programming concepts.
- Only rely on syntax and concepts already taught in `<slug>`'s prerequisite concepts.
- Include short, runnable MoonScript code examples in fenced `moonscript` code blocks with 2-space indentation.
- Do not spoil the exercise solution.
- Follow **ventilated prose** ([AGENTS.md](../../../AGENTS.md)):
  - One sentence per line.
  - Blank line before and after every heading and every list.
  - Reference-style markdown links (`[label][id]`) where external links are used.

### 4. Write `concepts/<slug>/about.md`

`about.md` is shown to learners after completing the Concept Exercise as a lasting reference.

- Cover the full scope listed in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` for `<slug>`, including nuances, edge cases, common pitfalls, and MoonScript 0.8.0 / Lua 5.5 features.
- Reference compiled Lua (in fenced `lua` code blocks) only where seeing the generated code genuinely clarifies the runtime mental model (such as scoping, trailing loop expressions, or metatables).
- Include clear `moonscript` code examples with 2-space indentation.
- Follow **ventilated prose** ([AGENTS.md](../../../AGENTS.md)):
  - One sentence per line.
  - Blank line before and after every heading and every list.
  - Reference-style markdown links (`[label][id]`) where links are used.

### 5. Curate `concepts/<slug>/links.json`

Create `concepts/<slug>/links.json` as a JSON array of objects with `url` and `description` keys:

```json
[
  {
    "url": "https://moonscript.org/reference/...",
    "description": "Concise description of the linked MoonScript or Lua documentation."
  }
]
```

- Prefer the official MoonScript Language Reference (`https://moonscript.org/reference/`), the official Lua 5.5 Reference Manual (`https://www.lua.org/manual/5.5/manual.html`), and official documentation for bundled libraries taught by the concept (see [docs/TESTS.md](../../../docs/TESTS.md)).
- Verify that every URL is real and accurate before writing it; never invent or guess documentation URLs or section anchors.

### 6. Write `concepts/<slug>/.meta/config.json`

Create `concepts/<slug>/.meta/config.json`:

```json
{
  "authors": [
    "<github-handle>"
  ],
  "contributors": [],
  "blurb": "<Concise one-sentence summary of the concept.>"
}
```

### 7. Register the concept in `config.json`

1. Read `config.json` and check if `"concepts"` exists at the top level.
   - If not, add `"concepts": []`.
2. Add an entry for `<slug>` if it is not already present:

```json
{
  "uuid": "<generated-uuid>",
  "slug": "<slug>",
  "name": "<Human Readable Title>"
}
```

### 8. Validate

1. Run `bin/configlet fmt` if formatting of `config.json` or concept metadata is needed (see [docs/track_topics/validation.md](../../../docs/track_topics/validation.md)).
2. Run `bin/configlet lint` and ensure it exits with code 0.
3. Inspect `git status` and `git diff` to verify all created and modified files.

### 9. Pull Request

When creating a PR for new concept documents, add these labels to the PR:

- `x:action/create`
- `x:module/concept`
- `x:type/content`
- `x:rep/large`

[moonscript-conventions]: ../../../docs/track_topics/moonscript-conventions.md
[style]: ../../../STYLE.md
[moonscript-reference]: https://moonscript.org/reference/
