# Introduction

## Lua Patterns

A **pattern** describes the shape of some text, such as "one or more digits" or "a word at the start of the line".
Lua has its own small pattern language, built into the string library.
If you have used regular expressions, these will look familiar, but they have fewer features and use `%` where regular expressions use `\`.

### Finding and matching

`find` looks for a pattern in a string and returns two numbers: the positions where the match starts and ends.
`match` returns the matching text itself.
Both give `nil` when there is no match.

A function can return more than one value, as `find` does.
List several variables, separated by commas, to receive them in order.
If you list only one, the extra values are discarded:

```moonscript
line = "order 4521 shipped"

first, last = line\find "%d+"  -- 7, 10
number = line\match "%d+"      -- "4521"
missing = line\match "cancel"  -- nil
```

### Character classes

A **character class** stands for any one character of a certain kind.
Most classes start with `%`; the exception is `.`, which matches any character:

| Class | Matches |
| --- | --- |
| `.` | any character |
| `%a` | a letter |
| `%d` | a digit |
| `%w` | a letter or digit |
| `%s` | whitespace |
| `%p` | punctuation |
| `%u`, `%l` | an uppercase or lowercase letter |

Writing the class letter as a capital negates it: `%D` is any character that is not a digit, and `%S` is any character that is not whitespace.

Square brackets define your own **set** of characters.
`[aeiou]` is any one vowel, `[0-9a-f]` uses ranges, and `[^,]` is any character except a comma.

### Repeating

Put one of these after a character, class, or set:

| Symbol | Meaning |
| --- | --- |
| `+` | one or more, as many as possible |
| `*` | zero or more, as many as possible |
| `-` | zero or more, as few as possible |
| `?` | zero or one |

`?` makes something optional:

```moonscript
spelling = ("colour")\match "colou?r"  -- "colour"
other = ("color")\match "colou?r"     -- "color"
```

`*` takes as much text as it can, while `-` stops at the first chance:

```moonscript
text = "<a> and <b>"

greedy = text\match "<.*>"  -- "<a> and <b>"
lazy = text\match "<.->"    -- "<a>"
```

### Anchors and special characters

A pattern can match anywhere in a string.
Start it with `^` to require the beginning of the string, or end it with `$` to require the end:

```moonscript
a = ("hello world")\match "^%a+"  -- "hello"
b = ("hello world")\match "%a+$"  -- "world"
c = ("42 apples")\match "^%a+"    -- nil
```

The characters `^ $ ( ) % . [ ] * + - ?` have special meanings.
To match one literally, put `%` in front of it: `%.` is a full stop and `%[` is an opening bracket.

### Captures

Parentheses in a pattern **capture** part of the match.
`match` then returns the captured parts instead of the whole match:

```moonscript
key, value = ("colour=blue")\match "(%a+)=(%a+)"
-- key is "colour", value is "blue"

code = ("(E42) disk full")\match "^%((%u%d+)%)"
-- code is "E42"
```

### Every match with `gmatch`

`gmatch` is used in a `for` loop, and visits each match in turn.
It goes directly after `in`, without `*`.
Each time round the loop, it supplies the next match.
With captures, the loop receives one variable per capture:

```moonscript
settings = {}
for key, value in ("w=80 h=24")\gmatch "(%a+)=(%d+)"
  settings[key] = value
-- settings is {w: "80", h: "24"}
```

Captured values are always strings.

### Replacing with `gsub`

`gsub` returns a copy of the string with every match replaced.
It also returns a second value: the number of replacements made.

```moonscript
result, count = ("a1b22c")\gsub "%d+", "#"
-- result is "a#b#c", count is 2
```

If a function ends with a `gsub` call, it returns both the string and the count.
Wrap the call in parentheses to return only the string:

```moonscript
squeeze = (s) -> (s\gsub "%s+", " ")
squeeze "too    many   spaces"  -- "too many spaces"
```

In the replacement string, `%1` stands for the first capture, `%2` for the second, and so on:

```moonscript
swapped = ("Lovelace, Ada")\gsub "(%a+), (%a+)", "%2 %1"
-- swapped is "Ada Lovelace"
```

The replacement can also be a table or a function.
With a table, `gsub` looks up each match as a key and inserts the value.
With a function, `gsub` calls it with each match and inserts the result.
If the pattern has captures, the table is looked up with the first capture, and the function receives all of them.
If the table or function gives `nil`, that match is left unchanged.

In the second example below, `(n) -> ...` is a function written directly as the argument.
`tonumber` converts a string such as `"3"` into the number `3`:

```moonscript
names = {user: "Ada", day: "Monday"}
greeting = ("Hi {user}, happy {day}! {oops}")\gsub "{(%a+)}", names
-- greeting is "Hi Ada, happy Monday! {oops}"

doubled = ("3 cats, 5 dogs")\gsub "%d+", (n) -> tonumber(n) * 2
-- doubled is "6 cats, 10 dogs"
```

### Balanced pairs and word boundaries

`%b()` matches from a `(` to the `)` that closes it, including any pairs nested inside.
You can use any two characters in place of `(` and `)`:

```moonscript
nested = ("f(a, g(b)) + 1")\match "%b()"
-- nested is "(a, g(b))"
```

The **frontier** pattern `%f` matches a position between characters, which helps to find whole words.
`%f[%a]` marks the start of a word, and `%f[%A]` marks the end of one:

```moonscript
count = 0
for word in ("cat concat cat.")\gmatch "%f[%a]cat%f[%A]"
  count += 1
-- count is 2: the "cat" inside "concat" does not count
```
