CARS_PER_HOUR = 221
MINUTES_PER_HOUR = 60

success_rate = (speed) ->
  if speed <= 0
    0.0
  elseif speed <= 4
    1.0
  elseif speed <= 8
    0.9
  else
    0.77

production_rate_per_hour = (speed) ->
  speed * CARS_PER_HOUR * success_rate speed

working_items_per_minute = (speed) ->
  math.floor production_rate_per_hour(speed) / MINUTES_PER_HOUR

speed_band = (speed) ->
  switch speed
    when 0 then 'idle'
    when 1, 2, 3, 4
      'low'
    when 5, 6, 7, 8
      'medium'
    when 9, 10
      'high'
    else
      'unknown'

{
  :production_rate_per_hour
  :working_items_per_minute
  :speed_band
}
