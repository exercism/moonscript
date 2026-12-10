create_score_board = ->
  ['The Best Ever']: 1000000

add_player = (score_board, player, score) ->
  score_board[player] = score
  score_board

remove_player = (score_board, player) ->
  score_board[player] = nil
  score_board

update_score = (score_board, player, points) ->
  score_board[player] = (score_board[player] or 0) + points
  score_board

is_board_empty = (score_board) ->
  next(score_board) == nil

make_player_record = (player, score) ->
  {:player, :score}

{
  :create_score_board
  :add_player
  :remove_player
  :update_score
  :is_board_empty
  :make_player_record
}
