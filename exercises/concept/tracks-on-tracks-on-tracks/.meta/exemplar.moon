tag_languages = (languages) ->
  [{i, languages[i]} for i = 1, #languages]

long_names = (languages, min_length) ->
  [lang for lang in *languages when #lang >= min_length]

odd_position_languages = (languages) ->
  [languages[i] for i = 1, #languages, 2]

slice_tracks = (languages, start_pos, stop_pos) ->
  first = math.max 1, start_pos
  last = math.min #languages, stop_pos
  [lang for lang in *languages[first, last]]

flatten_tracks = (track_groups) ->
  [lang for group in *track_groups for lang in *group]

pair_tracks = (first_group, second_group) ->
  [{a, b} for a in *first_group for b in *second_group when a != b]

{
  :tag_languages
  :long_names
  :odd_position_languages
  :slice_tracks
  :flatten_tracks
  :pair_tracks
}
