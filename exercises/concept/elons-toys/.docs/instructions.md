# Instructions

Elon has a collection of remote-controlled cars, and you are going to model them in code.
Every car starts with a full battery, drives a fixed distance each time you press the button, and drains a little power as it goes.

Your module returns one class, `RemoteControlCar`.

## 1. Build a car

Define the class `RemoteControlCar`.
Its constructor takes the car's name.
A new car has:

- `name`: the name given to the constructor.
- `battery`: `100`, the percentage of power left.
- `distance`: `0`, the number of metres driven.

```moonscript
car = RemoteControlCar "Zippy"
car.name      -- "Zippy"
car.battery   -- 100
car.distance  -- 0
```

## 2. Drive the car

Add a `drive` method.
Each call moves the car `20` metres and uses `1` percent of the battery.

If the battery has less power left than one drive uses, the car does not move and the battery does not change.

```moonscript
car = RemoteControlCar "Zippy"
car\drive!
car\drive!
car.distance  -- 40
car.battery   -- 98
```

## 3. Read the displays

Add a `display_distance` method that returns `Driven <distance> metres`.

Add a `display_battery` method that returns `Battery at <battery>%`, or `Battery empty` when the battery is at `0`.

```moonscript
car = RemoteControlCar "Zippy"
car\drive!
car\display_distance!  -- "Driven 20 metres"
car\display_battery!   -- "Battery at 99%"
```

## 4. Customize a car

Let the constructor take an optional second argument: a table with the keys `speed` and `drain`.

- `speed` is the number of metres the car moves each time it drives.
  Store it in the `speed` field.
  The default is `20`.
- `drain` is the percentage of battery each drive uses.
  Store it in the `drain` field.
  The default is `1`.

Either key, or the whole table, may be left out.
Update `drive` to use these fields.

```moonscript
racer = RemoteControlCar "Bolt", {speed: 50, drain: 4}
racer\drive!
racer.distance  -- 50
racer.battery   -- 96

RemoteControlCar("Plain").speed  -- 20
```

## 5. Count the cars

Keep track of how many cars have been built, in a class property called `cars_built` that starts at `0`.

Give each car a `serial` field: the first car built has serial `1`, the second has serial `2`, and so on.

Add an `is_newest` method that returns `true` if no car has been built after this one, and `false` otherwise.

```moonscript
-- assuming no cars have been built yet
first = RemoteControlCar "First"
second = RemoteControlCar "Second"

RemoteControlCar.cars_built  -- 2
first.serial                 -- 1
first\is_newest!             -- false
second\is_newest!            -- true
```

## 6. Protect the car with a PIN

Add a `set_pin` method that stores a PIN for the car, and an `unlock` method that takes a guess and returns `true` if it matches the car's PIN.
`unlock` returns `false` if the guess is wrong, or if no PIN has been set.

The PIN must be private: it must not be stored in any field of the car or of the class.

```moonscript
car = RemoteControlCar "Zippy"
car\unlock "1234"   -- false
car\set_pin "1234"
car\unlock "0000"   -- false
car\unlock "1234"   -- true
```

## 7. Hand out a remote button

Add a `button` method that returns a function.
Calling that function, with no arguments, drives the car the method was called on.

```moonscript
car = RemoteControlCar "Zippy"
press = car\button!

press!
press!
car.distance  -- 40
```
