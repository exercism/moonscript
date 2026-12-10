freelancer_rates = require 'freelancer_rates'

describe 'freelancer-rates', ->
  describe '1. Calculate the daily rate given an hourly rate', ->
    it 'calculates the daily rate for an hourly rate of 60', ->
      assert.are.equal 480, freelancer_rates.daily_rate 60

    it 'calculates the daily rate for an hourly rate of 16', ->
      assert.are.equal 128, freelancer_rates.daily_rate 16

    it 'calculates the daily rate for a fractional hourly rate', ->
      assert.is.near 204.0, freelancer_rates.daily_rate(25.5), 1e-6

  describe '2. Calculate a discounted price', ->
    it 'applies a 10 percent discount to an integer price', ->
      assert.is.near 135.0, freelancer_rates.apply_discount(150, 10), 1e-6

    it 'applies a 0 percent discount', ->
      assert.is.near 100.0, freelancer_rates.apply_discount(100, 0), 1e-6

    it 'applies a fractional discount to a float price', ->
      assert.is.near 96.11015, freelancer_rates.apply_discount(111.11, 13.5), 1e-6

  describe '3. Calculate the monthly rate, given an hourly rate and a discount', ->
    it 'calculates the monthly rate with a fractional discount', ->
      assert.are.equal 12130, freelancer_rates.monthly_rate 77, 10.5

    it 'rounds up when the discounted monthly rate has a small fractional part', ->
      assert.are.equal 12062, freelancer_rates.monthly_rate 89, 23.0

    it 'calculates the monthly rate with no discount', ->
      assert.are.equal 10912, freelancer_rates.monthly_rate 62, 0.0

  describe '4. Calculate the number of workdays given a budget, hourly rate, and discount', ->
    it 'calculates complete workdays for a budget with a discount', ->
      assert.are.equal 35, freelancer_rates.days_in_budget 20000, 89, 20

    it 'calculates complete workdays when budget divides evenly', ->
      assert.are.equal 10, freelancer_rates.days_in_budget 1280, 16, 0

    it 'rounds down to the nearest whole day', ->
      assert.are.equal 17, freelancer_rates.days_in_budget 835, 12, 50

    it 'returns 0 when the budget covers less than one day', ->
      assert.are.equal 0, freelancer_rates.days_in_budget 100, 60, 0
