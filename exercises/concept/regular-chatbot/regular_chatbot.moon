re = require 're'

-- Task 1: Recognise a command
is_command = (message) ->
  -- Return true if the message starts with the word "Chatbot", in any case.

-- Task 2: Remove the encrypted emoji
remove_emoji = (message) ->
  -- Return the message without any emoji codes.

-- Task 3: Check a phone number
check_phone_number = (number) ->
  -- Return a reply that depends on the format of the number.

-- Task 4: Find the websites
find_domains = (text) ->
  -- Return a table of the domain names in the text, in order.

-- Task 5: Greet the user
greet = (name) ->
  -- Return a greeting for a name written as "Last, First", or nil.

-- Task 6: Split a line of values
split_csv = (line) ->
  -- Return a table of the comma-separated fields.

-- Task 7: Read a duration
parse_duration = (text) ->
  -- Return the total number of seconds, or nil.

-- Task 8: Check the brackets
is_balanced = (message) ->
  -- Return true if every round bracket is properly paired.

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
