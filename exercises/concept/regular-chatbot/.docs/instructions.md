# Instructions

You are building a chatbot that reads the messages people type to it.
It has to recognise commands, tidy up text, and pick out useful details, using the `re` module.

The examples below call your functions through the table your module returns, written as `Chatbot.is_command` and so on.

## 1. Recognise a command

A command is a message whose first word is `Chatbot`, in any mix of upper and lower case.
The word ends where the letters end, so `Chatbots` does not count.

Implement `is_command(message)`, which returns `true` or `false`.

```moonscript
Chatbot.is_command "CHATBOT, can you hear me?"  -- true
Chatbot.is_command "Hey Chatbot, are you there?"  -- false
```

## 2. Remove the encrypted emoji

Some apps turn each emoji into the word `emoji` followed by a number.

Implement `remove_emoji(message)`, which returns the message with every such code removed.
Leave the surrounding spaces as they are.

```moonscript
Chatbot.remove_emoji "Hello emoji2134 there"  -- "Hello  there"
```

## 3. Check a phone number

A phone number must be written exactly as `(+NN) NNN-NNN-NNN`, where each `N` is a digit.

Implement `check_phone_number(number)`.
For a correctly formatted number, return `"Thanks! You can now download me to your phone."`.
Otherwise, return `"Oops, it seems like I can't reach out to "` followed by the number as given.

```moonscript
Chatbot.check_phone_number "(+34) 643-876-459"
-- "Thanks! You can now download me to your phone."
Chatbot.check_phone_number "322-787-654"
-- "Oops, it seems like I can't reach out to 322-787-654"
```

## 4. Find the websites

A domain name is two or more groups of letters and digits, joined by full stops.

Implement `find_domains(text)`, which returns a table of the domain names in the text, in order.
A text with no domain names gives an empty table.

```moonscript
Chatbot.find_domains "I read exercism.org and ts39.es."
-- {"exercism.org", "ts39.es"}
```

## 5. Greet the user

The user's name arrives as the last name, a comma, one space, and the first name.
Each name is made of letters only.

Implement `greet(name)`, which returns a greeting with the first name first.
Return `nil` if the input does not have exactly this form.

```moonscript
Chatbot.greet "Smith, John"  -- "Nice to meet you, John Smith"
Chatbot.greet "John Smith"   -- nil
```

## 6. Split a line of values

Users can send several values on one line, separated by commas.
There is no quoting, so every comma separates two fields.

Implement `split_csv(line)`, which returns a table of the fields, keeping spaces and empty fields.

```moonscript
Chatbot.split_csv "red,,dark blue"  -- {"red", "", "dark blue"}
Chatbot.split_csv ""                -- {""}
```

## 7. Read a duration

Reminders are set with a duration made of one or more parts, separated by single spaces.
Each part is a whole number followed by `h` (hours), `m` (minutes), or `s` (seconds).

Implement `parse_duration(text)`, which returns the total number of seconds.
Return `nil` if the text does not have this form.

```moonscript
Chatbot.parse_duration "1h 30m 5s"  -- 5405
Chatbot.parse_duration "1h soon"    -- nil
```

## 8. Check the brackets

A message is balanced if every `(` has a matching `)` after it, and every `)` has a matching `(` before it.
Brackets may be nested to any depth.

Implement `is_balanced(message)`, which returns `true` or `false`.
Use a recursive grammar.

```moonscript
Chatbot.is_balanced "a (b (c) d)"  -- true
Chatbot.is_balanced ") then ("     -- false
```
