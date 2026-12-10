# Instructions

You are an avid bird watcher who keeps track of how many birds visit your garden each day.
You have a 1-based sequence of daily bird counts and want to write helpers to analyze and fix your log.

## 1. Calculate the total number of visiting birds

Define `total_birds(birds_per_day)` that returns the total number of birds recorded in `birds_per_day`.

```moonscript
bird_watcher.total_birds {2, 5, 0, 7, 4, 1}
-- => 19
```

## 2. Calculate the number of visiting birds in a specific week

Each week is a contiguous block of 7 days, starting with week `1` (days `1` through `7`), week `2` (days `8` through `14`), and so on.
Define `birds_in_week(birds_per_day, week)` that returns the total number of birds counted in the given 1-based `week`.
If the requested week is at the end of the log and has fewer than 7 days, sum only the available days (or return `0` if the week is past the end of the log).

```moonscript
bird_watcher.birds_in_week {2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 2}, 2
-- => 13
```

## 3. Fix a counting mistake

You realized that a bird was hiding in your garden on the first day and every second day after that (1-based indices `1, 3, 5, ...`).
Define `fix_bird_count_log(birds_per_day)` that increments those odd-indexed entries by `1` in place and returns `birds_per_day`.

```moonscript
bird_watcher.fix_bird_count_log {2, 5, 0, 7, 4, 1}
-- => {3, 5, 1, 7, 5, 1}
```

## 4. Check if there was a day with no visiting birds

Define `has_day_without_birds(birds_per_day)` that returns `true` if there was at least one day with `0` birds, and `false` otherwise.

```moonscript
bird_watcher.has_day_without_birds {2, 5, 0, 7, 4, 1}
-- => true
```

## 5. Count the number of busy days

A busy day is one where `5` or more birds visited your garden.
Define `busy_days(birds_per_day)` that returns the number of busy days in `birds_per_day`.

```moonscript
bird_watcher.busy_days {2, 5, 0, 7, 4, 1, 8}
-- => 3
```

## 6. Count days needed to reach a target

Define `days_to_target(birds_per_day, target)` that returns how many days from the start of `birds_per_day` it takes for the cumulative bird count to reach at least `target`.
If `target` is `0` or less, return `0`; if the entire log does not reach `target`, return `#birds_per_day`.

```moonscript
bird_watcher.days_to_target {2, 5, 4, 7, 1}, 10
-- => 3
```
