-- A ready-made catalog of units.
-- Each unit has a factor that converts an amount into a base unit.
-- You do not need to change this file.

{
  units: {
    inch: 2.54      -- centimetres
    foot: 30.48     -- centimetres
    pound: 453.592  -- grams
  }

  define: (name, factor) =>
    @units[name] = factor

  factor_for: (name) =>
    @units[name]
}
