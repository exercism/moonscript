# Instructions

In this exercise you'll be writing code to analyze the production in a car factory.

## 1. Calculate the production rate per hour

The assembly line's speed can range from `0` (off) to `10` (maximum).

At its lowest speed (`1`), `221` cars are produced each hour.
The production increases linearly with the speed.
So with the speed set to `4`, it should produce `4 * 221 = 884` cars per hour.
However, higher speeds increase the likelihood that faulty cars are produced, which then have to be discarded.
The following table shows how speed influences the success rate:

- `0`: 0% success rate.
- `1` to `4`: 100% success rate.
- `5` to `8`: 90% success rate.
- `9` to `10`: 77% success rate.

Implement the `production_rate_per_hour` function that takes the assembly line's `speed` and returns the number of working cars produced per hour as a floating-point number:

```moonscript
production_rate_per_hour 6
-- => 1193.4
```

## 2. Calculate the number of working items produced per minute

Implement the `working_items_per_minute` function that takes the assembly line's `speed` and returns how many working cars are produced per minute as a whole number (rounded down):

```moonscript
working_items_per_minute 6
-- => 19
```

## 3. Classify the assembly line speed band

Implement the `speed_band` function that takes the assembly line's `speed` and returns its band name as a string:

- `0`: `"idle"`
- `1` to `4`: `"low"`
- `5` to `8`: `"medium"`
- `9` to `10`: `"high"`
- Any other speed: `"unknown"`

```moonscript
speed_band 0   -- => "idle"
speed_band 6   -- => "medium"
speed_band 12  -- => "unknown"
```
