apply_multiplier = (scores, factor) ->
  {name, score * factor for name, score in pairs scores}

top_scorers = (scores, min_score) ->
  {name, score for name, score in pairs scores when score >= min_score}

index_players = (players) ->
  {player, true for player in *players}

award_bonuses = (scores, eligible_players, bonus) ->
  eligible = index_players eligible_players
  {name, (if eligible[name] then score + bonus else score) for name, score in pairs scores}

invert_badges = (player_badges) ->
  {badge, player for player, badge in pairs player_badges}

{
  :apply_multiplier
  :top_scorers
  :index_players
  :award_bonuses
  :invert_badges
}
