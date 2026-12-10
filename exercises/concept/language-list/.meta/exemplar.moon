new_list = -> {}

add_language = (list, language) ->
  table.insert list, language
  list

insert_language = (list, position, language) ->
  table.insert list, position, language
  list

remove_first = (list) ->
  table.remove list, 1

first_language = (list) ->
  list[1]

count_languages = (list) ->
  #list

slice_languages = (list, start_pos, stop_pos) ->
  [lang for lang in *list[start_pos, stop_pos]]

sort_languages = (list) ->
  table.sort list
  list

format_list = (list) ->
  table.concat list, ', '

{
  :new_list
  :add_language
  :insert_language
  :remove_first
  :first_language
  :count_languages
  :slice_languages
  :sort_languages
  :format_list
}
