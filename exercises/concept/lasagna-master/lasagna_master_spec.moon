lasagna_master = require 'lasagna_master'

describe 'lasagna-master', ->
  describe '1. Determine whether the lasagna is done', ->
    it 'returns done message when remaining_time is 0', ->
      assert.are.equal 'Lasagna is done.', lasagna_master.cooking_status 0

    it 'returns waiting message when remaining_time is positive', ->
      assert.are.equal 'Not done, please wait.', lasagna_master.cooking_status 12

    it 'returns missing timer message when remaining_time is omitted', ->
      assert.are.equal 'You forgot to set the timer.', lasagna_master.cooking_status!

    it 'returns missing timer message when remaining_time is nil', ->
      assert.are.equal 'You forgot to set the timer.', lasagna_master.cooking_status nil

  describe '2. Estimate the preparation time', ->
    it 'uses the default of 2 minutes per layer when time_per_layer is omitted', ->
      layers = {'sauce', 'noodles', 'sauce', 'meat', 'mozzarella'}
      assert.are.equal 10, lasagna_master.preparation_time layers

    it 'uses the default of 2 minutes per layer when time_per_layer is nil', ->
      layers = {'sauce', 'noodles', 'sauce'}
      assert.are.equal 6, lasagna_master.preparation_time layers, nil

    it 'uses a custom time_per_layer when provided', ->
      layers = {'sauce', 'noodles', 'sauce', 'meat'}
      assert.are.equal 12, lasagna_master.preparation_time layers, 3

    it 'returns 0 for an empty layer list', ->
      assert.are.equal 0, lasagna_master.preparation_time {}

  describe '3. Scale an ingredient amount', ->
    it 'uses default scale 1 and default portions 2 when only amount is given', ->
      assert.are.equal 100, lasagna_master.scale_portion 100

    it 'derives default portions from scale when portions is omitted', ->
      assert.are.equal 200, lasagna_master.scale_portion 100, 2

    it 'uses explicit portions when all three arguments are provided', ->
      assert.are.equal 150, lasagna_master.scale_portion 100, 2, 3

    it 'treats 0 portions as an explicit value rather than nil', ->
      assert.are.equal 0, lasagna_master.scale_portion 100, 2, 0

    it 'uses default scale when scale is nil and portions is provided', ->
      assert.are.equal 150, lasagna_master.scale_portion 100, nil, 3

  describe '4. Add the secret ingredient', ->
    it 'appends the last item of friends_list to my_list and returns nil', ->
      friends = {'noodles', 'sauce', 'mozzarella', 'nutmeg'}
      mine = {'noodles', 'sauce', 'ricotta'}
      result = lasagna_master.add_secret_ingredient friends, mine
      assert.is_nil result
      assert.are.same {'noodles', 'sauce', 'ricotta', 'nutmeg'}, mine
      assert.are.same {'noodles', 'sauce', 'mozzarella', 'nutmeg'}, friends

    it 'returns zero values', ->
      friends = {'sauce', 'basil'}
      mine = {'noodles'}
      assert.are.equal 0, select('#', lasagna_master.add_secret_ingredient friends, mine)

  describe '5. Build a layer list from variadic arguments', ->
    it 'returns count and sequence with base and extra layers', ->
      count, layers = lasagna_master.build_layers 'sauce', 'noodles', 'cheese'
      assert.are.equal 3, count
      assert.are.same {'sauce', 'noodles', 'cheese'}, layers

    it 'works with only the base layer', ->
      count, layers = lasagna_master.build_layers 'sauce'
      assert.are.equal 1, count
      assert.are.same {'sauce'}, layers

  describe '6. Unpack the first three ingredients', ->
    it 'returns the first three ingredients as multiple values', ->
      first, second, third = lasagna_master.first_three_ingredients {'noodles', 'sauce', 'cheese', 'basil'}
      assert.are.equal 'noodles', first
      assert.are.equal 'sauce', second
      assert.are.equal 'cheese', third

    it 'returns nil for missing positions when fewer than three ingredients exist', ->
      first, second, third = lasagna_master.first_three_ingredients {'noodles', 'sauce'}
      assert.are.equal 'noodles', first
      assert.are.equal 'sauce', second
      assert.is_nil third

    it 'returns nil for all three positions when ingredients is empty', ->
      first, second, third = lasagna_master.first_three_ingredients {}
      assert.is_nil first
      assert.is_nil second
      assert.is_nil third
