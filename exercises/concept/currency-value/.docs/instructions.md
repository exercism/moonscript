# Instructions

A small shop sells goods in several countries, and needs a way to work with prices in different currencies.
You will write a `Money` class for amounts of money.
A `Money` value is **immutable**: no operation changes an existing value, each one gives a new `Money` back.

Amounts are whole numbers of the currency's unit, so `Money(5, "USD")` is five US dollars.

Your module returns the `Money` class.

## 1. Create and show amounts

The constructor takes an amount and a currency code, and stores them in the fields `amount` and `currency`.

Make `tostring` work for `Money` values.
It gives the amount, a space, and the currency code.

```moonscript
price = Money 15, "USD"
price.amount    -- 15
price.currency  -- "USD"
tostring price  -- "15 USD"
"Total: #{price}"  -- "Total: 15 USD"
```

## 2. Compare amounts for equality

Two `Money` values are equal when they have the same amount and the same currency.

```moonscript
Money(5, "USD") == Money(5, "USD")  -- true
Money(5, "USD") == Money(5, "EUR")  -- false
Money(5, "USD") ~= Money(7, "USD")  -- true
```

## 3. Add, subtract, and negate

Implement `+`, `-`, and unary `-`.
The result is a new `Money`, in the same currency.

If the two operands have different currencies, raise an error with the message `currency mismatch`, like this: `error "currency mismatch"`.

```moonscript
Money(5, "USD") + Money(3, "USD")  -- 8 USD
Money(5, "USD") - Money(8, "USD")  -- -3 USD
-Money(5, "USD")                   -- -5 USD
Money(5, "USD") + Money(3, "EUR")  -- raises the error "currency mismatch"
```

## 4. Scale an amount

Implement `*`, so that a `Money` value on the left can be multiplied by a whole number on the right.
The result is a new `Money` in the same currency.

```moonscript
Money(5, "USD") * 3  -- 15 USD
```

## 5. Order amounts

Implement `<` and `<=`, which also make `>` and `>=` work.
Comparing amounts in different currencies raises the same `currency mismatch` error.

A list of `Money` values in one currency should also be sortable with `table.sort`.

```moonscript
Money(5, "USD") < Money(8, "USD")   -- true
Money(8, "USD") >= Money(8, "USD")  -- true
Money(5, "USD") < Money(8, "EUR")   -- raises the error "currency mismatch"
```

## 6. Convert to another currency

Make a `Money` value callable.
Called with an exchange rate and a currency code, it returns a new `Money` in that currency, with the amount multiplied by the rate.
The result is rounded to the nearest whole unit, and halves round up.

```moonscript
dollars = Money 10, "USD"
euros = dollars 0.9, "EUR"
tostring euros  -- "9 EUR"

tostring dollars 0.25, "GBP"  -- "3 GBP"
```
