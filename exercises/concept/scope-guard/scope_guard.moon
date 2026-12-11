-- Module-level state for Tasks 1 and 2:
base_limit = 100
audit_count = 0
safety_limit = 50

-- Task 1: Shadow outer state with `local`
get_base_limit = ->
  -- Return the module-level `base_limit`.

preview_limit = (delta) ->
  -- Declare a local `base_limit` so the outer `base_limit` is not mutated.

-- Task 2: Guard outer variables with `using`
get_audit_count = ->
  -- Return the module-level `audit_count`.

get_safety_limit = ->
  -- Return the module-level `safety_limit`.

record_check = (value) ->
  -- Use `using audit_count` so `audit_count` is updated while `safety_limit` stays local.

safe_double = (n) ->
  -- Use `using nil` so assigning `audit_count` stays local.

-- Task 3: Mutually recursive helpers with `local *`
is_even_step = (n) ->
  -- Return true for 0, false for negative, or delegate to `is_odd_step`.

is_odd_step = (n) ->
  -- Return false for <= 0, or delegate to `is_even_step`.

-- Task 4: Isolate private state with a `do` block
next_guard_id = ->
  -- Replace with a `do` block expression that returns a counter function.

{
  :get_base_limit
  :preview_limit
  :get_audit_count
  :get_safety_limit
  :record_check
  :safe_double
  :is_even_step
  :is_odd_step
  :next_guard_id
}
