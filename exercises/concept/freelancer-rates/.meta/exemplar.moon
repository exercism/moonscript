HOURS_PER_DAY = 8
BILLABLE_DAYS_PER_MONTH = 22

daily_rate = (hourly_rate) ->
  hourly_rate * HOURS_PER_DAY

apply_discount = (before_discount, discount) ->
  discounted = before_discount
  discounted -= before_discount * (discount / 100)
  discounted

monthly_rate = (hourly_rate, discount) ->
  full_month = daily_rate(hourly_rate) * BILLABLE_DAYS_PER_MONTH
  math.ceil apply_discount(full_month, discount)

days_in_budget = (budget, hourly_rate, discount) ->
  discounted_daily = apply_discount daily_rate(hourly_rate), discount
  math.floor budget / discounted_daily

{
  :daily_rate
  :apply_discount
  :monthly_rate
  :days_in_budget
}
