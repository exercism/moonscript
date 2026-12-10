tracks = require 'tracks_on_tracks_on_tracks'

describe 'tracks-on-tracks-on-tracks', ->
  describe '1. Tag languages with their 1-based index', ->
    it 'pairs each language with its 1-based index', ->
      assert.are.same {{1, 'Lua'}, {2, 'Elixir'}, {3, 'MoonScript'}}, tracks.tag_languages {'Lua', 'Elixir', 'MoonScript'}

    it 'returns an empty sequence for an empty list', ->
      assert.are.same {}, tracks.tag_languages {}

  describe '2. Filter languages by minimum length', ->
    it 'keeps only languages whose length is at least min_length', ->
      assert.are.same {'Elixir', 'MoonScript'}, tracks.long_names {'Lua', 'Go', 'Elixir', 'MoonScript'}, 5

    it 'includes languages whose length equals min_length', ->
      assert.are.same {'Gleam', 'Elixir'}, tracks.long_names {'Lua', 'Gleam', 'Elixir'}, 5

    it 'returns an empty sequence when no language matches', ->
      assert.are.same {}, tracks.long_names {'Lua', 'Go'}, 5

  describe '3. Collect languages at odd positions', ->
    it 'collects elements at indices 1, 3, 5, ...', ->
      assert.are.same {'Lua', 'Elixir', 'Fennel'}, tracks.odd_position_languages {'Lua', 'Go', 'Elixir', 'Gleam', 'Fennel'}

    it 'handles an even-length list', ->
      assert.are.same {'Lua', 'Elixir'}, tracks.odd_position_languages {'Lua', 'Go', 'Elixir', 'Gleam'}

    it 'returns an empty sequence for an empty list', ->
      assert.are.same {}, tracks.odd_position_languages {}

  describe '4. Slice a range of tracks', ->
    it 'returns an inclusive sub-sequence within bounds', ->
      assert.are.same {'Go', 'Elixir'}, tracks.slice_tracks {'Lua', 'Go', 'Elixir', 'MoonScript'}, 2, 3

    it 'clamps start_pos below 1 and stop_pos past #languages', ->
      assert.are.same {'Lua', 'Go'}, tracks.slice_tracks {'Lua', 'Go'}, 0, 10

    it 'returns an empty sequence when start_pos is greater than stop_pos', ->
      assert.are.same {}, tracks.slice_tracks {'Lua', 'Go', 'Elixir'}, 3, 1

    it 'returns an empty sequence when slicing an empty list', ->
      assert.are.same {}, tracks.slice_tracks {}, 1, 3

    it 'returns an empty sequence when both bounds are past the end', ->
      assert.are.same {}, tracks.slice_tracks {'Lua', 'Go'}, 5, 8

  describe '5. Flatten grouped tracks', ->
    it 'flattens nested sequences into a single sequence', ->
      groups = {{'Lua', 'MoonScript'}, {'Elixir', 'Gleam'}, {'Fennel'}}
      assert.are.same {'Lua', 'MoonScript', 'Elixir', 'Gleam', 'Fennel'}, tracks.flatten_tracks groups

    it 'ignores empty inner sequences', ->
      assert.are.same {'Lua', 'Elixir'}, tracks.flatten_tracks {{}, {'Lua'}, {}, {'Elixir'}}

    it 'returns an empty sequence for an empty outer list', ->
      assert.are.same {}, tracks.flatten_tracks {}

  describe '6. Pair tracks from two groups', ->
    it 'produces all distinct {a, b} pairs', ->
      expected = {{'Lua', 'Elixir'}, {'Lua', 'Go'}, {'Go', 'Elixir'}}
      assert.are.same expected, tracks.pair_tracks {'Lua', 'Go'}, {'Elixir', 'Go'}

    it 'returns an empty sequence when all pairs are identical', ->
      assert.are.same {}, tracks.pair_tracks {'Lua'}, {'Lua'}

    it 'returns an empty sequence when either group is empty', ->
      assert.are.same {}, tracks.pair_tracks {'Lua'}, {}
