cooking_status = (remaining_time) ->
  return 'You forgot to set the timer.' if remaining_time == nil
  return 'Lasagna is done.' if remaining_time == 0
  'Not done, please wait.'

preparation_time = (layers, time_per_layer = 2) ->
  #layers * time_per_layer

scale_portion = (amount, scale = 1, portions = scale * 2) ->
  amount * (portions / 2)

add_secret_ingredient = (friends_list, my_list) ->
  table.insert my_list, friends_list[#friends_list]
  return

build_layers = (base, ...) ->
  1 + select('#', ...), {base, ...}

first_three_ingredients = (ingredients) ->
  table.unpack ingredients, 1, 3

{
  :cooking_status
  :preparation_time
  :scale_portion
  :add_secret_ingredient
  :build_layers
  :first_three_ingredients
}
