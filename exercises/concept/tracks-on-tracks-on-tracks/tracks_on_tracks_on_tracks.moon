-- Define the six track-list functions below and export them
-- in the module table returned at the bottom of this file.

-- 1. tag_languages (takes languages; returns a sequence of {index, language} pairs)

-- 2. long_names (takes languages, min_length; returns languages with length >= min_length)

-- 3. odd_position_languages (takes languages; returns languages at 1-based odd indices 1, 3, 5, ...)

-- 4. slice_tracks (takes languages, start_pos, stop_pos; returns inclusive slice clamped to valid bounds)

-- 5. flatten_tracks (takes track_groups; flattens a sequence of sequences into one sequence)

-- 6. pair_tracks (takes first_group, second_group; returns {a, b} pairs where a != b)

{}
