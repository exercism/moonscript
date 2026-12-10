calculate = (operand1, operand2, operation) ->
  error 'operands must be numbers', 0 if type(operand1) != 'number' or type(operand2) != 'number'
  error 'operation cannot be nil', 0 if operation == nil
  switch operation
    when '+'
      operand1 + operand2
    when '-'
      operand1 - operand2
    when '*'
      operand1 * operand2
    when '/'
      error 'division by zero', 0 if operand2 == 0
      operand1 / operand2
    else
      error 'unsupported operation', 0

safe_calculate = (operand1, operand2, operation) ->
  ok, result_or_err = pcall calculate, operand1, operand2, operation
  return result_or_err if ok
  nil, result_or_err

require_valid_result = (operand1, operand2, operation) ->
  assert safe_calculate(operand1, operand2, operation)

{
  :calculate
  :safe_calculate
  :require_valid_result
}
