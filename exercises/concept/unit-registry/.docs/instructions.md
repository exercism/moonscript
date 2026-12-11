# Instructions

You are building a **Unit Registry** for a workshop where some people measure in miles and Fahrenheit, and others in kilometres and Celsius.
Some of the code you need already exists in other modules, so your job is to bring it together into one module of your own.

Two modules are provided for you to read and use, but not to change:

- `temperature.moon` returns a table with the functions `to_fahrenheit` and `to_celsius`.
- `catalog.moon` returns a table of units with the methods `define` and `factor_for`.

The examples below call your functions through the table your module returns, written as `UnitRegistry.miles_to_km` and so on.

## 1. Share the distance conversions

Define the constant `KM_PER_MILE` with the value `1.60934`.
Then implement `miles_to_km(miles)` and `km_to_miles(km)`.
Make all three available from your module.

```moonscript
UnitRegistry.KM_PER_MILE     -- 1.60934
UnitRegistry.miles_to_km 10  -- 16.0934
UnitRegistry.km_to_miles 16.0934  -- 10.0
```

## 2. Pass on the temperature conversions

Import `to_fahrenheit` and `to_celsius` from the `temperature` module, and make both available from your module.

Then implement `fahrenheit_gap(first, second)`, which takes two temperatures in Celsius and returns how many degrees Fahrenheit the first is above the second.
The result is negative if the first is colder.

```moonscript
UnitRegistry.to_fahrenheit 100      -- 212.0
UnitRegistry.to_celsius 32          -- 0.0
UnitRegistry.fahrenheit_gap 30, 20  -- 18.0
```

## 3. Use the unit catalog

Import the `define` and `factor_for` methods from the `catalog` module as bound methods.

Implement `register_unit(name, factor)`, which adds a unit to the catalog.

Then implement `convert(amount, name)`, which returns `amount` multiplied by the factor of the named unit.
If the catalog has no unit with that name, return `nil`.

```moonscript
UnitRegistry.convert 2, "inch"     -- 5.08
UnitRegistry.convert 2, "furlong"  -- nil

UnitRegistry.register_unit "furlong", 20117
UnitRegistry.convert 2, "furlong"  -- 40234
```

## 4. Check whether a module is loaded

Implement `is_loaded(name)`, which returns `true` if the module called `name` has already been loaded, and `false` otherwise.
It must not load the module itself.

```moonscript
UnitRegistry.is_loaded "temperature"  -- true
UnitRegistry.is_loaded "astrology"    -- false
```

## 5. Get a fresh copy of a module

Implement `fresh_copy(name)`, which makes Lua forget that the module called `name` was loaded, loads it again, and returns the new result.

```moonscript
before = require "temperature"
after = UnitRegistry.fresh_copy "temperature"

before == after                   -- false
after == require "temperature"    -- true
```
