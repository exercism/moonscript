FIRST_NARROW = 33
LAST_NARROW = 126
WIDE_SHIFT = 65248

count_characters = (text) -> utf8.len text

is_plain = (text) -> utf8.len(text) == #text

to_codepoints = (text) ->
  codes = {}
  for _, code in utf8.codes text
    table.insert codes, code
  codes

from_codepoints = (codes) ->
  characters = {}
  for code in *codes
    table.insert characters, utf8.char code
  table.concat characters

character_at = (text, n) ->
  if n <= utf8.len text
    first, last = utf8.offset text, n
    text\sub first, last

slice = (text, first, last) ->
  start = utf8.offset text, first
  _, finish = utf8.offset text, last
  text\sub start, finish

reverse = (text) ->
  result = ""
  for _, code in utf8.codes text
    result = utf8.char(code) .. result
  result

widen = (text) ->
  characters = {}
  for _, code in utf8.codes text
    if code >= FIRST_NARROW and code <= LAST_NARROW
      code += WIDE_SHIFT
    table.insert characters, utf8.char code
  table.concat characters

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
