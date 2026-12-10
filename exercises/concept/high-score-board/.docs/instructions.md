# Instructions

In this exercise, you are implementing a high score board for an arcade game using MoonScript key-value tables.

## 1. Create a new high score board

Define `create_score_board` taking no arguments that returns a new table with a single entry mapping `"The Best Ever"` to `1000000`.

```moonscript
high_score_board.create_score_board!
-- => {["The Best Ever"]: 1000000}
```

## 2. Add players to a high score board

Define `add_player(score_board, player, score)` that sets `player` to `score` in `score_board` and returns `score_board`.

```moonscript
board = high_score_board.create_score_board!
high_score_board.add_player board, "Dave Thomas", 0
-- => {["The Best Ever"]: 1000000, ["Dave Thomas"]: 0}
```

## 3. Remove players from a score board

Define `remove_player(score_board, player)` that removes `player` from `score_board` and returns `score_board`.
If `player` is not on the board, leave `score_board` unchanged.

```moonscript
high_score_board.remove_player {Alice: 100, Bob: 200}, "Alice"
-- => {Bob: 200}
```

## 4. Increase a player score

Define `update_score(score_board, player, points)` that adds `points` to `player`'s current score (defaulting to `0` if `player` is not yet on the board) and returns `score_board`.

```moonscript
high_score_board.update_score {["Jose Valim"]: 486373}, "Jose Valim", 12000
-- => {["Jose Valim"]: 498373}
```

## 5. Check if a score board is empty

Define `is_board_empty(score_board)` that returns `true` if `score_board` has no entries, and `false` otherwise.

```moonscript
high_score_board.is_board_empty {}
-- => true

high_score_board.is_board_empty {Alice: 100}
-- => false
```

## 6. Create a player record

Define `make_player_record(player, score)` that returns a table with `player` and `score` keys set to the given arguments.

```moonscript
high_score_board.make_player_record "Ada", 250
-- => {player: "Ada", score: 250}
```
