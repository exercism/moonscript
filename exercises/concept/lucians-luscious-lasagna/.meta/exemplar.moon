EXPECTED_MINUTES_IN_OVEN = 40
PREPARATION_MINUTES_PER_LAYER = 2

expected_minutes_in_oven = -> EXPECTED_MINUTES_IN_OVEN

remaining_minutes_in_oven = (actual_minutes_in_oven) ->
  expected_minutes_in_oven! - actual_minutes_in_oven

preparation_time_in_minutes = (number_of_layers) ->
  number_of_layers * PREPARATION_MINUTES_PER_LAYER

elapsed_time_in_minutes = (number_of_layers, actual_minutes_in_oven) ->
  prep_minutes = preparation_time_in_minutes number_of_layers
  prep_minutes + actual_minutes_in_oven

{
  :expected_minutes_in_oven
  :remaining_minutes_in_oven
  :preparation_time_in_minutes
  :elapsed_time_in_minutes
}
