-- Task 1: Check for a valid log line
is_valid_line = (line) ->
  -- Return true if the line starts with a known level tag.

-- Task 2: Find the user's name
find_user = (line) ->
  -- Return the name that follows "User", or nil.

-- Task 3: Collect the fields
extract_fields = (line) ->
  -- Return a table of the key=value fields in the line.

-- Task 4: Read the context tag
context_tag = (line) ->
  -- Return the text inside the first pair of balanced braces, or nil.

-- Task 5: Hide the secrets
redact = (line) ->
  -- Return the line with every token value hidden.

-- Task 6: Fill in a message template
fill_template = (template, values) ->
  -- Return the template with the known placeholders replaced.

-- Task 7: Count a word
count_word = (line, word) ->
  -- Return how many times `word` appears as a whole word.

{
  :is_valid_line
  :find_user
  :extract_fields
  :context_tag
  :redact
  :fill_template
  :count_word
}
