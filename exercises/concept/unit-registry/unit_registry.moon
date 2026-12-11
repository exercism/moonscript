-- Task 2: import the temperature conversions from the `temperature` module.

-- Task 3: import the catalog's methods, keeping them bound to the catalog.

-- Task 1: Share the distance conversions
-- Define the constant KM_PER_MILE here.

miles_to_km = (miles) ->
  -- Return the distance in kilometres.

km_to_miles = (km) ->
  -- Return the distance in miles.

-- Task 2: Pass on the temperature conversions
fahrenheit_gap = (first, second) ->
  -- Both temperatures are in Celsius.
  -- Return how many degrees Fahrenheit `first` is above `second`.

-- Task 3: Use the unit catalog
register_unit = (name, factor) ->
  -- Add the unit to the catalog.

convert = (amount, name) ->
  -- Return the converted amount, or nil if the catalog does not know the unit.

-- Task 4: Check whether a module is loaded
is_loaded = (name) ->
  -- Return true or false, without loading anything.

-- Task 5: Get a fresh copy of a module
fresh_copy = (name) ->
  -- Forget the loaded module, load it again, and return the result.

-- Add the constant and the temperature conversions to this table too.
{
  :miles_to_km
  :km_to_miles
  :fahrenheit_gap
  :register_unit
  :convert
  :is_loaded
  :fresh_copy
}
