# Instructions

In this exercise, you are building error-safe arithmetic helpers for a simple calculator.
Your calculator must validate inputs, raise exact error messages for invalid operations, and support recovering from failures with `pcall`.

## 1. Calculate with validation

Define `calculate(operand1, operand2, operation)` that supports `"+"`, `"-"`, `"*"`, and `"/"` and raises the following exact error messages in order (using `error(msg, 0)` so no `filename:line: ` prefix is added) when validation fails:

- `"operands must be numbers"` if either `operand1` or `operand2` is not a number (Lua's `type(val)` returns the type name as a string, so check `type(val) != "number"`),
- `"operation cannot be nil"` if `operation` is `nil`,
- `"division by zero"` if `operation` is `"/"` and `operand2` is `0`,
- `"unsupported operation"` for any other value of `operation`.

```moonscript
calculator_conundrum.calculate 16, 3, "+"
-- => 19

calculator_conundrum.calculate 16, 0, "/"
-- raises "division by zero"
```

## 2. Recover from failures with `pcall`

Define `safe_calculate(operand1, operand2, operation)` that calls `calculate` in protected mode using `pcall`.
On success, return the numeric result; on failure, return `nil, err` where `err` is the error message caught by `pcall`.

```moonscript
calculator_conundrum.safe_calculate 10, 2, "/"
-- => 5.0

calculator_conundrum.safe_calculate 10, 0, "/"
-- => nil, "division by zero"
```

## 3. Unwrap safe results with `assert`

Define `require_valid_result(operand1, operand2, operation)` that calls `safe_calculate` and uses `assert` to return the numeric result on success or raise the error message on failure.

```moonscript
calculator_conundrum.require_valid_result 6, 7, "*"
-- => 42

calculator_conundrum.require_valid_result 10, 0, "/"
-- raises "division by zero"
```
