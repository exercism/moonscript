---
name: create-concept
description: >-
  Orchestrate the end-to-end creation, iterative review, verification, commits,
  and pull request for both the concept documentation and concept exercise of a
  MoonScript track concept in docs/learning-path-development/LEARNING_PATH_ROADMAP.md.
  Use when asked to create, build, or ship a complete concept (docs and
  exercise together) given a concept slug.
---

# Create Concept (Docs and Exercise Orchestration)

Orchestrate the full lifecycle for a MoonScript track concept -- from git hygiene and branch creation through concept documentation, runnable code verification, iterative subagent reviews, concept exercise creation, roadmap update, final verification, and pull request creation.

This workflow skill explicitly authorizes creating the pull request directly via `gh pr create` without pausing for title or description approval.

## Preconditions

1. Check that [docs/learning-path-development/LEARNING_PATH_ROADMAP.md][roadmap] exists.
   If that file is absent, **stop immediately** and report that the learning path roadmap is missing.
2. Confirm the target `<concept-slug>` from the user's request.
   If no `<concept-slug>` was provided, ask the user for it before running any git commands.
3. Record the start timestamp (for example, `date +%s`) so you can report the total duration at the end.

## Workflow

### 1. Git Hygiene

1. Check for any uncommitted changes in the working tree:

   ```bash
   git status --porcelain
   ```

   If `git status --porcelain` produces any output, **stop immediately** and report the uncommitted changes to the user without modifying the repository.

2. Switch to `main` and refresh against `upstream/main`:

   ```bash
   git checkout main
   git fetch -p
   git fetch -p upstream
   git rebase upstream/main
   ```

   Run `git fetch` commands as standalone commands (not chained with local commands) if sandbox elevation is needed.
   If any command fails, stop immediately and report the error.

### 2. Look Up Concept in Roadmap and Create Branch

1. Read [docs/learning-path-development/LEARNING_PATH_ROADMAP.md][roadmap] and locate the section for `<concept-slug>`.
2. Verify both of the following:
   - The `<concept-slug>` heading exists in the roadmap (and is not already marked complete with `✅`; if it is already marked `✅`, stop and confirm with the user before proceeding).
   - A concrete exercise has been selected for `<concept-slug>` (a non-empty exercise story/name in the concept entry, not missing or `TBD`), and determine `<exercise-slug>` (kebab-case) and `<Exercise Name>`.
3. If either `<concept-slug>` or its selected exercise is absent from the roadmap, **stop immediately** and report what is missing.
4. Create and check out the concept branch:

   ```bash
   git checkout -b concept-<concept-slug>
   ```

### 3. Create and Review Concept Documentation

1. Read and execute the [create-concept-docs][create-concept-docs] skill in the main agent for `<concept-slug>` (skipping its branch prompt since `concept-<concept-slug>` is already active, and skipping opening a separate PR).
2. **Verify all `moonscript` code examples** in `concepts/<concept-slug>/introduction.md` and `concepts/<concept-slug>/about.md`:
   - Save each fenced `moonscript` code block to a temporary `.moon` file (for example under `/tmp/`, adding minimal mock setup only if a snippet references illustrative external bindings, and always removing temporary files afterward) and execute it with `moon <temp-file>.moon`.
   - Fix any example that fails to compile or run, or stop and report if `moon` is unavailable in the environment.
3. **Iterative review loop (maximum 3 reviews)**:
   - Launch a fresh subagent (`invoke_subagent` with `research` or `self`) instructed to read and follow [review-concept-docs][review-concept-docs] for `<concept-slug>` in strictly read-only mode and return all findings.
   - Wait for the subagent's report.
   - If the review reports **no findings** across all categories, exit the review loop.
   - Otherwise, output a brief summary to the user of the findings that are about to be applied, apply all findings in the main agent, re-verify any modified `moonscript` code examples by saving them to a temporary file and running them with `moon`, and launch a new review subagent.
   - Repeat until a review returns no findings or **3 reviews** have been completed (after applying findings from the 3rd review and re-verifying modified examples with `moon`, proceed to committing).
4. Stage and commit the concept documentation:

   ```bash
   git add concepts/<concept-slug> config.json
   git commit -m "Add <concept-slug> concept docs"
   ```

### 4. Create and Review the Concept Exercise

1. Read and execute the [add-concept-exercise][add-concept-exercise] skill in the main agent for `<concept-slug>` using the selected `<exercise-slug>` and `<Exercise Name>` from the roadmap (skipping opening a separate PR).
2. **Iterative review loop (maximum 3 reviews)**:
   - Launch a fresh `self` subagent (`invoke_subagent`) instructed to read and follow [review-concept-exercise][review-concept-exercise] for `<exercise-slug>` in strictly read-only mode and return all findings.
   - Wait for the subagent's report.
   - If the review reports **no findings** across all areas, exit the review loop.
   - Otherwise, output a brief summary to the user of the findings that are about to be applied, apply all findings in the main agent, re-run `bin/verify-exercises <exercise-slug>` and `bin/configlet lint` (regenerating `.docs/introduction.md` if `.docs/introduction.md.tpl` changed), and launch a new review subagent.
   - Repeat until a review returns no findings or **3 reviews** have been completed (after applying findings from the 3rd review and re-validating, proceed to committing).
3. Stage and commit the concept exercise:

   ```bash
   git add exercises/concept/<exercise-slug> config.json
   git commit -m "Add <exercise-slug> concept exercise"
   ```

### 5. Update the Learning Path Roadmap

