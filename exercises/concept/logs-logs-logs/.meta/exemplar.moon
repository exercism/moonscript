format_entry = (code, level, message) ->
  string.format "[%03d] %-8s %s", code, level\upper!, message

format_hex_code = (code) ->
  string.format "0x%02X", code

format_latency = (seconds) ->
  string.format "%.2fs", seconds

parse_severity = (text, base) ->
  tonumber text, base

quote_message = (message) ->
  string.format "%q", message

{
  :format_entry
  :format_hex_code
  :format_latency
  :parse_severity
  :quote_message
}
