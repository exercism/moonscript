-- Task 1: Count the characters
count_characters = (text) ->
  -- Return the number of characters, or nil if the text is not valid UTF-8.

is_plain = (text) ->
  -- Return true if every character takes exactly one byte.

-- Task 2: List the codepoints
to_codepoints = (text) ->
  -- Return a list of the codepoints in the text.

-- Task 3: Rebuild the text
from_codepoints = (codes) ->
  -- Return the string spelled by the list of codepoints.

-- Task 4: Pick out one character
character_at = (text, n) ->
  -- Return the nth character, or nil if there is no such character.

-- Task 5: Cut out a section
slice = (text, first, last) ->
  -- Return the characters from number `first` through number `last`.

-- Task 6: Reverse the text
reverse = (text) ->
  -- Return the characters in the opposite order.

-- Task 7: Make it wide
widen = (text) ->
  -- Return the text with fullwidth twins in place of the characters that have them.

{
  :count_characters
  :is_plain
  :to_codepoints
  :from_codepoints
  :character_at
  :slice
  :reverse
  :widen
}
