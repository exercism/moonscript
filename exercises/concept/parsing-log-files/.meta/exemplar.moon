LEVELS = {TRC: true, DBG: true, INF: true, WRN: true, ERR: true, FTL: true}

is_valid_line = (line) ->
  level = line\match "^%[(%u+)%]"
  LEVELS[level] == true

find_user = (line) -> line\match "User%s+(%S+)"

extract_fields = (line) ->
  fields = {}
  for key, value in line\gmatch "(%w+)=(%w+)"
    fields[key] = value
  fields

context_tag = (line) ->
  tag = line\match "%b{}"
  if tag
    tag\sub 2, -2

redact = (line) -> (line\gsub "(token=)%S+", "%1****")

fill_template = (template, values) -> (template\gsub "<(%a+)>", values)

count_word = (line, word) ->
  count = 0
  for _ in line\gmatch "%f[%a]#{word}%f[%A]"
    count += 1
  count

{
  :is_valid_line
  :find_user
  :extract_fields
  :context_tag
  :redact
  :fill_template
  :count_word
}
