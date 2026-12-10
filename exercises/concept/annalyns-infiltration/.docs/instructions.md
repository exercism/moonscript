# Instructions

In this exercise, you'll be implementing the quest logic for a new RPG game a friend is developing.
The game's main character is Annalyn, a brave girl with a fierce and loyal pet dog.
Unfortunately, disaster strikes, as her best friend was kidnapped while searching for berries in the forest.
Annalyn will try to find and free her best friend, optionally taking her dog with her on this quest.

After some time spent following her best friend's trail, she finds the camp in which her best friend is imprisoned.
It turns out there are two kidnappers: a mighty knight and a cunning archer.

Having found the kidnappers, Annalyn considers which of the following actions she can engage in:

- **Fast attack**: a fast attack can be made if the **knight** is **_sleeping_**, as it takes time for him to get his armor on, so he will be vulnerable.
- **Spy**: the group can be spied upon if **at least one** of them is **_awake_**.
  Otherwise, spying is a waste of time.
- **Signal prisoner**: the prisoner can be signalled using bird sounds if the **prisoner** is **_awake_** and the **archer** is **_sleeping_**, as archers are trained in bird signaling so they could intercept the message.
- **Free prisoner**: Annalyn can try sneaking into the camp to free the prisoner.
  This is a risky thing to do and can only succeed in one of two ways:
  - If Annalyn has her **pet dog** with her she can rescue the prisoner if the **archer** is **_sleeping_**.
    The knight is scared of the dog and the archer will not have time to get ready before Annalyn and the prisoner can escape.
  - If Annalyn does **not** have her pet dog then she and the prisoner must be very sneaky!
    Annalyn can free the prisoner if the **prisoner** is **_awake_** and the **knight** and **archer** are both **_sleeping_**, but if the **prisoner** is **_sleeping_** they can't be rescued: the prisoner would be startled by Annalyn's sudden appearance and wake up the knight and archer.

You have five tasks: implement the four action predicates and determine the mission's codename with a fallback default.

## 1. Check if a fast attack can be made

Implement the `can_fast_attack` function that takes a boolean value which indicates if the knight is awake (`knight_is_awake`).
This function returns a boolean value that indicates if a fast attack can be made based on the state of the knight.

```moonscript
knight_is_awake = true
can_fast_attack knight_is_awake
-- => false
```

## 2. Check if the group can be spied upon

Implement the `can_spy` function that takes three boolean values, indicating if the knight (`knight_is_awake`), archer (`archer_is_awake`), and the prisoner (`prisoner_is_awake`), respectively, are awake.
The function returns a boolean value that indicates if the group can be spied upon, based on the state of the three characters.

```moonscript
knight_is_awake = false
archer_is_awake = true
prisoner_is_awake = false
can_spy knight_is_awake, archer_is_awake, prisoner_is_awake
-- => true
```

## 3. Check if the prisoner can be signalled

Implement the `can_signal_prisoner` function that takes two boolean values, indicating if the archer (`archer_is_awake`) and the prisoner (`prisoner_is_awake`), respectively, are awake.
The function returns a boolean value that indicates if the prisoner can be signalled, based on the state of the two characters.

```moonscript
archer_is_awake = false
prisoner_is_awake = true
can_signal_prisoner archer_is_awake, prisoner_is_awake
-- => true
```

## 4. Check if the prisoner can be freed

Implement the `can_free_prisoner` function that takes four boolean values.
The first three parameters indicate if the knight (`knight_is_awake`), archer (`archer_is_awake`), and the prisoner (`prisoner_is_awake`), respectively, are awake.
The last parameter indicates if Annalyn's pet dog is present (`pet_dog_is_present`).
The function returns a boolean value that indicates if the prisoner can be freed based on the state of the three characters and Annalyn's pet dog presence.

```moonscript
knight_is_awake = false
archer_is_awake = true
prisoner_is_awake = false
pet_dog_is_present = false
can_free_prisoner knight_is_awake, archer_is_awake, prisoner_is_awake, pet_dog_is_present
-- => false
```

## 5. Determine the mission codename

Implement the `mission_codename` function that takes a `codename` value (a string, `nil`, or `false`) and returns it, falling back to `"Operation Dawn"` when `codename` is falsy (`nil` or `false`).
Note that in MoonScript and Lua, an empty string `""` is truthy and should be returned as-is.

```moonscript
mission_codename "Shadow"   -- => "Shadow"
mission_codename nil        -- => "Operation Dawn"
mission_codename ""         -- => ""
```
