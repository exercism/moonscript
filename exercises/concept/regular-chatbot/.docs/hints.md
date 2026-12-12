# Hints

## General

- Literal text in a `re` pattern goes in quotes, so choose the other kind of quote for the MoonScript string around it.
- `re.match` only tries at the start of the string.
- Without captures, a successful match returns a number, not `true`.
- Review the [documentation of the `re` module][re].

## 1. Recognise a command

- A set can list both cases of one letter.
- A not-predicate can check that no letter follows the word.

## 2. Remove the encrypted emoji

- One function replaces every match in a string.
- The code is a literal word followed by one or more digits.

## 3. Check a phone number

- There is a way to repeat something an exact number of times.
- `!.` checks that nothing is left over.

## 4. Find the websites

- Write one rule for a domain name, and capture what it matches.
- The first rule can repeatedly take either a domain name or any single character.
- A table capture collects everything that was captured.

## 5. Greet the user

- Capture the two names separately.
- A string after `->` can refer to each capture by its number.

## 6. Split a line of values

- A field is any number of characters that are not commas.
- The line is one field, followed by any number of "comma and field" pairs.

## 7. Read a duration

- Capture the number and the unit of each part.
- A function after `->` receives both captures, and can convert them to seconds.
- Only `re.compile` accepts the table of functions.
- Collect the results in a table, then add them up.

## 8. Check the brackets

- A group is an opening bracket, some content, and a closing bracket.
- The content is made of other groups and characters that are not brackets.

[re]: https://www.inf.puc-rio.br/~roberto/lpeg/re.html
