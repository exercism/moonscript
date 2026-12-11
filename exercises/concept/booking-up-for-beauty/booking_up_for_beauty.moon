tz = require "tz"

-- Task 1: Parse the appointment date
schedule = (text) ->
  -- Return the UTC timestamp of text such as "2019-07-25 13:45:00".

-- Task 2: Check if an appointment has passed
has_passed = (timestamp, now) ->
  -- Return true if the appointment is before now.

-- Task 3: Check if an appointment is in the afternoon
is_afternoon = (timestamp) ->
  -- Return true if the UTC time is from 12:00 up to, but not including, 18:00.

-- Task 4: Describe the time and date of the appointment
describe = (timestamp) ->
  -- Return a sentence about the appointment, in UTC.

-- Task 5: Return the anniversary date
anniversary = (year) ->
  -- Return the timestamp of 15 September at midnight UTC.

-- Task 6: Confirm in the client's time zone
confirmation = (timestamp, zone) ->
  -- Return a sentence about the appointment, in the given time zone.

-- Task 7: Reschedule by days
reschedule = (timestamp, zone, days) ->
  -- Return the timestamp of the same clock time in the zone, that many days later.

{
  :schedule
  :has_passed
  :is_afternoon
  :describe
  :anniversary
  :confirmation
  :reschedule
}
