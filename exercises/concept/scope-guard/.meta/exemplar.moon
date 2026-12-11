base_limit = 100
audit_count = 0
safety_limit = 50

get_base_limit = -> base_limit

preview_limit = (delta) ->
  local base_limit
  base_limit = 100 + delta
  base_limit

get_audit_count = -> audit_count

get_safety_limit = -> safety_limit

record_check = (value using audit_count) ->
  audit_count += 1
  safety_limit = 10
  value >= safety_limit

safe_double = (n using nil) ->
  audit_count = n * 2
  audit_count

local *

is_even_step = (n) ->
  if n == 0
    true
  elseif n < 0
    false
  else
    is_odd_step n - 1

is_odd_step = (n) ->
  if n <= 0
    false
  else
    is_even_step n - 1

next_guard_id = do
  counter = 0
  ->
    counter += 1
    "GUARD-#{counter}"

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
