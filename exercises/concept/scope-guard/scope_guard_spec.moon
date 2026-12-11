ScopeGuard = require 'scope_guard'

describe 'scope-guard', ->
  describe '1. Shadow outer state with local', ->
    it 'returns the initial base limit', ->
      assert.are.equal 100, ScopeGuard.get_base_limit!

    it 'computes a preview limit without mutating the base limit', ->
      assert.are.equal 125, ScopeGuard.preview_limit 25
      assert.are.equal 100, ScopeGuard.get_base_limit!

    it 'supports negative delta previews without mutating the base limit', ->
      assert.are.equal 80, ScopeGuard.preview_limit -20
      assert.are.equal 100, ScopeGuard.get_base_limit!

  describe '2. Guard outer variables with using', ->
    it 'starts with zero audits and default safety limit', ->
      assert.are.equal 0, ScopeGuard.get_audit_count!
      assert.are.equal 50, ScopeGuard.get_safety_limit!

    it 'updates audit count while keeping local safety limit isolated', ->
      assert.is_true ScopeGuard.record_check 12
      assert.are.equal 1, ScopeGuard.get_audit_count!
      assert.are.equal 50, ScopeGuard.get_safety_limit!

    it 'returns false when value is below the local safety limit', ->
      assert.is_false ScopeGuard.record_check 9
      assert.are.equal 2, ScopeGuard.get_audit_count!
      assert.are.equal 50, ScopeGuard.get_safety_limit!

    it 'guards all outer variables when using nil', ->
      assert.are.equal 14, ScopeGuard.safe_double 7
      assert.are.equal 2, ScopeGuard.get_audit_count!

    it 'returns true when value equals the local safety limit', ->
      assert.is_true ScopeGuard.record_check 10
      assert.are.equal 3, ScopeGuard.get_audit_count!
      assert.are.equal 50, ScopeGuard.get_safety_limit!

  describe '3. Mutually recursive helpers with local *', ->
    it 'treats zero as an even step and not an odd step', ->
      assert.is_true ScopeGuard.is_even_step 0
      assert.is_false ScopeGuard.is_odd_step 0

    it 'identifies positive even and odd steps', ->
      assert.is_true ScopeGuard.is_even_step 4
      assert.is_false ScopeGuard.is_odd_step 4
      assert.is_false ScopeGuard.is_even_step 5
      assert.is_true ScopeGuard.is_odd_step 5

    it 'returns false for negative steps', ->
      assert.is_false ScopeGuard.is_even_step -2
      assert.is_false ScopeGuard.is_odd_step -3

  describe '4. Isolate private state with a do block', ->
    it 'generates sequential guard IDs from private counter state', ->
      assert.are.equal 'GUARD-1', ScopeGuard.next_guard_id!
      assert.are.equal 'GUARD-2', ScopeGuard.next_guard_id!
      assert.are.equal 'GUARD-3', ScopeGuard.next_guard_id!
