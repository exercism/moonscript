class Money
  new: (@amount, @currency) =>

  check_currency = (a, b) ->
    error "currency mismatch" if a.currency != b.currency

  __tostring: => "#{@amount} #{@currency}"

  __eq: (other) =>
    @amount == other.amount and @currency == other.currency

  __add: (other) =>
    check_currency @, other
    Money @amount + other.amount, @currency

  __sub: (other) =>
    check_currency @, other
    Money @amount - other.amount, @currency

  __unm: => Money -@amount, @currency

  __mul: (factor) => Money @amount * factor, @currency

  __lt: (other) =>
    check_currency @, other
    @amount < other.amount

  __le: (other) =>
    check_currency @, other
    @amount <= other.amount

  __call: (rate, currency) =>
    Money math.floor(@amount * rate + 0.5), currency

Money
