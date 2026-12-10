# Instructions

In this exercise, you are building list-processing helpers to organize Exercism language tracks using MoonScript list comprehensions.

## 1. Tag languages with their 1-based index

Define `tag_languages(languages)` that returns a sequence of `{index, language}` two-element sequences for each element in `languages`.

```moonscript
tracks.tag_languages {"Lua", "Elixir"}
-- => {{1, "Lua"}, {2, "Elixir"}}
```

## 2. Filter languages by minimum length

Define `long_names(languages, min_length)` that returns a new sequence containing only the languages whose length (`#lang`) is at least `min_length`.

```moonscript
tracks.long_names {"Lua", "Go", "Elixir", "MoonScript"}, 5
-- => {"Elixir", "MoonScript"}
```

## 3. Collect languages at odd positions

Define `odd_position_languages(languages)` that returns a new sequence containing the elements at odd 1-based indices (`1, 3, 5, ...`).

```moonscript
tracks.odd_position_languages {"Lua", "Go", "Elixir", "Gleam", "Fennel"}
-- => {"Lua", "Elixir", "Fennel"}
```

## 4. Slice a range of tracks

Define `slice_tracks(languages, start_pos, stop_pos)` that returns a new sequence containing the inclusive 1-based slice from `start_pos` to `stop_pos`.
Clamp `start_pos` to at least `1` and `stop_pos` to at most `#languages` so out-of-bounds indices do not produce `nil` holes; if `start_pos > stop_pos`, return `{}`.

```moonscript
tracks.slice_tracks {"Lua", "Go", "Elixir", "MoonScript"}, 2, 3
-- => {"Go", "Elixir"}
```

## 5. Flatten grouped tracks

Define `flatten_tracks(track_groups)` that takes a sequence of language sequences and returns a single flat sequence in order.

```moonscript
tracks.flatten_tracks {{"Lua", "MoonScript"}, {"Elixir", "Gleam"}}
-- => {"Lua", "MoonScript", "Elixir", "Gleam"}
```

## 6. Pair tracks from two groups

Define `pair_tracks(first_group, second_group)` that returns all `{a, b}` pairs where `a` comes from `first_group`, `b` comes from `second_group`, and `a != b`.

```moonscript
tracks.pair_tracks {"Lua", "Go"}, {"Elixir", "Go"}
-- => {{"Lua", "Elixir"}, {"Lua", "Go"}, {"Go", "Elixir"}}
```
