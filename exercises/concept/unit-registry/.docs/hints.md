# Hints

## General

- A module shares whatever is in the table at the end of its file.
- `require` loads a module by name, without the `.moon` ending.
- Review the [MoonScript import statement reference][import-ref].

## 1. Share the distance conversions

- Define the constant and the two functions first, then list them in the table your module returns.
- One conversion multiplies by the constant and the other divides by it.

## 2. Pass on the temperature conversions

- The expression after `from` in an `import` statement can be a `require` call.
- Names you import can be listed in your own returned table, just like names you defined yourself.
- The gap is the difference between the two temperatures after both have been converted.

## 3. Use the unit catalog

- A method needs to know which table it belongs to.
- Put a backslash before each name in the `import` statement to keep that connection.
- After that, call the imported names like ordinary functions.
- Check what `factor_for` gives you for an unknown unit before doing any arithmetic with it.

## 4. Check whether a module is loaded

- Lua records every loaded module in [`package.loaded`][package-loaded], using the module name as the key.
- The name is in a variable, so use square brackets to look it up.
- A comparison with `nil` gives you a boolean.

## 5. Get a fresh copy of a module

- Removing the module's entry from `package.loaded` makes [`require`][require] run the file again.
- Assigning `nil` to a key removes it.

[import-ref]: https://moonscript.org/reference/#the-language/import-statement
[package-loaded]: https://www.lua.org/manual/5.5/manual.html#pdf-package.loaded
[require]: https://www.lua.org/manual/5.5/manual.html#pdf-require
