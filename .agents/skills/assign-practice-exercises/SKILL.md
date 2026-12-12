---
name: assign-practice-exercises
description: >-
  Fill in `practices` and `prerequisites` for the practice exercises in an Exercism track's config.json.
  Use when asked to link practice exercises to concepts, add or revise prerequisites, move an exercise to a different concept, show the concept-to-practice-exercise mapping, or prepare a track's learning path, even if config.json is not mentioned.
---

# Assign Practice Exercises to Concepts

Map a track's practice exercises onto its concept tree, then set when each one unlocks.
This works for any Exercism track.

## Inputs

- The track's `config.json`.
  It needs `concepts`, `exercises.concept` (which defines the concept tree through each exercise's `prerequisites`) and `exercises.practice`.
- The user's assignment rules.
  Use the defaults below unless the user or the track's docs say otherwise, and say which you used.

## Default rules

1. An exercise practices at most one concept.
2. A concept has at most four practice exercises.
3. The first two in a concept's list have difficulty 3 or lower.
4. The first two unlock as soon as the concept is learned: their prerequisites are the concept or its ancestors.
5. Early concepts matter most.
   An empty list is fine, especially for advanced concepts.
6. `hello-world` gets no `practices` and no `prerequisites`, because students finish it before the learning path.
7. Deprecated exercises are left alone.

A concept's list is ordered by position in `exercises.practice`, so "first two" follows that order.
Do not reorder the array to satisfy a rule, since that changes what students see.

Exceptions to these rules are the user's call.
When an exercise is clearly the best fit but breaks one, explain the trade and ask.

## Judging an exercise

Read the instructions, stub, tests and example solution.
Decide from what a student needs, not from what the example solution happens to use.

- The example solution is one author's choice.
  An incidental import or helper in it does not make the exercise practice that feature.
- Tests that expect errors require whichever concept teaches raising them.
- A stub or test that needs a class, or another specific construct, requires its concept.
- Check the concept docs before assuming an early concept teaches something.
  A first concept often lacks string building, remainder or loops.
- Use of a pattern or regex helper just to walk a string's characters need not require the pattern concept.
- A weak fit is worse than an empty list.

## Worksheet

Record the judgements in a file the user can review, so that exercises can be reassigned without reading the solutions again.
Put it in the track's learning-path docs, or ask where if there are none.
Update an existing one rather than starting another.

Give every active practice exercise one row:

```markdown
| Exercise | Needs | Relevant | Reason |
| --- | --- | --- | --- |
| `leap` | `numbers`, `booleans` | `booleans` | Combines remainder tests with `and` and `or`. |
```

- `Needs` is what a student must know to solve it.
- `Relevant` is every concept the exercise would be a good practice for, not only the assigned one.

Leave difficulty and the assignment out of the worksheet: `config.json` holds them, and a copy would drift.

Do not write mapping tables, reverse indexes or counts by hand, because they soon disagree with each other.
Take them from the check script.

## Prerequisites

- Give every active practice exercise except `hello-world` some prerequisites.
  An empty list unlocks the exercise from the start.
- List only the furthest concepts needed, since each one implies its ancestors.
- Take ancestors from `config.json`, not from a roadmap document, which may have drifted.
- Do not trim a real prerequisite just to satisfy rule 4.
  Move or drop the assignment instead.
  If the user asks to remove one, replace it with the practiced concept so the list is not empty.

A concept on a side branch (error handling is a common one) blocks many exercises from unlocking with concepts on other branches.
Mention this and suggest a change to the tree, but do not make it unasked.

## Procedure

1. Run the check script to see the current state:

   ```bash
   python3 .agents/skills/assign-practice-exercises/scripts/check_practices.py
   ```

2. Fill in the worksheet for every active exercise before assigning any.
3. Fill concept lists from the root of the tree outwards, starting with the easiest exercises.
4. Set `prerequisites` for all exercises, not only the assigned ones.
5. Edit `config.json` with a script that changes only these two keys, keeping two-space indentation, non-ASCII characters and the final newline.
6. After moving or unassigning an exercise, recompute its prerequisites, because the old ones may only have reflected its old concept.

## Verify

Run the check script again, giving it the worksheet:

```bash
python3 .agents/skills/assign-practice-exercises/scripts/check_practices.py --worksheet <path>
```

Then:

```bash
bin/configlet lint
```

```bash
bin/configlet fmt
```

Pass `--allow <slug>` to the check script for each exception the user has approved.
Inspect the diff of `config.json`: only `practices` and `prerequisites` should change.

`configlet lint` warns when a prerequisite concept has no user-facing concept exercise.
This is expected while concept exercises are `wip`.

## Report

- The check script's mapping table, which includes concepts with no exercises.
- Empty concepts in two groups, as the script lists them:
  - No relevant exercise: needs a new or upgraded example solution.
  - Relevant exercises, but none assigned: needs a rule exception, a change to the concept tree, or a different assignment.
- Exercises that unlock later than their concept, and why.
- Unassigned exercises of difficulty 1 or 2, and why.
- Judgement calls the user might disagree with.
