# Hints

## General

- Call the pattern functions as methods of the string, such as `line\match`.
- To match a character that has a special meaning in patterns, put `%` in front of it.
- Review the [Lua patterns section of the reference manual][patterns].

## 1. Check for a valid log line

- Anchor your pattern so that it only matches at the start of the line.
- Square brackets are special characters.
- Lua patterns have no "either/or" operator, so capture the letters and then look them up in a table of allowed levels.

## 2. Find the user's name

- A capture lets `match` return just the part you want.
- There is a character class for whitespace, and its capital form matches everything else.

## 3. Collect the fields

- Use two captures, one on each side of the `=`.
- The [`gmatch` function][gmatch] gives you both captures each time round a `for` loop.

## 4. Read the context tag

- One pattern item matches balanced pairs of characters.
- The match includes the outer braces, so slice them off.
- Make sure you handle the case where there is no match before slicing.

## 5. Hide the secrets

- The [`gsub` function][gsub] replaces every match.
- Capture the part you want to keep, and refer to it in the replacement string.
- `gsub` returns two values; parentheses around the call keep only the first.

## 6. Fill in a message template

- The replacement given to `gsub` can be a table.
- Capture only the name, without the angle brackets, so that it can be used as the key.

## 7. Count a word

- The frontier pattern can check that there is no letter just before or just after the word.
- You can build a pattern with string interpolation.
- Either loop over the matches and count them, or use the second value that `gsub` returns.

[patterns]: https://www.lua.org/manual/5.5/manual.html#6.5.1
[gmatch]: https://www.lua.org/manual/5.5/manual.html#pdf-string.gmatch
[gsub]: https://www.lua.org/manual/5.5/manual.html#pdf-string.gsub
