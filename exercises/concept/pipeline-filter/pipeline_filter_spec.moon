PipelineFilter = require 'pipeline_filter'

is_even = (n) -> n % 2 == 0
add_one = (n) -> n + 1
double = (n) -> n * 2

describe 'pipeline-filter', ->
  describe '1. Build a range filter', ->
    it 'accepts a reading inside the range', ->
      in_range = PipelineFilter.make_range_filter 10, 20
      assert.is_true in_range 15

    it 'accepts readings on both boundaries', ->
      in_range = PipelineFilter.make_range_filter 10, 20
      assert.is_true in_range 10
      assert.is_true in_range 20

    it 'rejects readings outside the range', ->
      in_range = PipelineFilter.make_range_filter 10, 20
      assert.is_false in_range 9
      assert.is_false in_range 21

    it 'keeps separate bounds for each filter', ->
      cold = PipelineFilter.make_range_filter -10, 0
      warm = PipelineFilter.make_range_filter 20, 30
      assert.is_true cold -5
      assert.is_false warm -5

  describe '2. Limit how many readings pass', ->
    it 'accepts only up to the maximum number of readings', ->
      limited = PipelineFilter.make_limiter is_even, 2
      assert.is_true limited 2
      assert.is_true limited 4
      assert.is_false limited 6

    it 'does not count rejected readings toward the maximum', ->
      limited = PipelineFilter.make_limiter is_even, 2
      assert.is_false limited 1
      assert.is_false limited 3
      assert.is_true limited 2
      assert.is_true limited 4

    it 'returns false when the predicate returns nil', ->
      limited = PipelineFilter.make_limiter (-> nil), 1
      assert.is_false limited 2

    it 'returns true when the predicate returns a truthy value', ->
      limited = PipelineFilter.make_limiter (-> 'yes'), 1
      assert.is_true limited 2

    it 'accepts nothing when the maximum is zero', ->
      limited = PipelineFilter.make_limiter is_even, 0
      assert.is_false limited 2

    it 'keeps a separate count for each limiter', ->
      first = PipelineFilter.make_limiter is_even, 1
      second = PipelineFilter.make_limiter is_even, 1
      assert.is_true first 2
      assert.is_false first 4
      assert.is_true second 6

  describe '3. Chain transforms into a pipeline', ->
    it 'applies a single step', ->
      pipeline = PipelineFilter.make_pipeline {double}
      assert.are.equal 10, pipeline 5

    it 'applies steps in order', ->
      assert.are.equal 12, PipelineFilter.make_pipeline({add_one, double}) 5
      assert.are.equal 11, PipelineFilter.make_pipeline({double, add_one}) 5

    it 'returns the value unchanged when there are no steps', ->
      pipeline = PipelineFilter.make_pipeline {}
      assert.are.equal 5, pipeline 5

    it 'can be used more than once', ->
      pipeline = PipelineFilter.make_pipeline {add_one, double}
      assert.are.equal 4, pipeline 1
      assert.are.equal 6, pipeline 2

  describe '4. Process the readings', ->
    it 'transforms only the accepted readings', ->
      result = PipelineFilter.process {1, 2, 3, 4}, is_even, double
      assert.are.same {4, 8}, result

    it 'returns an empty list when nothing is accepted', ->
      result = PipelineFilter.process {1, 3, 5}, is_even, double
      assert.are.same {}, result

    it 'does not change the original readings', ->
      readings = {1, 2, 3, 4}
      result = PipelineFilter.process readings, is_even, double
      assert.are.same {4, 8}, result
      assert.are.same {1, 2, 3, 4}, readings

    it 'works with a limiter and a pipeline', ->
      limiter = PipelineFilter.make_limiter is_even, 2
      pipeline = PipelineFilter.make_pipeline {double, add_one}
      result = PipelineFilter.process {1, 2, 3, 4, 6}, limiter, pipeline
      assert.are.same {5, 9}, result

  describe '5. Rank the stations', ->
    stations = ->
      {
        {name: 'Ridge', temperature: 12}
        {name: 'Harbor', temperature: 18}
        {name: 'Airport', temperature: 15}
      }

    it 'creates a comparator that orders by the key', ->
      by_temperature = PipelineFilter.make_comparator (s) -> s.temperature
      cool = {temperature: 1}
      hot = {temperature: 2}
      assert.is_true by_temperature cool, hot
      assert.is_false by_temperature hot, cool

    it 'creates a comparator that returns false for equal keys', ->
      by_temperature = PipelineFilter.make_comparator (s) -> s.temperature
      assert.is_false by_temperature {temperature: 3}, {temperature: 3}

    it 'sorts stations by a numeric key', ->
      by_temperature = PipelineFilter.make_comparator (s) -> s.temperature
      result = PipelineFilter.ranked stations!, by_temperature
      assert.are.same {'Ridge', 'Airport', 'Harbor'}, [s.name for s in *result]

    it 'sorts stations by a text key', ->
      by_name = PipelineFilter.make_comparator (s) -> s.name
      result = PipelineFilter.ranked stations!, by_name
      assert.are.same {'Airport', 'Harbor', 'Ridge'}, [s.name for s in *result]

    it 'accepts any comparator', ->
      result = PipelineFilter.ranked {2, 3, 1}, (a, b) -> a > b
      assert.are.same {3, 2, 1}, result

    it 'does not change the original list', ->
      original = {3, 1, 2}
      result = PipelineFilter.ranked original, (a, b) -> a < b
      assert.are.same {1, 2, 3}, result
      assert.are.same {3, 1, 2}, original

  describe '6. Act on passing readings', ->
    it 'calls the callback with each accepted reading in order', ->
      seen = {}
      PipelineFilter.each_passing {1, 2, 3, 4}, is_even, (n) ->
        table.insert seen, n
      assert.are.same {2, 4}, seen

    it 'never calls the callback when nothing is accepted', ->
      calls = 0
      PipelineFilter.each_passing {1, 3}, is_even, ->
        calls += 1
      assert.are.equal 0, calls

    it 'totals the accepted readings', ->
      assert.are.equal 6, PipelineFilter.total_passing {1, 2, 3, 4}, is_even

    it 'totals zero when there are no readings', ->
      assert.are.equal 0, PipelineFilter.total_passing {}, is_even
