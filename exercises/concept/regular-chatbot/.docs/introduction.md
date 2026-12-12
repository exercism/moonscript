# Introduction

## Parsing with re

### Grammars with `re`

Lua patterns cannot express "either this or that" or repeat a group of items.
`%b` can find a balanced pair, but it cannot check what is inside it.
The `re` module can.
It matches **Parsing Expression Grammars** (PEGs), which are written as text.
`re` is not part of Lua itself: it comes with a separate library called LPeg, which is already installed, so you load it with `require`:

```moonscript
re = require 're'
```

#### Matching

`re.match(subject, pattern)` tries to match the pattern at the **start** of the subject.
It returns `nil` when the pattern does not match.
When it matches and the pattern captures nothing, it returns the position just after the match:

```moonscript
re.match "hello world", "'hello'"  -- 6
re.match "say hello", "'hello'"    -- nil, because the match must start at the beginning
```

The match does not have to reach the end of the subject.

#### Pattern syntax

Spaces and newlines only separate the parts of a pattern.
To match text exactly, put it in quotes.

| Pattern | Matches |
| --- | --- |
| `'abc'` or `"abc"` | that exact text |
| `[a-z_]` | one character from the set |
| `[^,]` | one character not in the set |
| `.` | any character |
| `%a`, `%d`, `%w`, `%s` | a letter, digit, letter or digit, whitespace |
| `p q` | `p` followed by `q` |
| `p / q` | `p`, or else `q` |
| `p?` | zero or one `p` |
| `p*`, `p+` | zero or more, one or more |
| `p^3` | exactly three |
| `(p)` | grouping only: unlike in Lua patterns, it does not capture |
| `!p` | checks that `p` does **not** match here, and does not move forward |

Some Lua pattern syntax does not work here.
Write a literal character in quotes, such as `'.'`, not with `%.`.
There is no `$`, `-` does not mean repetition, and `^` does not anchor a pattern: it is used for counts, and at the start of a set to negate it.

Since `.` is any character, `!.` means "there are no characters left".
Put it at the end of a pattern to require that the whole subject matches:

```moonscript
re.match "2026", "%d^4 !."   -- 5
re.match "20260", "%d^4 !."  -- nil
```

There is no option to ignore case.
Use a set for each letter, such as `[Oo][Kk]`, or lowercase the subject first.

#### No going back

`/` is an **ordered choice**: the first alternative that succeeds wins, and the others are not tried again later.
Repetition takes as much as it can and never gives anything back.
In a Lua pattern, `a*a` matches `"aaa"`, because `a*` hands back one character when the rest would fail.
A PEG never does that:

```moonscript
re.match "ab", "('a' / 'ab') !."  -- nil: 'a' was chosen, and "b" is left over
re.match "ab", "('ab' / 'a') !."  -- 3
re.match "aaa", "'a'* 'a'"        -- nil: 'a'* consumed every "a"
```

Put longer alternatives first.
Make each repetition exclude the character that should follow it, as `[^,]*` stops before a comma.

#### Captures

As in Lua patterns, a **capture** chooses what `match` returns, but the symbols are different.
Text matched outside a capture is not collected.

| Pattern | Produces |
| --- | --- |
| `{p}` | the text matched by `p` |
| `{\| p \|}` | a table of the captures made inside `p` |
| `p -> 'text'` | the string, with `%1`, `%2`, ... replaced by the captures of `p` |
| `p -> name` | the result of calling the function `name` with the captures of `p` (see *Compiling* below) |

`->` applies only to the item just before it, so put parentheses around a sequence to use all of its captures.
In the string, `%0` stands for the whole matched text; use it when `p` has no captures.

```moonscript
key, value = re.match "size=10", "{%a+} '=' {%d+}"
-- key is "size", value is "10"

letters = re.match "a;b;c", "{| {%a} (';' {%a})* |}"
-- letters is {"a", "b", "c"}

date = re.match "14/03", "({%d+} '/' {%d+}) -> 'day %1 of month %2'"
-- date is "day 14 of month 03"
```

#### Searching and replacing

`re.find` looks for the pattern anywhere in the subject, and returns the positions where the match starts and ends.
`re.gsub` returns a copy of the subject with every match replaced:

```moonscript
first, last = re.find "order 4521", "%d+"      -- 7, 10
masked = re.gsub "pin 12, pin 34", "%d+", "**"  -- "pin **, pin **"
```

Unlike `string.gsub`, `re.gsub` returns only the string.

#### Named rules

A pattern can be a **grammar**: a list of rules written as `name <- pattern`.
Read `<-` as "is defined as".
Matching starts with the first rule, and one rule can use another by writing its name.

A rule can refer to itself, which is how you match nested structures.
Here a list is `[`, then optionally an item followed by any number of comma and item pairs, then `]`:

```moonscript
nested = [[
  list <- '[' (item (',' item)*)? ']'
  item <- %d+ / list
]]

re.match "[1,[2,3],[]]", nested  -- 13, just past the 12 characters
re.match "[1,[2]", nested        -- nil
```

In a grammar, put `!.` at the end of the first rule.
If you write it after the last rule instead, it becomes part of that rule, not a check on the whole match.

A `[[...]]` string ends at the first `]]`.
If your pattern contains `]]`, write the string as `[=[...]=]` instead.

#### Compiling, and passing in functions

`re.compile(pattern)` turns the text into a pattern object that you can store and reuse.
The object has a `match` method, and can also be given to `re.match`.

To use `-> name`, give `re.compile` a second argument: a table holding the functions that the grammar names.

```moonscript
double = (digits) -> tonumber(digits) * 2
DOUBLES = re.compile "{| %d+ -> double (' ' %d+ -> double)* |}", {:double}

DOUBLES\match "4 10"  -- {8, 20}
```

`{:double}` is short for `{double: double}`.
Here `%d+` captures nothing, so `double` receives the whole matched text.
