# Instructions

Your team's servers write thousands of log lines every day, and someone has to make sense of them.
You will write a set of small tools that check the lines, pull information out of them, and clean them up, using Lua patterns.

The examples below call your functions through the table your module returns, written as `LogParser.is_valid_line` and so on.

## 1. Check for a valid log line

A valid line starts with one of these level tags, including the square brackets: `[TRC]`, `[DBG]`, `[INF]`, `[WRN]`, `[ERR]`, or `[FTL]`.

Implement `is_valid_line(line)`, which returns `true` if the line is valid and `false` otherwise.

```moonscript
LogParser.is_valid_line "[ERR] Disk is full"       -- true
LogParser.is_valid_line "Disk is full [ERR]"       -- false
LogParser.is_valid_line "[BOO] Something happened" -- false
```

## 2. Find the user's name

Some lines mention a user: the text `User`, then one or more spaces, then the user's name.
The name is everything up to the next whitespace or the end of the line.

Implement `find_user(line)`, which returns the name, or `nil` if the line does not mention a user.

```moonscript
LogParser.find_user "[INF] User   alice99 logged in"  -- "alice99"
LogParser.find_user "[INF] Server started"            -- nil
```

## 3. Collect the fields

Lines can carry fields written as `key=value`, where both the key and the value are made of letters and digits.

Implement `extract_fields(line)`, which returns a table of all the fields in the line.
The values stay as strings.
A line with no fields gives an empty table.

```moonscript
LogParser.extract_fields "[INF] request done status=200 time=35ms"
-- {status: "200", time: "35ms"}
```

## 4. Read the context tag

Some lines include a context tag in curly braces.
Tags can contain further braces, which are always balanced.

Implement `context_tag(line)`, which returns the text inside the first tag, without its outer braces.
Return `nil` if the line has no tag.

```moonscript
LogParser.context_tag "[ERR] {db{pool}} timeout"  -- "db{pool}"
LogParser.context_tag "[ERR] timeout"             -- nil
```

## 5. Hide the secrets

Access tokens must never be shown.
A token is written as `token=` followed by one or more characters that are not whitespace.

Implement `redact(line)`, which returns the line with every token's value replaced by `****`.
Return only the new line, as a single value.

```moonscript
LogParser.redact "[DBG] auth token=a8f3-XY.9 ok"
-- "[DBG] auth token=**** ok"
```

## 6. Fill in a message template

Alert messages are written as templates with placeholders such as `<host>`.
A placeholder is a name made of letters, between angle brackets.

Implement `fill_template(template, values)`, where `values` is a table from names to replacement text.
It returns the template with each placeholder replaced by its value.
A placeholder whose name is not in the table is left as it is.
Return only the new string, as a single value.

```moonscript
LogParser.fill_template "<host> is <state> since <time>", {host: "web1", state: "down"}
-- "web1 is down since <time>"
```

## 7. Count a word

Implement `count_word(line, word)`, which returns how many times `word` appears in the line as a whole word.
A match inside a longer word does not count.
A word is a run of letters, so any other character, including a digit, ends it.
The word is made of letters only, and the search is case-sensitive.

```moonscript
LogParser.count_word "error: errors found, error code 7", "error"  -- 2
```
