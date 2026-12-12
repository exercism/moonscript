#!/usr/bin/env python3
"""Show the concept-to-practice-exercise mapping and check the assignment rules.

usage: check_practices.py [config.json] [--worksheet FILE] [--allow SLUG]...

--worksheet reads the judgement table: | Exercise | Needs | Relevant | Reason |
--allow accepts an exercise that breaks the difficulty or unlock rule.
Exits 1 if any rule is broken.
"""

import argparse
import json
import re
import sys

MAX_PER_CONCEPT = 4
LEADING = 2  # how many of a concept's first exercises the next rules cover
MAX_LEADING_DIFFICULTY = 3


def read_worksheet(path):
    """Map each exercise slug to the concepts in its "Relevant" column."""
    relevant = {}
    with open(path, encoding="utf-8") as file:
        for line in file:
            row = re.match(r"\|\s*`([^`]+)`\s*\|[^|]*\|([^|]*)\|", line)
            if row:
                relevant[row[1]] = set(re.findall(r"`([^`]+)`", row[2]))
    return relevant


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("config", nargs="?", default="config.json")
    parser.add_argument("--worksheet", metavar="FILE")
    parser.add_argument("--allow", action="append", default=[], metavar="SLUG")
    args = parser.parse_args()

    with open(args.config, encoding="utf-8") as file:
        config = json.load(file)

    concepts = [c["slug"] for c in config["concepts"]]
    parents = {}
    for exercise in config["exercises"].get("concept", []):
        if exercise.get("status") == "deprecated":
            continue
        for concept in exercise.get("concepts", []):
            parents.setdefault(concept, set()).update(exercise.get("prerequisites", []))

    def closure(slugs):
        """The given concepts plus all of their ancestors."""
        found, queue = set(), list(slugs)
        while queue:
            slug = queue.pop()
            if slug not in found:
                found.add(slug)
                queue.extend(parents.get(slug, ()))
        return found

    practice = [
        e for e in config["exercises"]["practice"] if e.get("status") != "deprecated"
    ]
    errors, warnings, later = [], [], []

    for exercise in practice:
        slug = exercise["slug"]
        practices = exercise.get("practices", [])
        prerequisites = exercise.get("prerequisites", [])

        if slug == "hello-world":
            if practices or prerequisites:
                errors.append("hello-world must have no practices or prerequisites")
            continue
        if len(practices) > 1:
            errors.append(f"{slug}: practices more than one concept")
        if not prerequisites:
            warnings.append(f"{slug}: no prerequisites, so it is unlocked from the start")
        for concept in [*practices, *prerequisites]:
            if concept not in concepts:
                errors.append(f"{slug}: unknown concept {concept}")
        for concept in prerequisites:
            others = [p for p in prerequisites if p != concept]
            if concept in closure(others):
                warnings.append(f"{slug}: prerequisite {concept} is already implied")

    print("| Concept | Practice exercises (difficulty) |")
    print("| --- | --- |")
    for concept in concepts:
        assigned = [e for e in practice if concept in e.get("practices", [])]
        names = ", ".join(f"{e['slug']} ({e['difficulty']})" for e in assigned)
        print(f"| {concept} | {names or '—'} |")

        if concept not in parents:
            warnings.append(f"{concept}: no concept exercise, so its ancestors are unknown")
        if len(assigned) > MAX_PER_CONCEPT:
            errors.append(f"{concept}: more than {MAX_PER_CONCEPT} practice exercises")

        for position, exercise in enumerate(assigned):
            slug = exercise["slug"]
            extra = closure(exercise.get("prerequisites", [])) - closure([concept])
            if extra:
                also = ", ".join(c for c in concepts if c in extra)
                later.append(f"{concept}: {slug} also needs {also}")
            if position >= LEADING or slug in args.allow:
                continue
            if exercise["difficulty"] > MAX_LEADING_DIFFICULTY:
                errors.append(f"{concept}: {slug} is too difficult to be listed this early")
            if extra:
                errors.append(f"{concept}: {slug} does not unlock with its concept")

    no_candidate, not_assigned = [], []
    if args.worksheet:
        relevant = read_worksheet(args.worksheet)
        for exercise in practice:
            slug = exercise["slug"]
            if slug == "hello-world":
                continue
            if slug not in relevant:
                warnings.append(f"{slug}: not in the worksheet")
                continue
            for concept in exercise.get("practices", []):
                if concept not in relevant[slug]:
                    warnings.append(f"{slug}: worksheet does not list {concept} as relevant")
        for concept in concepts:
            if any(concept in e.get("practices", []) for e in practice):
                continue
            candidates = [
                e["slug"] for e in practice if concept in relevant.get(e["slug"], ())
            ]
            if candidates:
                not_assigned.append(f"{concept}: {', '.join(candidates)}")
            else:
                no_candidate.append(concept)

    unassigned = [
        f"{e['slug']} ({e['difficulty']})"
        for e in practice
        if e["difficulty"] <= 2 and not e.get("practices") and e["slug"] != "hello-world"
    ]

    for title, lines in (
        ("Unlock later than their concept", later),
        ("Unassigned, difficulty 1-2", unassigned),
        ("Empty, no relevant exercise", no_candidate),
        ("Empty, relevant exercises not assigned", not_assigned),
        ("Warnings", warnings),
        ("Errors", errors),
    ):
        if lines:
            print(f"\n{title}:")
            print("\n".join(f"- {line}" for line in lines))

    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
