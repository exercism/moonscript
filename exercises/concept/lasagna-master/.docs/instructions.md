# Instructions

In this exercise, you are preparing a grand lasagna dinner and need a set of recipe helpers in MoonScript.

## 1. Determine whether the lasagna is done

Define `cooking_status(remaining_time)` that returns:

- `"You forgot to set the timer."` if `remaining_time` is `nil` (or omitted),
- `"Lasagna is done."` if `remaining_time` is `0`,
- `"Not done, please wait."` otherwise.

```moonscript
lasagna_master.cooking_status 12
-- => "Not done, please wait."
```

## 2. Estimate the preparation time

Define `preparation_time(layers, time_per_layer)` that returns the total preparation time for the sequence `layers`.
If `time_per_layer` is omitted (or `nil`), it defaults to `2` minutes per layer.

```moonscript
lasagna_master.preparation_time {"sauce", "noodles", "cheese"}
-- => 6
```

## 3. Scale an ingredient amount

A standard recipe makes `2` portions.
Define `scale_portion(amount, scale, portions)` where:

- `scale` defaults to `1` when omitted (or `nil`),
- `portions` defaults to `scale * 2` when omitted (or `nil`),
- the function returns `amount * (portions / 2)`.

```moonscript
lasagna_master.scale_portion 100, 2
-- => 200
```

## 4. Add the secret ingredient

Define `add_secret_ingredient(friends_list, my_list)` that appends the last ingredient from `friends_list` to the end of `my_list` and returns nothing (zero values).

```moonscript
friends = {"noodles", "sauce", "nutmeg"}
mine = {"noodles", "sauce"}
lasagna_master.add_secret_ingredient friends, mine
-- mine is now {"noodles", "sauce", "nutmeg"}, and the call returns nothing
```

## 5. Build a layer list from variadic arguments

Define `build_layers(base, ...)` that accepts a `base` layer followed by any number of extra layers.
Return two values: the total number of layers, and a sequence containing `base` followed by all extra layers.

```moonscript
count, layers = lasagna_master.build_layers "sauce", "noodles", "cheese"
-- count is 3, layers is {"sauce", "noodles", "cheese"}
```

## 6. Unpack the first three ingredients

Define `first_three_ingredients(ingredients)` that returns the first three elements of the sequence `ingredients` as three separate return values (using `nil` for any missing position).

```moonscript
a, b, c = lasagna_master.first_three_ingredients {"noodles", "sauce", "cheese", "basil"}
-- a is "noodles", b is "sauce", c is "cheese"
```
