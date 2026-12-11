# Instructions

You are building **Scope Guard**, a small safety-monitoring module that tracks audit limits, checks step parity, and issues sequential guard IDs.
Because module-level state is shared across functions, you need to control which variables are shadowed locally, which outer bindings a function may update, and which helper state stays isolated.

## 1. Shadow outer state with `local`

The module starts with a module-level `base_limit` of `100`.

Implement two functions:

- `get_base_limit` -- takes no arguments and returns the current module-level `base_limit`.
- `preview_limit(delta)` -- declares a fresh `local base_limit`, sets it to `100 + delta`, and returns it without modifying the module-level `base_limit`.

```moonscript
ScopeGuard.preview_limit 25  -- 125
ScopeGuard.get_base_limit!   -- 100
```

## 2. Guard outer variables with `using`

The module also tracks two module-level variables: `audit_count` (initially `0`) and `safety_limit` (initially `50`).

Implement four functions:

- `get_audit_count` -- takes no arguments and returns `audit_count`.
- `get_safety_limit` -- takes no arguments and returns `safety_limit`.
- `record_check(value)` -- uses `(value using audit_count) ->` so it increments `audit_count` by `1`, sets a local `safety_limit = 10`, and returns `value >= safety_limit` without modifying the module-level `safety_limit`.
- `safe_double(n)` -- uses `(n using nil) ->` to assign `audit_count = n * 2` locally and return it without modifying the module-level `audit_count`.

```moonscript
ScopeGuard.record_check 12    -- true
ScopeGuard.get_audit_count!   -- 1
ScopeGuard.get_safety_limit!  -- 50
ScopeGuard.safe_double 7      -- 14
ScopeGuard.get_audit_count!   -- 1
```

## 3. Mutually recursive helpers with `local *`

Use `local *` to forward-declare two mutually recursive functions:

- `is_even_step(n)` -- returns `true` when `n == 0`, `false` when `n < 0`, and delegates to `is_odd_step n - 1` otherwise.
- `is_odd_step(n)` -- returns `false` when `n <= 0`, and delegates to `is_even_step n - 1` otherwise.

```moonscript
ScopeGuard.is_even_step 4  -- true
ScopeGuard.is_odd_step 4   -- false
ScopeGuard.is_even_step -2 -- false
```

## 4. Isolate private state with a `do` block

Define `next_guard_id` using a standalone `do` block expression that initializes a private `counter = 0` and evaluates to a zero-argument function.
Each call to `next_guard_id!` increments `counter` by `1` and returns `"GUARD-#{counter}"` (where `#{counter}` embeds `counter` into the string).

```moonscript
ScopeGuard.next_guard_id!  -- "GUARD-1"
ScopeGuard.next_guard_id!  -- "GUARD-2"
```
