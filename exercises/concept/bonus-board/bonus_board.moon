-- Multiply every player's score in `scores` by `factor` and return a new table.
apply_multiplier = (scores, factor) ->
  -- implement

-- Return a new table with only players whose score is at least `min_score`.
top_scorers = (scores, min_score) ->
  -- implement

-- Index the `players` sequence into a lookup table mapping each name to `true`.
index_players = (players) ->
  -- implement

-- Return a new table adding `bonus` to the score of each player in `eligible_players`.
award_bonuses = (scores, eligible_players, bonus) ->
  -- implement

-- Invert `player_badges` so each badge name maps to its player name.
invert_badges = (player_badges) ->
  -- implement

{
  :apply_multiplier
  :top_scorers
  :index_players
  :award_bonuses
  :invert_badges
}
