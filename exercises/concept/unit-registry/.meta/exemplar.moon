import to_fahrenheit, to_celsius from require "temperature"
import \define, \factor_for from require "catalog"

KM_PER_MILE = 1.60934

miles_to_km = (miles) -> miles * KM_PER_MILE
km_to_miles = (km) -> km / KM_PER_MILE

fahrenheit_gap = (first, second) -> to_fahrenheit(first) - to_fahrenheit(second)

register_unit = (name, factor) -> define name, factor

convert = (amount, name) ->
  factor = factor_for name
  if factor
    amount * factor

is_loaded = (name) -> package.loaded[name] != nil

fresh_copy = (name) ->
  package.loaded[name] = nil
  require name

{
  :KM_PER_MILE
  :miles_to_km
  :km_to_miles
  :to_fahrenheit
  :to_celsius
  :fahrenheit_gap
  :register_unit
  :convert
  :is_loaded
  :fresh_copy
}
