high_score_board = require 'high_score_board'

describe 'high-score-board', ->
  describe '1. Create a new high score board', ->
    it 'creates a board with The Best Ever set to 1000000', ->
      assert.are.same {['The Best Ever']: 1000000}, high_score_board.create_score_board!

    it 'returns a new table on each call', ->
      first = high_score_board.create_score_board!
      second = high_score_board.create_score_board!
      first.Alice = 100
      assert.are.same {['The Best Ever']: 1000000}, second

  describe '2. Add players to a high score board', ->
    it 'adds a new player and score', ->
      board = high_score_board.create_score_board!
      result = high_score_board.add_player board, 'Dave Thomas', 0
      expected =
        ['The Best Ever']: 1000000
        ['Dave Thomas']: 0
      assert.are.same expected, result
      assert.are.same expected, board

    it 'overwrites an existing player score', ->
      board = {Alice: 100, Bob: 200}
      result = high_score_board.add_player board, 'Alice', 350
      assert.are.same {Alice: 350, Bob: 200}, result

  describe '3. Remove players from a score board', ->
    it 'removes an existing player from the board', ->
      board = {Alice: 100, Bob: 200}
      result = high_score_board.remove_player board, 'Alice'
      assert.are.same {Bob: 200}, result
      assert.are.same {Bob: 200}, board

    it 'leaves the board unchanged when removing a missing player', ->
      board = {Alice: 100}
      assert.are.same {Alice: 100}, high_score_board.remove_player board, 'Carol'

  describe '4. Increase a player score', ->
    it 'adds points to an existing player score', ->
      board = {['Jose Valim']: 486373}
      result = high_score_board.update_score board, 'Jose Valim', 12000
      assert.are.same {['Jose Valim']: 498373}, result
      assert.are.same {['Jose Valim']: 498373}, board

    it 'starts from 0 when the player is not yet on the board', ->
      board = {Alice: 100}
      result = high_score_board.update_score board, 'Bob', 50
      assert.are.same {Alice: 100, Bob: 50}, result

    it 'adds points when the existing score is 0', ->
      board = {Alice: 0}
      result = high_score_board.update_score board, 'Alice', 50
      assert.are.same {Alice: 50}, result

  describe '5. Check if a score board is empty', ->
    it 'returns true for an empty table', ->
      assert.is_true high_score_board.is_board_empty {}

    it 'returns false for a board with string keys', ->
      assert.is_false high_score_board.is_board_empty {Alice: 100}

    it 'returns false for a board with a false key', ->
      assert.is_false high_score_board.is_board_empty {[false]: 100}

    it 'returns true after removing the last player', ->
      board = {Alice: 100}
      high_score_board.remove_player board, 'Alice'
      assert.is_true high_score_board.is_board_empty board

  describe '6. Create a player record', ->
    it 'creates a record with player and score keys', ->
      record = high_score_board.make_player_record 'Ada', 250
      assert.are.same {player: 'Ada', score: 250}, record
