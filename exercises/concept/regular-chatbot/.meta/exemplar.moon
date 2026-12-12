re = require 're'

SECONDS_PER_UNIT = {h: 3600, m: 60, s: 1}

is_command = (message) ->
  re.match(message, "[Cc] [Hh] [Aa] [Tt] [Bb] [Oo] [Tt] !%a") != nil

remove_emoji = (message) -> re.gsub message, "'emoji' %d+", ''

check_phone_number = (number) ->
  if re.match number, "'(+' %d^2 ') ' %d^3 '-' %d^3 '-' %d^3 !."
    'Thanks! You can now download me to your phone.'
  else
    "Oops, it seems like I can't reach out to #{number}"

DOMAINS = re.compile [[
  domains <- {| (domain / .)* |}
  domain  <- {%w+ ('.' %w+)+}
]]

find_domains = (text) -> DOMAINS\match text

greet = (name) ->
  re.match name, "({%a+} ', ' {%a+}) -> 'Nice to meet you, %2 %1' !."

split_csv = (line) -> re.match line, "{| {[^,]*} (',' {[^,]*})* |}"

seconds = (count, unit) -> tonumber(count) * SECONDS_PER_UNIT[unit]

DURATION = re.compile [[
  duration <- {| part (' ' part)* |} !.
  part     <- ({%d+} {[hms]}) -> seconds
]], :seconds

parse_duration = (text) ->
  parts = DURATION\match text
  if parts
    total = 0
    for part in *parts
      total += part
    total

BALANCED = re.compile [[
  message <- (group / [^()])* !.
  group   <- '(' (group / [^()])* ')'
]]

is_balanced = (message) -> BALANCED\match(message) != nil

{
  :is_command
  :remove_emoji
  :check_phone_number
  :find_domains
  :greet
  :split_csv
  :parse_duration
  :is_balanced
}
