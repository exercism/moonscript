# Introduction

## UTF-8 Strings

A string is a sequence of **bytes**.
For plain English letters, one byte is one character.
Most other characters, such as `é`, `世`, or `🌙`, take more than one byte.

### Bytes and codepoints

Unicode gives every character a number, called its **codepoint**.
`A` is 65, `é` is 233, and `世` is 19990.

**UTF-8** is the usual way to store those numbers as bytes.
Each codepoint takes between one and four bytes.

The `#` operator and the string methods you already know work on bytes, not characters:

```moonscript
word = "café"

#word          -- 5, because é takes two bytes
word\sub 1, 3  -- "caf"
word\sub 4, 4  -- half of é, which is not valid text
```

`reverse` has the same problem: it reverses the bytes, which scrambles any multi-byte character.

### The `utf8` library

Lua's built-in `utf8` library works with codepoints.

`utf8.len` counts them:

```moonscript
utf8.len "café"  -- 4
utf8.len "世界"  -- 2
```

If the string is not valid UTF-8 (for example, a character has been cut in half), `utf8.len` returns `nil`.

### Converting between characters and numbers

`utf8.codepoint text` gives the codepoint of the first character.
To read a different character, pass the byte position where it starts as a second argument.
`utf8.char` does the reverse, turning one or more numbers into a string:

```moonscript
utf8.codepoint "A"       -- 65
utf8.codepoint "é"       -- 233
utf8.codepoint "né", 2   -- 233, the character starting at byte 2
utf8.char 233            -- "é"
utf8.char 72, 105, 19990  -- "Hi世"
```

### Visiting every character

`utf8.codes` is used in a `for` loop.
Each time round, it gives two values: the byte position where a character starts, and its codepoint:

```moonscript
positions = {}
numbers = {}
for position, code in utf8.codes "né!"
  table.insert positions, position
  table.insert numbers, code
-- positions is {1, 2, 4}
-- numbers is {110, 233, 33}
```

Use `utf8.char code` to turn each number back into a character.
If you don't need the position, name it `_`.

### Finding a character's bytes

To slice a string by characters, you need to know which bytes each character occupies.
`utf8.offset text, n` returns two numbers: the first and last byte positions of the `n`th character.
A MoonScript function can return more than one value.
To keep both, write two variable names, separated by a comma, to the left of `=`:

```moonscript
text = "né!"

first, last = utf8.offset text, 2  -- first is 2, last is 3
second_char = text\sub first, last  -- "é"
```

A negative `n` counts from the end, so `-1` is the last character.

To take several characters, use the start of the first one and the end of the last one:

```moonscript
text = "añejo"

start = utf8.offset text, 2
_, finish = utf8.offset text, 4
middle = text\sub start, finish  -- "ñej"
```

If you list only one variable, as with `start`, you get just the first number.

If `n` is one more than the number of characters, `utf8.offset` still returns a number: the position just past the end of the string.
If `n` is larger than that, it returns `nil`.
To check that character `n` really exists, compare `n` with `utf8.len text`.
