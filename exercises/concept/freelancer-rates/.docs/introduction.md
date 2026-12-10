# Introduction

## Numbers

MoonScript uses Lua's single `number` type, which in Lua 5.5 has two internal representations: 64-bit signed **integers** and 64-bit **floating-point** numbers (doubles).
Whole numbers and `0x` hexadecimal literals are integers, while literals with a decimal point or scientific notation (`e`) are floats.
Most arithmetic works seamlessly across both representations, and Lua's built-in `math.type` function reports whether a number is `"integer"` or `"float"`.

```moonscript
whole = 42               -- integer
decimal = 42.0           -- float
scientific = 1.5e3       -- 1500.0 (float)
hex = 0x2a               -- 42 (integer)
kind = math.type whole   -- "integer"
```

### Division, modulo, and exponentiation

Beyond `+`, `-`, and `*`, MoonScript provides two division operators, modulo (`%`), and exponentiation (`^`):

- **Float division (`/`)** always returns a float, even when both operands divide evenly (`10 / 2` evaluates to `5.0`).
- **Floor division (`//`)** divides and rounds toward negative infinity, returning an integer if both operands are integers or a float otherwise.
- **Modulo (`%`)** returns the remainder after floor division.
- **Exponentiation (`^`)** raises the left operand to the power of the right operand and always returns a float.

```moonscript
exact = 7 / 2       -- 3.5 (float)
quotient = 7 // 2   -- 3 (integer)
remainder = 7 % 2   -- 1 (integer)
power = 2 ^ 10      -- 1024.0 (float)
```

### Compound update assignments

When updating an existing variable, MoonScript supports compound assignment operators such as `+=`, `-=`, `*=`, `/=`, and `%=`.

```moonscript
score = 100
score += 25   -- 125
score -= 10   -- 115
score *= 2    -- 230
score /= 4    -- 57.5
```

Note that `//=` is not supported by MoonScript's parser, so write `x = x // 2` when updating with floor division.

### Bitwise operators

Lua 5.5 supports bitwise operations on integers: bitwise AND (`&`), bitwise OR (`|`), left shift (`<<`), right shift (`>>`), and unary bitwise NOT (`~`).
Floats with an exact integer value are converted to integers automatically, while floats with a fractional part raise an error.

```moonscript
flags = 0x05          -- 0101 in binary
masked = flags & 0x03  -- 1
combined = flags | 0x02 -- 7
shifted = 1 << 4       -- 16
inverted = ~0          -- -1 (all 64 bits flipped)
```

### The `math` library

Lua's built-in `math` table is always available and provides common numeric functions and constants.
Frequently used helpers include `math.abs`, `math.floor`, `math.ceil`, `math.min`, `math.max`, and `math.sqrt`, along with constants such as `math.huge` (infinity) and `math.maxinteger` (the largest 64-bit integer).

```moonscript
rounded_down = math.floor 3.9     -- 3
rounded_up = math.ceil 3.1        -- 4
distance = math.abs -12           -- 12
lowest = math.min 8, 3, 15        -- 3
hypotenuse = math.sqrt(3 ^ 2 + 4 ^ 2) -- 5.0
```

Remember that parenthesis-free calls swallow trailing arithmetic, so use parentheses when combining a `math` call with further operations (such as `math.floor(x) + 1`).
