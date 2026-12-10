# Instructions

In this exercise, you will be writing code to help a freelancer communicate with their clients about the prices of certain projects.
You will write a few utility functions to quickly calculate the costs for the clients.

## 1. Calculate the daily rate given an hourly rate

Implement a function `daily_rate` to calculate the daily rate given an hourly rate:

```moonscript
freelancer_rates.daily_rate 60
-- => 480
```

The returned daily rate should be based on an 8-hour workday.

## 2. Calculate a discounted price

Implement a function `apply_discount` to calculate the price after a discount:

```moonscript
freelancer_rates.apply_discount 150, 10
-- => 135.0
```

The `discount` argument is a percentage (for example, `10` means a 10% discount).

## 3. Calculate the monthly rate, given an hourly rate and a discount

Implement a function `monthly_rate` to calculate the monthly rate, and apply a discount:

```moonscript
freelancer_rates.monthly_rate 77, 10.5
-- => 12130
```

The returned monthly rate should be rounded **up** to the nearest whole number.
A month has 22 billable days.

## 4. Calculate the number of workdays given a budget, hourly rate, and discount

Implement a function `days_in_budget` that takes a budget, an hourly rate, and a discount, and calculates how many complete days of work that covers:

```moonscript
freelancer_rates.days_in_budget 20000, 89, 20
-- => 35
```

The returned number of days should be rounded **down** to the nearest whole number.
