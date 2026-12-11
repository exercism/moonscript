# Hints

## General

- The `#` operator and string methods such as `sub` count bytes.
- The functions in Lua's [`utf8` library][utf8-library] understand characters.

## 1. Count the characters

- One function in the `utf8` library counts characters, and already does the right thing for invalid text.
- If every character takes one byte, how do the number of bytes and the number of characters compare?

## 2. List the codepoints

- `utf8.codes` visits every character in a `for` loop, giving you a position and a codepoint.
- Collect the codepoints in a new list.

## 3. Rebuild the text

- `utf8.char` turns a codepoint into a string.
- Build up the pieces and join them, or append each one to a result string.

## 4. Pick out one character

- [`utf8.offset`][utf8-offset] tells you the first and last byte of a character.
- You can then cut those bytes out with `sub`.
- Check how many characters there are before you look for one that may not exist.

## 5. Cut out a section

- You need the first byte of one character and the last byte of another.
- `utf8.offset` returns both numbers each time, so keep only the one you need from each call.

## 6. Reverse the text

- The string method for reversing works on bytes, so it cannot be used here.
- Visit the characters in order, and put each one in front of what you have so far.

## 7. Make it wide

- Visit each codepoint, and decide whether it is in the range that has a fullwidth twin.
- Turn each codepoint, changed or not, back into a character.

[utf8-library]: https://www.lua.org/manual/5.5/manual.html#6.6
[utf8-offset]: https://www.lua.org/manual/5.5/manual.html#pdf-utf8.offset
