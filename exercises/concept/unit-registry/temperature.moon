-- A ready-made module of temperature conversions.
-- You do not need to change this file.

to_fahrenheit = (celsius) -> celsius * 9 / 5 + 32
to_celsius = (fahrenheit) -> (fahrenheit - 32) * 5 / 9

{ :to_fahrenheit, :to_celsius }
