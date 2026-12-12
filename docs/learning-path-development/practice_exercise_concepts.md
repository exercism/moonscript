# Practice Exercise Concept Worksheet

Judgements behind the `practices` and `prerequisites` entries in `config.json`.
`Needs` is what a student must know to solve the exercise.
`Relevant` is every concept the exercise would be a good practice for, not only the assigned one.
These judgements come mainly from the reference solutions, with stubs and tests checked where they mattered.
Difficulty and assignments are in `config.json`.

| Exercise | Needs | Relevant | Reason |
| --- | --- | --- | --- |
| `darts` | `conditionals` | `numbers`, `conditionals` | Picks a score from distance bands. |
| `leap` | `numbers`, `booleans` | `numbers`, `booleans` | Combines remainder tests with `and`, `or` and `not`. |
| `raindrops` | `conditionals` | `strings`, `conditionals` | Independent conditions that build up a string. |
| `two-fer` | `functions` | `strings`, `functions` | A default argument, and interpolation into a greeting. |
| `eliuds-eggs` | `loops` | `numbers`, `loops` | Loops over the bits of a number. |
| `grains` | `error-handling` | `numbers`, `error-handling` | Range checks that raise errors, and large powers of two. |
| `hamming` | `loops`, `error-handling` | `strings`, `loops`, `error-handling` | Compares two strings position by position and rejects unequal lengths. |
| `isogram` | `key-value-tables` | `strings`, `key-value-tables` | Tracks seen letters in a lookup table. |
| `line-up` | `conditionals` | `strings`, `conditionals` | Chooses an ordinal suffix. |
| `nucleotide-count` | `key-value-tables`, `error-handling` | `key-value-tables`, `error-handling` | Counts into a table and rejects unknown keys. |
| `pangram` | `key-value-tables` | `strings`, `key-value-tables` | Tracks seen letters in a lookup table. |
| `resistor-color` | `sequences` | `sequences`, `loops` | Finds a value's position in a sequence. |
| `resistor-color-duo` | `loops` | `sequences`, `loops` | Looks up two positions and combines them. |
| `rna-transcription` | `key-value-tables` | `strings`, `key-value-tables` | Maps each character through a lookup table. |
| `strain` | `closures` | `functions`, `list-comprehensions`, `closures` | Takes a predicate function as an argument. |
| `sum-of-multiples` | `loops` | `numbers`, `loops` | Nested loops with `continue` and `break`. |
| `triangle` | `functions` | `booleans`, `conditionals`, `functions` | Boolean predicates that share a validity helper. |
| `acronym` | `lua-patterns` | `strings`, `lua-patterns` | Splits a phrase into words. |
| `all-your-base` | `loops`, `error-handling` | `numbers`, `loops`, `error-handling`, `destructuring` | Converts between bases from an options table, with validation. |
| `anagram` | `list-comprehensions` | `strings`, `list-comprehensions` | Filters candidates by their sorted letters. |
| `armstrong-numbers` | `loops` | `numbers`, `loops` | Works through a number's digits. |
| `atbash-cipher` | `lua-patterns` | `strings`, `lua-patterns` | Cleans, substitutes and groups text. |
| `bank-account` | `error-handling`, `classes` | `error-handling`, `classes` | A stateful object that rejects invalid operations. |
| `binary-search` | `loops`, `error-handling` | `sequences`, `loops`, `error-handling` | Narrows an index range and reports a missing value. |
| `bob` | `conditionals` | `strings`, `conditionals`, `lua-patterns` | Classifies a sentence by several text tests. |
| `bottle-song` | `loops` | `strings`, `loops` | Builds verses in a descending loop. |
| `clock` | `string-formatting`, `classes` | `string-formatting`, `destructuring`, `classes`, `class-metamethods` | A value class with zero-padded string conversion. |
| `collatz-conjecture` | `loops`, `error-handling` | `numbers`, `loops`, `error-handling` | Loops until a condition holds, rejecting bad input. |
| `dnd-character` | `key-value-tables` | `numbers`, `loops`, `key-value-tables` | Rolls dice and builds a table of ability scores. |
| `difference-of-squares` | `numbers` | `numbers` | Closed-form arithmetic is enough. |
| `etl` | `table-comprehensions` | `key-value-tables`, `table-comprehensions` | Inverts a mapping from scores to letters. |
| `high-scores` | `classes` | `sequences`, `list-comprehensions`, `closures`, `classes` | A class that filters and sorts a list of scores. |
| `house` | `list-comprehensions` | `strings`, `sequences`, `list-comprehensions` | Assembles cumulative verses from a list. |
| `markdown` | `lua-patterns` | `strings`, `lua-patterns` | Recognises and replaces markup. |
| `matrix` | `list-comprehensions` | `strings`, `list-comprehensions`, `lua-patterns` | Parses rows and extracts columns. |
| `micro-blog` | `utf8-strings` | `utf8-strings` | Truncates by characters rather than bytes. |
| `perfect-numbers` | `loops`, `error-handling` | `numbers`, `loops`, `error-handling` | Sums factors and classifies the result. |
| `phone-number` | `error-handling`, `lua-patterns` | `strings`, `error-handling`, `lua-patterns` | Cleans input and raises a specific error for each problem. |
| `prime-factors` | `loops` | `numbers`, `sequences`, `loops` | Repeated division, collecting the results. |
| `protein-translation` | `key-value-tables`, `error-handling` | `strings`, `key-value-tables`, `error-handling` | Looks up codons and stops or fails as required. |
| `proverb` | `list-comprehensions` | `sequences`, `list-comprehensions` | Builds one line from each adjacent pair. |
| `queen-attack` | `error-handling`, `classes` | `error-handling`, `classes` | Validated objects compared by position. |
| `resistor-color-trio` | `loops` | `numbers`, `sequences`, `loops`, `functions` | Converts colour positions into a scaled value. |
| `reverse-string` | `utf8-strings` | `strings`, `utf8-strings` | Reverses characters that may be more than one byte. |
| `rotational-cipher` | `closures` | `strings` | Shifts character codes. |
| `scrabble-score` | `key-value-tables` | `loops`, `key-value-tables` | Sums values from a lookup table. |
| `secret-handshake` | `loops` | `numbers`, `sequences`, `loops` | Tests bits and builds an ordered list. |
| `space-age` | `key-value-tables`, `error-handling` | `numbers`, `key-value-tables`, `error-handling` | Looks up an orbital period and rejects unknown planets. |
| `square-root` | `numbers` | `numbers` | The `math` library or plain arithmetic is enough. |
| `allergies` | `table-comprehensions` | `numbers`, `list-comprehensions`, `table-comprehensions` | Indexes allergens by bit position and filters them. |
| `diamond` | `loops` | `strings`, `loops` | Builds padded, mirrored lines. |
| `flatten-array` | `loops` | `sequences`, `loops`, `functions` | Recursion over nested sequences. |
| `food-chain` | `key-value-tables` | `strings`, `loops`, `key-value-tables` | Cumulative verses driven by a lookup table. |
| `grade-school` | `table-comprehensions`, `classes` | `key-value-tables`, `table-comprehensions`, `destructuring`, `classes` | Maintains a roster keyed by name. |
| `isbn-verifier` | `loops` | `strings`, `loops` | Validates and sums characters. |
| `kindergarten-garden` | `classes` | `strings`, `list-comprehensions`, `classes` | Indexes into a diagram by student. |
| `largest-series-product` | `loops`, `error-handling` | `numbers`, `loops`, `error-handling` | Sliding products with input validation. |
| `linked-list` | `classes` | `classes` | Nodes and links held by a class. |
| `list-ops` | `closures` | `loops`, `functions`, `closures` | Writes map, filter and fold with function arguments. |
| `luhn` | `loops` | `strings`, `loops` | Sums digits from the right. |
| `nth-prime` | `loops`, `error-handling` | `numbers`, `loops`, `error-handling`, `coroutines` | Generates candidates until the nth prime. |
| `pascals-triangle` | `list-comprehensions` | `loops`, `list-comprehensions` | Each row is built from the one before. |
| `prism` | `key-value-tables` | `numbers`, `loops`, `key-value-tables`, `destructuring` | Unpacks records while tracing a path. |
| `rational-numbers` | `destructuring` | `numbers`, `destructuring` | Unpacks numerator and denominator pairs. |
| `robot-name` | `error-handling`, `classes` | `error-handling`, `classes` | Objects that draw unique names from a shared pool. |
| `robot-simulator` | `classes` | `key-value-tables`, `destructuring`, `classes` | Position and heading with turn lookup tables. |
| `roman-numerals` | `key-value-tables` | `sequences`, `loops`, `destructuring` | Walks an ordered list of value and symbol pairs. |
| `run-length-encoding` | `loops` | `strings`, `loops`, `lua-patterns` | Scans runs of characters. |
| `saddle-points` | `key-value-tables` | `sequences`, `loops` | Row maxima and column minima of a grid. |
| `save-the-cow` | `error-handling`, `classes` | `error-handling`, `classes` | A game whose state changes with each guess. |
| `series` | `error-handling`, `closures` | `strings`, `error-handling`, `iterators`, `closures` | The tests consume the slices through an iterator. |
| `sieve` | `list-comprehensions` | `sequences`, `loops`, `list-comprehensions` | Marks composites and collects what remains. |
| `split-second-stopwatch` | `error-handling`, `string-formatting`, `classes` | `error-handling`, `string-formatting`, `classes` | A state machine with formatted times. |
| `sublist` | `loops` | `sequences`, `loops` | Compares sequences element by element. |
| `transpose` | `list-comprehensions`, `string-formatting` | `strings`, `list-comprehensions`, `string-formatting` | Pads lines and reads down the columns. |
| `twelve-days` | `list-comprehensions` | `sequences`, `loops`, `list-comprehensions` | Cumulative verses from lists. |
| `two-bucket` | `error-handling`, `classes` | `loops`, `error-handling`, `classes` | Simulates two stateful objects. |
| `word-count` | `lua-patterns` | `key-value-tables`, `lua-patterns` | Extracts words and tallies them. |
| `yacht` | `key-value-tables`, `closures` | `conditionals`, `key-value-tables`, `closures` | Dispatches a scoring function by category. |
| `affine-cipher` | `error-handling`, `closures` | `numbers`, `strings`, `loops`, `error-handling` | Modular arithmetic over characters. |
| `baffling-birthdays` | `date-and-time` | `numbers`, `key-value-tables`, `date-and-time` | Generates random dates and looks for repeats. |
| `binary-search-tree` | `classes` | `classes` | A recursive class holding child nodes. |
| `camicia` | `key-value-tables` | `sequences`, `loops`, `key-value-tables` | Simulates a card game and detects repeated states. |
| `circular-buffer` | `classes` | `error-handling`, `classes` | A fixed-size buffer with read and write positions. |
| `game-of-life` | `list-comprehensions` | `sequences`, `loops`, `list-comprehensions` | Counts neighbours to build the next grid. |
| `crypto-square` | `list-comprehensions`, `string-formatting` | `strings`, `list-comprehensions`, `string-formatting` | Arranges text into padded columns. |
| `custom-set` | `table-comprehensions`, `class-metamethods` | `key-value-tables`, `table-comprehensions`, `classes`, `class-metamethods` | Set operations exposed as operators. |
| `flower-field` | `loops` | `strings`, `loops` | Counts neighbours in a grid of characters. |
| `gigasecond` | `date-and-time` | `date-and-time` | Parses, adds to and formats a timestamp. |
| `grep` | `lua-patterns` | `closures`, `lua-patterns` | Matches file lines according to option flags. |
| `killer-sudoku-helper` | `destructuring` | `list-comprehensions`, `destructuring` | Recursive combinations from an options table. |
| `knapsack` | `table-comprehensions` | `loops`, `table-comprehensions` | Dynamic programming over a table. |
| `matching-brackets` | `key-value-tables` | `sequences`, `loops`, `key-value-tables` | A stack with a lookup of matching pairs. |
| `meetup` | `destructuring`, `date-and-time` | `conditionals`, `destructuring`, `date-and-time` | Finds a weekday within a month. |
| `ocr-numbers` | `key-value-tables`, `error-handling` | `strings`, `key-value-tables`, `error-handling`, `list-comprehensions` | Recognises digits from fixed-size blocks. |
| `pig-latin` | `lua-patterns` | `lua-patterns`, `re-parsing` | Rules keyed on how a word begins. |
| `pythagorean-triplet` | `loops` | `numbers`, `loops` | Searches for integer solutions. |
| `relative-distance` | `table-comprehensions` | `loops`, `key-value-tables`, `table-comprehensions` | Builds a family graph and walks it. |
| `simple-cipher` | `table-comprehensions`, `classes` | `strings`, `classes` | A keyed encoder object. |
| `simple-linked-list` | `error-handling`, `classes` | `error-handling`, `classes` | Nodes held by a class. |
| `spiral-matrix` | `list-comprehensions` | `sequences`, `loops` | Fills a grid while changing direction. |
| `state-of-tic-tac-toe` | `loops`, `error-handling` | `numbers`, `conditionals`, `loops`, `error-handling` | Encodes boards and rejects impossible ones. |
| `swift-scheduling` | `lua-patterns`, `date-and-time` | `conditionals`, `lua-patterns`, `date-and-time` | Computes delivery dates from codes. |
| `tournament` | `string-formatting`, `lua-patterns`, `class-metamethods` | `key-value-tables`, `string-formatting`, `classes`, `lua-patterns`, `class-metamethods` | Records results and prints a ranked, aligned table. |
| `variable-length-quantity` | `loops`, `error-handling` | `numbers`, `loops`, `error-handling` | Packs integers into bytes with bit operations. |
| `change` | `loops`, `error-handling` | `loops`, `key-value-tables`, `error-handling` | Dynamic programming over coin amounts. |
| `complex-numbers` | `class-metamethods` | `numbers`, `classes`, `class-metamethods` | Arithmetic on a value class. |
| `intergalactic-transmission` | `loops`, `error-handling`, `string-formatting` | `numbers`, `loops`, `error-handling`, `string-formatting` | Bit streams with parity and hexadecimal output. |
| `palindrome-products` | `key-value-tables`, `error-handling` | `numbers`, `loops`, `error-handling` | Searches products within bounds. |
| `rail-fence-cipher` | `coroutines` | `strings`, `loops`, `coroutines` | A cycling sequence of rails. |
| `say-numbers` | `error-handling` | `numbers`, `conditionals`, `functions`, `error-handling` | Recursively names groups of digits. |
| `wordy` | `error-handling`, `re-parsing` | `error-handling`, `lua-patterns`, `re-parsing` | Parses and evaluates an arithmetic question. |
| `book-store` | `key-value-tables`, `closures` | `loops`, `key-value-tables`, `closures` | Searches for the cheapest grouping. |
| `dominoes` | `key-value-tables` | `sequences`, `loops`, `functions` | Backtracking over remaining pieces. |
| `poker` | `class-metamethods` | `list-comprehensions`, `classes`, `class-metamethods`, `penlight` | Comparable card and hand classes. |
| `rectangles` | `class-metamethods` | `list-comprehensions`, `classes`, `class-metamethods` | Vertices compared for equality while counting shapes. |
| `rest-api` | `classes`, `lua-patterns` | `key-value-tables`, `classes` | Routes requests and updates nested records. |
| `satellite` | `key-value-tables`, `error-handling` | `sequences`, `key-value-tables`, `error-handling` | Recursively rebuilds a tree from two traversals. |
| `word-search` | `classes` | `strings`, `loops`, `classes` | Scans a grid in eight directions. |
| `alphametics` | `table-comprehensions`, `lua-patterns` | `loops`, `key-value-tables`, `closures` | Backtracking search over digit assignments. |
| `connect` | `destructuring` | `sequences`, `loops`, `destructuring` | Searches a grid for a path. |
| `forth` | `error-handling`, `classes` | `key-value-tables`, `error-handling`, `closures`, `classes` | An interpreter with a table of operations. |
| `react` | `inheritance` | `closures`, `classes`, `inheritance` | Two kinds of cell that share a base class. |
| `sgf-parsing` | `error-handling`, `table-comprehensions`, `re-parsing` | `error-handling`, `table-comprehensions`, `re-parsing` | A recursive grammar that produces a tree. |
| `zebra-puzzle` | `iterators`, `destructuring` | `list-comprehensions`, `iterators`, `destructuring`, `penlight` | Searches permutations, unpacking each one. |
