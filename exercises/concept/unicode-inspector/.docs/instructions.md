# Instructions

Your chat application now has users all over the world, and their messages are breaking it.
Names get cut off halfway through a letter, and length limits reject messages that look short.
You will build a **Unicode Inspector** that handles text one character at a time instead of one byte at a time.

In this exercise, a "character" means a Unicode codepoint.
All the strings you are given are valid UTF-8, except where a task says otherwise.

The examples below call your functions through the table your module returns, written as `Inspector.count_characters` and so on.

## 1. Count the characters

Implement `count_characters(text)`, which returns the number of characters in the text.
If the text is not valid UTF-8, return `nil`.

Then implement `is_plain(text)`, which returns `true` if every character in the text takes exactly one byte, and `false` otherwise.

```moonscript
Inspector.count_characters "café"  -- 4
-- \xc3 is a single byte: the first half of é
Inspector.count_characters "caf\xc3"  -- nil

Inspector.is_plain "cafe"  -- true
Inspector.is_plain "café"  -- false
```

## 2. List the codepoints

Implement `to_codepoints(text)`, which returns a list of the codepoints in the text, in order.

```moonscript
Inspector.to_codepoints "Hé!"  -- {72, 233, 33}
```

## 3. Rebuild the text

Implement `from_codepoints(codes)`, which takes a list of codepoints and returns the text they spell.

```moonscript
Inspector.from_codepoints {72, 233, 33}  -- "Hé!"
```

## 4. Pick out one character

Implement `character_at(text, n)`, which returns the `n`th character of the text.
`n` is at least `1`.
If the text has fewer than `n` characters, return `nil`.

```moonscript
Inspector.character_at "naïve", 3  -- "ï"
Inspector.character_at "naïve", 6  -- nil
```

## 5. Cut out a section

Implement `slice(text, first, last)`, which returns the characters from number `first` through number `last`, including both.
You can assume that both numbers refer to characters in the text, and that `first` is not greater than `last`.

```moonscript
Inspector.slice "Zoë Müller", 5, 7  -- "Mül"
```

## 6. Reverse the text

Implement `reverse(text)`, which returns the text with its characters in the opposite order.

```moonscript
Inspector.reverse "añb"  -- "bña"
```

## 7. Make it wide

Some users like to shout in "fullwidth" letters, such as `Ｈｉ！`.

Every character with a codepoint from `33` to `126` has a fullwidth twin, whose codepoint is `65248` higher.

Implement `widen(text)`, which replaces each of those characters with its fullwidth twin.
All other characters, including spaces, stay as they are.

```moonscript
Inspector.widen "Hi there!"  -- "Ｈｉ ｔｈｅｒｅ！"
Inspector.widen "né"         -- "ｎé"
```
