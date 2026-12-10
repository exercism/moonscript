# Instructions

Lucian's girlfriend is on her way home, and he hasn't cooked their anniversary dinner!

In this exercise, you are going to write MoonScript code to help Lucian cook an exquisite lasagna from his favorite cookbook.
You have four tasks, all related to the time spent cooking the lasagna.

Export all four functions in the module table returned at the end of `lucians_luscious_lasagna.moon`.
In the examples below, `lasagna` represents that returned module table.

## 1. Define the expected oven time in minutes

Define and export the `expected_minutes_in_oven` function, which takes no arguments and returns how many minutes the lasagna should be in the oven.
According to the cookbook, the expected oven time in minutes is `40`.

```moonscript
lasagna.expected_minutes_in_oven!
-- 40
```

## 2. Calculate the remaining oven time in minutes

Define and export the `remaining_minutes_in_oven` function, which takes the actual minutes the lasagna has been in the oven (`actual_minutes_in_oven`) and returns how many minutes the lasagna still needs to remain in the oven, based on the expected oven time from the previous task.
You can assume `actual_minutes_in_oven` is a non-negative number up to the expected oven time.

```moonscript
lasagna.remaining_minutes_in_oven 30
-- 10
```

## 3. Calculate the preparation time in minutes

Define and export the `preparation_time_in_minutes` function, which takes the number of layers you added to the lasagna (`number_of_layers`) and returns how many minutes you spent preparing the lasagna, assuming each layer takes `2` minutes to prepare.
You can assume `number_of_layers` is a positive whole number.

```moonscript
lasagna.preparation_time_in_minutes 2
-- 4
```

## 4. Calculate the elapsed working time in minutes

Define and export the `elapsed_time_in_minutes` function, which takes two arguments in order: `number_of_layers` (the number of layers added to the lasagna) and `actual_minutes_in_oven` (the number of minutes the lasagna has already spent in the oven).
The function should return how many minutes in total you have worked on cooking the lasagna, which is the sum of your preparation time in minutes and the time in minutes the lasagna has spent in the oven so far.

```moonscript
lasagna.elapsed_time_in_minutes 3, 20
-- 26
```
