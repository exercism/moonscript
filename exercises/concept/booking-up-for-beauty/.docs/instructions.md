# Instructions

In this exercise you will be working on an appointment scheduler for a beauty salon that opened on September 15th.

Appointments are stored as **timestamps**: whole numbers of seconds since 1 January 1970 UTC.
Unless a task says otherwise, work in UTC.

Your module returns a table with the functions `schedule`, `has_passed`, `is_afternoon`, `describe`, `anniversary`, `confirmation`, and `reschedule`.

## 1. Parse the appointment date

Implement `schedule(text)`, which takes the text of an appointment in the form `YYYY-MM-DD HH:MM:SS` and returns its timestamp, as a UTC time.

```moonscript
BookingUpForBeauty.schedule "2019-07-25 13:45:00"  -- 1564062300
```

## 2. Check if an appointment has passed

Implement `has_passed(timestamp, now)`, which returns `true` if the appointment is before `now`, which is also a timestamp.
An appointment that is exactly at `now` has not passed.

```moonscript
BookingUpForBeauty.has_passed 1564062300, 1564062301  -- true
BookingUpForBeauty.has_passed 1564062300, 1564062300  -- false
```

## 3. Check if an appointment is in the afternoon

Implement `is_afternoon(timestamp)`, which returns `true` if the appointment is at 12:00 or later, but before 18:00, in UTC.

```moonscript
BookingUpForBeauty.is_afternoon 1564062300  -- true (13:45)
BookingUpForBeauty.is_afternoon 1564012800  -- false (00:00)
```

## 4. Describe the time and date of the appointment

Implement `describe(timestamp)`, which returns a sentence about the appointment in UTC.
The sentence has the weekday name, the month name, the day with two digits, the year, and the 24-hour time.

```moonscript
BookingUpForBeauty.describe 1564062300
-- "You have an appointment on Thursday, July 25, 2019 at 13:45."
```

## 5. Return the anniversary date

Implement `anniversary(year)`, which returns the timestamp of the salon's anniversary, 15 September, in that year, at midnight UTC.

```moonscript
BookingUpForBeauty.anniversary 2019  -- 1568505600
```

## 6. Confirm in the client's time zone

Implement `confirmation(timestamp, zone)`, which returns a confirmation in the time zone `zone`, which is a name such as `"America/New_York"`.
It is like the sentence from task 4, but begins `Your appointment is on`, and ends with the short name of the time zone, followed by a period.

```moonscript
BookingUpForBeauty.confirmation 1564062300, "America/New_York"
-- "Your appointment is on Thursday, July 25, 2019 at 09:45 EDT."
```

## 7. Reschedule by days

Implement `reschedule(timestamp, zone, days)`, which moves the appointment `days` days later, and returns the new timestamp.
The appointment keeps the same clock time in `zone`, even if the clocks change in between.
A negative number of days moves the appointment earlier.

```moonscript
-- 10:00 in New York on 9 March 2024, the day before the clocks go forward
start = 1709996400
BookingUpForBeauty.reschedule start, "America/New_York", 2  -- 1710165600, which is 10:00 on 11 March
```
