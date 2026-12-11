class RemoteControlCar
  @cars_built: 0

  pins = {}

  new: (@name, {speed: @speed, drain: @drain} = {}) =>
    @speed or= 20
    @drain or= 1
    @battery = 100
    @distance = 0
    @@cars_built += 1
    @serial = @@cars_built

  drive: =>
    return if @battery < @drain
    @distance += @speed
    @battery -= @drain

  display_distance: =>
    "Driven #{@distance} metres"

  display_battery: =>
    return "Battery empty" if @battery == 0
    "Battery at #{@battery}%"

  is_newest: =>
    @serial == @@cars_built

  set_pin: (pin) =>
    pins[@] = pin

  unlock: (guess) =>
    pins[@] != nil and pins[@] == guess

  button: =>
    @\drive
