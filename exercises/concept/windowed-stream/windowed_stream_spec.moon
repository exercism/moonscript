WindowedStream = require 'windowed_stream'

describe 'windowed-stream', ->
  describe '1. Stateless step range iterator', ->
    it 'yields integers from start to stop with default step 1', ->
      results = {}
      for n in WindowedStream.step_range 3, 6
        table.insert results, n
      assert.are.same {3, 4, 5, 6}, results

    it 'yields integers using a custom step', ->
      results = {}
      for n in WindowedStream.step_range 2, 8, 3
        table.insert results, n
      assert.are.same {2, 5, 8}, results

    it 'yields nothing when start exceeds stop', ->
      results = {}
      for n in WindowedStream.step_range 10, 5
        table.insert results, n
      assert.are.same {}, results

    it 'yields a single value when start equals stop or step overshoots stop', ->
      single = {}
      for n in WindowedStream.step_range 5, 5
        table.insert single, n
      assert.are.same {5}, single

      overshoot = {}
      for n in WindowedStream.step_range 2, 7, 3
        table.insert overshoot, n
      assert.are.same {2, 5}, overshoot

    it 'yields nothing when step is zero or negative', ->
      zero_step = {}
      for n in WindowedStream.step_range 1, 5, 0
        table.insert zero_step, n
      assert.are.same {}, zero_step

      neg_step = {}
      for n in WindowedStream.step_range 1, 5, -2
        table.insert neg_step, n
      assert.are.same {}, neg_step

  describe '2. Stateful sliding window generator', ->
    it 'yields consecutive windows of the requested size', ->
      results = {}
      for win in WindowedStream.sliding_window {10, 20, 30, 40}, 2
        table.insert results, win
      assert.are.same {{10, 20}, {20, 30}, {30, 40}}, results

    it 'yields a single window when size equals sequence length', ->
      results = {}
      for win in WindowedStream.sliding_window {'a', 'b', 'c'}, 3
        table.insert results, win
      assert.are.same {{'a', 'b', 'c'}}, results

    it 'yields nothing when size exceeds sequence length or is non-positive', ->
      too_big = {}
      for win in WindowedStream.sliding_window {1, 2}, 3
        table.insert too_big, win
      assert.are.same {}, too_big

      non_positive = {}
      for win in WindowedStream.sliding_window {1, 2}, 0
        table.insert non_positive, win
      assert.are.same {}, non_positive

      neg_size = {}
      for win in WindowedStream.sliding_window {1, 2}, -1
        table.insert neg_size, win
      assert.are.same {}, neg_size

      empty_seq = {}
      for win in WindowedStream.sliding_window {}, 1
        table.insert empty_seq, win
      assert.are.same {}, empty_seq

    it 'keeps separate state for each generator', ->
      seq = {10, 20, 30}
      first = WindowedStream.sliding_window seq, 2
      second = WindowedStream.sliding_window seq, 2
      assert.are.same {10, 20}, first!
      assert.are.same {20, 30}, first!
      assert.are.same {10, 20}, second!

    it 'yields windows that are independent copies of the sequence', ->
      seq = {1, 2, 3}
      for win in WindowedStream.sliding_window seq, 2
        win[1] = 99
      assert.are.same {1, 2, 3}, seq

  describe '3. Stateful filtered traversal', ->
    it 'yields values greater than or equal to the threshold in order', ->
      results = {}
      for v in WindowedStream.above_threshold {3, 12, 7, 15, 10}, 10
        table.insert results, v
      assert.are.same {12, 15, 10}, results

    it 'yields nothing when no elements meet the threshold or sequence is empty', ->
      results = {}
      for v in WindowedStream.above_threshold {1, 2, 3}, 5
        table.insert results, v
      assert.are.same {}, results

      empty_seq = {}
      for v in WindowedStream.above_threshold {}, 5
        table.insert empty_seq, v
      assert.are.same {}, empty_seq

  describe '4. Inspect table entries with next', ->
    it 'returns nil for an empty table', ->
      k, v = WindowedStream.next_entry {}, nil
      assert.is_nil k
      assert.is_nil v

    it 'returns the first entry and nil after the last entry', ->
      tbl = {alpha: 42}
      k1, v1 = WindowedStream.next_entry tbl, nil
      assert.are.equal 'alpha', k1
      assert.are.equal 42, v1

      k2, v2 = WindowedStream.next_entry tbl, k1
      assert.is_nil k2
      assert.is_nil v2

    it 'visits every entry of a multi-key table exactly once', ->
      tbl = {a: 1, b: 2}
      seen = {}
      k, v = WindowedStream.next_entry tbl, nil
      while k != nil
        seen[k] = v
        k, v = WindowedStream.next_entry tbl, k
      assert.are.same {a: 1, b: 2}, seen