1. Edit [docs/learning-path-development/LEARNING_PATH_ROADMAP.md][roadmap] to add a checkmark (`✅`) beside the concept heading (for example, changing ``### `<concept-slug>` `` to ``### `<concept-slug>` ✅``).
2. Stage and commit the roadmap change:

   ```bash
   git add docs/learning-path-development/LEARNING_PATH_ROADMAP.md
   git commit -m "Mark <concept-slug> complete in learning path roadmap"
   ```

### 6. Verify Before Pushing

Run every check below and ensure all pass before pushing (if `bin/configlet fmt` requires formatting updates, run `bin/configlet fmt --update --yes` and commit the formatting fix before re-checking):

1. **Concept registered in `config.json` under `.concepts`**:

   ```bash
   jq -e --arg slug "<concept-slug>" '.concepts[] | select(.slug == $slug)' config.json
   ```

2. **Exercise registered in `config.json` under `.exercises.concept`**:

   ```bash
   jq -e --arg slug "<exercise-slug>" '.exercises.concept[] | select(.slug == $slug)' config.json
   ```

3. **Exercise passes `bin/verify-exercises`**:

   ```bash
   bin/verify-exercises <exercise-slug>
   ```

   Note: `bin/verify-exercises` requires Bash 4+, `busted`, `moonscript`, `jq`, and `perl` (see [docs/track_topics/validation.md][validation]).
   On macOS, invoke with Homebrew Bash (for example `/opt/homebrew/bin/bash bin/verify-exercises <exercise-slug>`) if `bash` on `PATH` is Bash 3.2.

4. **`bin/configlet lint` passes**:
   - If `bin/configlet` is missing, run `bin/fetch-configlet` first.

   ```bash
   bin/configlet lint
   ```

5. **`bin/configlet fmt` passes**:

   ```bash
   bin/configlet fmt
   ```

If any verification step fails and cannot be resolved cleanly, **stop before pushing** and report the failure honestly.

### 7. Push and Create Pull Request

1. Push the branch to `origin` as a standalone command:

   ```bash
   git push -u origin concept-<concept-slug>
   ```

2. Create the pull request directly with `gh pr create` -- **do not pause for user approval of the PR title or description**:
   - Apply all six labels:
     - `x:action/create`
     - `x:module/concept`
     - `x:module/concept-exercise`
     - `x:type/content`
     - `x:rep/large`
     - `ready-to-translate`
   - Follow pull request description rules:
     - Summarize the new `<concept-slug>` concept docs and `<exercise-slug>` concept exercise concisely.
     - Do **not** include validation steps or test/lint results in the PR description.
     - Use ` -- ` instead of em dashes.
     - End the PR description with a credit line naming the agent that is running this skill, linked to its homepage: `🤖 Generated with [<agent name>](<agent URL>)`.

   ```bash
   gh pr create \
     --title "Add <concept-slug> concept and <exercise-slug> exercise" \
     --label "x:action/create,x:module/concept,x:module/concept-exercise,x:type/content,x:rep/large,ready-to-translate" \
     --body "<description>"
   ```

### 8. Monitor Pull Request Checks

After `gh pr create` succeeds:

1. Use the `schedule` tool (`DurationSeconds: 120`) to wait 2 minutes (do not use shell `sleep`).
2. Check the status of the PR checks with `gh pr checks`:

   ```bash
   gh pr checks <pr-number-or-url>
   ```

3. If there are any failing checks whose name does **not** contain `i18n` (case-insensitive), **stop immediately** and report the failing check(s) to the user.
4. Otherwise, enter a polling loop (maximum 25 minutes / 5 iterations of 5 minutes):
   - Use the `schedule` tool (`DurationSeconds: 300`) to wait 5 minutes.
   - Re-run `gh pr checks <pr-number-or-url>`.
   - If there are no failing checks, exit the loop and proceed to Step 9.
   - If 25 minutes have elapsed in the loop and checks are still failing, **stop the loop**, skip merging, and report the remaining failing checks in Step 10; otherwise, repeat the 5-minute wait and check.

### 9. Squash Merge the Pull Request

Once all PR checks are passing, squash-merge the pull request and delete the remote branch on `origin` (keeping the local branch):

```bash
gh pr merge <pr-number-or-url> --squash
git push origin --delete concept-<concept-slug>
git fetch -p
```

### 10. Report on the Process

Present a concise final report to the user covering:

- **Target**: `<concept-slug>`, `<exercise-slug>` (`<Exercise Name>`), and branch `concept-<concept-slug>`.
- **Concept docs**: files created, `moon` example verification status, number of `review-concept-docs` rounds run (up to 3), and key findings addressed (plus any remaining notes if capped at 3).
- **Concept exercise**: files created, number of `review-concept-exercise` rounds run (up to 3), and key findings addressed (plus any remaining notes if capped at 3).
- **Commits**: the commits created on `concept-<concept-slug>` (concept docs, concept exercise, and roadmap `✅` update).
- **Verification**: pass/fail results for `.concepts` in `config.json`, `.exercises.concept` in `config.json`, `bin/verify-exercises <exercise-slug>`, `bin/configlet lint`, and `bin/configlet fmt`.
- **Pull request**: the created PR URL, labels applied, PR check status, and squash-merge status.
- **Duration**: total elapsed time from start to finish (computed from the start timestamp recorded in Preconditions to completion).

[roadmap]: ../../../docs/learning-path-development/LEARNING_PATH_ROADMAP.md
[create-concept-docs]: ../create-concept-docs/SKILL.md
[review-concept-docs]: ../review-concept-docs/SKILL.md
[add-concept-exercise]: ../add-concept-exercise/SKILL.md
[review-concept-exercise]: ../review-concept-exercise/SKILL.md
[validation]: ../../../docs/track_topics/validation.md
