total_birds = (birds_per_day) ->
  total = 0
  for count in *birds_per_day
    total += count
  total

birds_in_week = (birds_per_day, week) ->
  start_day = (week - 1) * 7 + 1
  stop_day = math.min week * 7, #birds_per_day
  total = 0
  for count in *birds_per_day[start_day, stop_day]
    total += count
  total

fix_bird_count_log = (birds_per_day) ->
  for i = 1, #birds_per_day, 2
    birds_per_day[i] += 1
  birds_per_day

has_day_without_birds = (birds_per_day) ->
  found = false
  for count in *birds_per_day
    if count == 0
      found = true
      break
  found

busy_days = (birds_per_day) ->
  busy = 0
  for count in *birds_per_day
    continue if count < 5
    busy += 1
  busy

days_to_target = (birds_per_day, target) ->
  total = 0
  days = 0
  index = 1
  while index <= #birds_per_day and total < target
    total += birds_per_day[index]
    days += 1
    index += 1
  days

{
  :total_birds
  :birds_in_week
  :fix_bird_count_log
  :has_day_without_birds
  :busy_days
  :days_to_target
}
