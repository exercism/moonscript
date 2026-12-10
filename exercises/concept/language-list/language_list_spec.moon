language_list = require 'language_list'

describe 'language-list', ->
  describe '1. Create a new language list', ->
    it 'creates an empty sequence', ->
      assert.are.same {}, language_list.new_list!

  describe '2. Add a language to the list', ->
    it 'adds a language to an empty list', ->
      list = language_list.new_list!
      result = language_list.add_language list, 'Lua'
      assert.are.same {'Lua'}, result
      assert.are.same {'Lua'}, list

    it 'appends a language to the end of an existing list', ->
      list = {'Lua', 'MoonScript'}
      result = language_list.add_language list, 'Elixir'
      assert.are.same {'Lua', 'MoonScript', 'Elixir'}, result

  describe '3. Insert a language at a specific position', ->
    it 'inserts at the beginning of the list', ->
      list = {'Lua', 'Elixir'}
      result = language_list.insert_language list, 1, 'MoonScript'
      assert.are.same {'MoonScript', 'Lua', 'Elixir'}, result
      assert.are.same {'MoonScript', 'Lua', 'Elixir'}, list

    it 'inserts in the middle of the list', ->
      list = {'Lua', 'Elixir', 'Fennel'}
      result = language_list.insert_language list, 2, 'Gleam'
      assert.are.same {'Lua', 'Gleam', 'Elixir', 'Fennel'}, result
      assert.are.same {'Lua', 'Gleam', 'Elixir', 'Fennel'}, list

  describe '4. Remove the first language', ->
    it 'removes and returns the first language', ->
      list = {'Lua', 'MoonScript', 'Elixir'}
      removed = language_list.remove_first list
      assert.are.equal 'Lua', removed
      assert.are.same {'MoonScript', 'Elixir'}, list

    it 'returns nil when removing from an empty list', ->
      list = {}
      assert.is_nil language_list.remove_first list

  describe '5. Inspect the first language and list length', ->
    it 'returns the first language at index 1', ->
      assert.are.equal 'MoonScript', language_list.first_language {'MoonScript', 'Lua', 'Elixir'}

    it 'returns nil for an empty list', ->
      assert.is_nil language_list.first_language {}

    it 'counts the number of languages in a non-empty list', ->
      assert.are.equal 3, language_list.count_languages {'Lua', 'MoonScript', 'Elixir'}

    it 'counts zero languages in an empty list', ->
      assert.are.equal 0, language_list.count_languages {}

  describe '6. Slice a range of languages', ->
    it 'returns an inclusive sub-sequence from start_pos to stop_pos', ->
      list = {'Lua', 'Gleam', 'Elixir', 'MoonScript', 'Fennel'}
      slice = language_list.slice_languages list, 2, 4
      assert.are.same {'Gleam', 'Elixir', 'MoonScript'}, slice
      assert.are.same {'Lua', 'Gleam', 'Elixir', 'MoonScript', 'Fennel'}, list

    it 'returns a single-element sequence when start_pos equals stop_pos', ->
      list = {'Lua', 'MoonScript', 'Elixir'}
      assert.are.same {'MoonScript'}, language_list.slice_languages list, 2, 2

    it 'returns an empty sequence when start_pos is greater than stop_pos', ->
      list = {'Lua', 'MoonScript', 'Elixir'}
      assert.are.same {}, language_list.slice_languages list, 3, 1

    it 'returns an empty sequence when slicing an empty list', ->
      assert.are.same {}, language_list.slice_languages {}, 1, 2

  describe '7. Sort and format the list', ->
    it 'sorts the list alphabetically in place', ->
      list = {'MoonScript', 'Elixir', 'Lua', 'Fennel'}
      result = language_list.sort_languages list
      assert.are.same {'Elixir', 'Fennel', 'Lua', 'MoonScript'}, result
      assert.are.same {'Elixir', 'Fennel', 'Lua', 'MoonScript'}, list

    it 'returns an empty list when sorting an empty list', ->
      assert.are.same {}, language_list.sort_languages {}

    it 'formats a multi-element list as a comma-separated string', ->
      assert.are.equal 'Elixir, Lua, MoonScript', language_list.format_list {'Elixir', 'Lua', 'MoonScript'}

    it 'formats a single-element list without a separator', ->
      assert.are.equal 'Lua', language_list.format_list {'Lua'}

    it 'formats an empty list as an empty string', ->
      assert.are.equal '', language_list.format_list {}
