Inspector = require 'unicode_inspector'

describe 'unicode-inspector', ->
  describe '1. Count the characters', ->
    it 'counts plain text', ->
      assert.are.equal 5, Inspector.count_characters 'hello'

    it 'counts multi-byte characters once each', ->
      assert.are.equal 4, Inspector.count_characters 'café'

    it 'counts characters of every length', ->
      assert.are.equal 4, Inspector.count_characters 'aé世🌙'

    it 'counts an empty string', ->
      assert.are.equal 0, Inspector.count_characters ''

    it 'returns nil for invalid text', ->
      assert.is_nil (Inspector.count_characters 'caf\xc3')

    it 'recognizes plain text', ->
      assert.is_true Inspector.is_plain 'cafe 123!'

    it 'treats an empty string as plain', ->
      assert.is_true Inspector.is_plain ''

    it 'recognizes text that is not plain', ->
      assert.is_false Inspector.is_plain 'café'

  describe '2. List the codepoints', ->
    it 'lists the codepoints of plain text', ->
      assert.are.same {72, 105}, Inspector.to_codepoints 'Hi'

    it 'lists one codepoint for each multi-byte character', ->
      assert.are.same {233, 19990, 127769}, Inspector.to_codepoints 'é世🌙'

    it 'returns an empty list for an empty string', ->
      assert.are.same {}, Inspector.to_codepoints ''

  describe '3. Rebuild the text', ->
    it 'builds plain text', ->
      assert.are.equal 'Moon', Inspector.from_codepoints {77, 111, 111, 110}

    it 'builds multi-byte text', ->
      assert.are.equal 'é世🌙', Inspector.from_codepoints {233, 19990, 127769}

    it 'builds an empty string from an empty list', ->
      assert.are.equal '', Inspector.from_codepoints {}

  describe '4. Pick out one character', ->
    it 'finds the first character', ->
      assert.are.equal 'É', Inspector.character_at 'Émile', 1

    it 'finds a multi-byte character', ->
      assert.are.equal 'ï', Inspector.character_at 'naïve', 3

    it 'finds a character after a multi-byte one', ->
      assert.are.equal 'v', Inspector.character_at 'naïve', 4

    it 'finds the last character', ->
      assert.are.equal '界', Inspector.character_at '世界', 2

    it 'returns nil just past the end', ->
      assert.is_nil Inspector.character_at 'naïve', 6

    it 'returns nil far past the end', ->
      assert.is_nil Inspector.character_at 'naïve', 20

  describe '5. Cut out a section', ->
    it 'cuts a section from the middle', ->
      assert.are.equal 'Mül', Inspector.slice 'Zoë Müller', 5, 7

    it 'cuts a section that ends with a multi-byte character', ->
      assert.are.equal 'Zoë', Inspector.slice 'Zoë Müller', 1, 3

    it 'cuts a single character', ->
      assert.are.equal '🌙', Inspector.slice 'a🌙b', 2, 2

    it 'can take the whole text', ->
      assert.are.equal '世界', Inspector.slice '世界', 1, 2

  describe '6. Reverse the text', ->
    it 'reverses plain text', ->
      assert.are.equal 'cba', Inspector.reverse 'abc'

    it 'keeps multi-byte characters whole', ->
      assert.are.equal '🌙界世ña', Inspector.reverse 'añ世界🌙'

    it 'reverses an empty string', ->
      assert.are.equal '', Inspector.reverse ''

  describe '7. Make it wide', ->
    it 'widens letters', ->
      assert.are.equal 'Ｈｉ', Inspector.widen 'Hi'

    it 'leaves spaces alone', ->
      assert.are.equal 'ａ ｂ', Inspector.widen 'a b'

    it 'widens both ends of the range', ->
      assert.are.equal '！～', Inspector.widen '!~'

    it 'leaves other characters alone', ->
      assert.are.equal 'é世\n\127', Inspector.widen 'é世\n\127'
