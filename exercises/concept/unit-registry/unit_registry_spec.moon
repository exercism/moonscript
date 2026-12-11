UnitRegistry = require 'unit_registry'
temperature = require 'temperature'
catalog = require 'catalog'

describe 'unit-registry', ->
  describe '1. Share the distance conversions', ->
    it 'shares the constant', ->
      assert.are.equal 1.60934, UnitRegistry.KM_PER_MILE

    it 'converts miles to kilometres', ->
      assert.is.near 16.0934, UnitRegistry.miles_to_km(10), 1e-6

    it 'converts kilometres to miles', ->
      assert.is.near 10, UnitRegistry.km_to_miles(16.0934), 1e-6

  describe '2. Pass on the temperature conversions', ->
    it 'shares to_fahrenheit from the temperature module', ->
      assert.are.equal temperature.to_fahrenheit, UnitRegistry.to_fahrenheit

    it 'shares to_celsius from the temperature module', ->
      assert.are.equal temperature.to_celsius, UnitRegistry.to_celsius

    it 'finds how far apart two temperatures are in Fahrenheit', ->
      assert.is.near 18, UnitRegistry.fahrenheit_gap(30, 20), 1e-6

    it 'gives a negative gap when the first temperature is colder', ->
      assert.is.near -180, UnitRegistry.fahrenheit_gap(0, 100), 1e-6

  describe '3. Use the unit catalog', ->
    it 'converts using a unit already in the catalog', ->
      assert.is.near 5.08, UnitRegistry.convert(2, 'inch'), 1e-6

    it 'returns nil for an unknown unit', ->
      assert.is_nil UnitRegistry.convert 2, 'parsec'

    it 'converts using a newly registered unit', ->
      UnitRegistry.register_unit 'furlong', 20117
      assert.are.equal 40234, UnitRegistry.convert 2, 'furlong'

    it 'registers units in the shared catalog', ->
      UnitRegistry.register_unit 'stone', 6350.29
      assert.are.equal 6350.29, catalog.units.stone

    it 'sees units that other code adds to the catalog', ->
      catalog\define 'yard', 91.44
      assert.is.near 182.88, UnitRegistry.convert(2, 'yard'), 1e-6

  describe '4. Check whether a module is loaded', ->
    it 'is true for a module that has been loaded', ->
      require 'temperature'
      assert.is_true UnitRegistry.is_loaded 'temperature'

    it 'is false for a module that has not been loaded', ->
      assert.is_false UnitRegistry.is_loaded 'astrology'

    it 'does not load the module', ->
      package.loaded.temperature = nil
      assert.is_false UnitRegistry.is_loaded 'temperature'
      assert.is_nil package.loaded.temperature

  describe '5. Get a fresh copy of a module', ->
    it 'returns a different table from the one loaded before', ->
      before = require 'temperature'
      after = UnitRegistry.fresh_copy 'temperature'
      assert.is_table after
      assert.are_not.equal before, after

    it 'returns a working module', ->
      after = UnitRegistry.fresh_copy 'temperature'
      assert.are.equal 212, after.to_fahrenheit 100

    it 'makes later calls to require return the new copy', ->
      after = UnitRegistry.fresh_copy 'temperature'
      assert.are.equal after, require 'temperature'

    it 'reloads whichever module is named', ->
      before = require 'catalog'
      after = UnitRegistry.fresh_copy 'catalog'
      assert.is_table after
      assert.are_not.equal before, after
      assert.are.equal after, require 'catalog'
