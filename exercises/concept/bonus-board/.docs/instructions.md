# Instructions

In this exercise, you will build scoreboard helpers for an arcade tournament's **Bonus Board**.
Each function takes player score tables or sequences and returns a new table without mutating its inputs.

## 1. Apply a score multiplier

Implement `apply_multiplier(scores, factor)`, which takes a table mapping player names to numeric scores and a numeric `factor`.
Return a new table with every player's score multiplied by `factor`:

```moonscript
apply_multiplier {alice: 10, bob: 25}, 3
-- {alice: 30, bob: 75}
```

## 2. Filter top scorers

Implement `top_scorers(scores, min_score)`, which returns a new table containing only the players whose score is at least `min_score` (`>= min_score`):

```moonscript
top_scorers {alice: 92, bob: 58, dave: 70}, 70
-- {alice: 92, dave: 70}
```

## 3. Index eligible players into a lookup table

Implement `index_players(players)`, which takes a sequence of player names and returns a lookup table mapping each player name to `true`:

```moonscript
index_players {"alice", "carol"}
-- {alice: true, carol: true}
```

## 4. Award bonuses to eligible players

Implement `award_bonuses(scores, eligible_players, bonus)`, which takes a `scores` table, a sequence `eligible_players` of player names, and a numeric `bonus`.
Return a new score table where every player in `scores` who appears in `eligible_players` has `bonus` added to their score, while other players keep their original score:

```moonscript
award_bonuses {alice: 100, bob: 80, carol: 90}, {"alice", "carol"}, 15
-- {alice: 115, bob: 80, carol: 105}
```

## 5. Invert a player-to-badge mapping

Implement `invert_badges(player_badges)`, which takes a table mapping unique player names to unique badge names and returns a new table mapping each badge name back to its player name:

```moonscript
invert_badges {alice: "gold", bob: "silver"}
-- {gold: "alice", silver: "bob"}
```
