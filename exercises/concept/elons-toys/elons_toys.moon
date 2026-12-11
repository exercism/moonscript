class RemoteControlCar
  -- Task 5: add the cars_built class property.

  -- Task 6: add private storage for the PINs.

  -- Task 1: take the car's name and set up its fields.
  -- Task 4: also take an optional table of settings.
  -- Task 5: give the car a serial number.
  new: (name) =>

  -- Task 2: Drive the car
  drive: =>
    -- Move the car and drain the battery, if there is enough power.

  -- Task 3: Read the displays
  display_distance: =>
    -- Return a message with the distance driven.

  display_battery: =>
    -- Return a message with the battery level.

  -- Task 5: Count the cars
  is_newest: =>
    -- Return true if no car has been built after this one.

  -- Task 6: Protect the car with a PIN
  set_pin: (pin) =>
    -- Store the PIN privately.

  unlock: (guess) =>
    -- Return true only if the guess matches this car's PIN.

  -- Task 7: Hand out a remote button
  button: =>
    -- Return a function that drives this car.
