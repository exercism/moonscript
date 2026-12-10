lasagna = require 'lucians_luscious_lasagna'

describe 'lucians-luscious-lasagna', ->
  describe '1. Define the expected oven time in minutes', ->
    it 'returns 40 minutes', ->
      assert.are.equal 40, lasagna.expected_minutes_in_oven!

  describe '2. Calculate the remaining oven time in minutes', ->
    it 'calculates remaining minutes when partway through baking', ->
      assert.are.equal 10, lasagna.remaining_minutes_in_oven 30
      assert.are.equal 15, lasagna.remaining_minutes_in_oven 25

    it 'returns full expected time when 0 minutes have elapsed', ->
      assert.are.equal 40, lasagna.remaining_minutes_in_oven 0

    it 'returns 0 when baking time reaches expected oven time', ->
      assert.are.equal 0, lasagna.remaining_minutes_in_oven 40

  describe '3. Calculate the preparation time in minutes', ->
    it 'calculates preparation time for a single layer', ->
      assert.are.equal 2, lasagna.preparation_time_in_minutes 1

    it 'calculates preparation time for two layers', ->
      assert.are.equal 4, lasagna.preparation_time_in_minutes 2

    it 'calculates preparation time for many layers', ->
      assert.are.equal 8, lasagna.preparation_time_in_minutes 4
      assert.are.equal 16, lasagna.preparation_time_in_minutes 8

  describe '4. Calculate the elapsed working time in minutes', ->
    it 'sums preparation time and oven time for one layer', ->
      assert.are.equal 32, lasagna.elapsed_time_in_minutes 1, 30

    it 'sums preparation time and oven time for multiple layers', ->
      assert.are.equal 26, lasagna.elapsed_time_in_minutes 3, 20
      assert.are.equal 16, lasagna.elapsed_time_in_minutes 4, 8

    it 'returns preparation time alone when 0 minutes have elapsed in the oven', ->
      assert.are.equal 4, lasagna.elapsed_time_in_minutes 2, 0
