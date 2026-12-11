tz = require "tz"

schedule = (text) ->
  fields =
    year: tonumber text\sub(1, 4)
    month: tonumber text\sub(6, 7)
    day: tonumber text\sub(9, 10)
    hour: tonumber text\sub(12, 13)
    min: tonumber text\sub(15, 16)
    sec: tonumber text\sub(18, 19)
  tz.time fields, "UTC"

has_passed = (timestamp, now) ->
  os.difftime(now, timestamp) > 0

is_afternoon = (timestamp) ->
  hour = os.date("!*t", timestamp).hour
  12 <= hour and hour < 18

describe = (timestamp) ->
  os.date "!You have an appointment on %A, %B %d, %Y at %H:%M.", timestamp

anniversary = (year) ->
  tz.time {year: year, month: 9, day: 15, hour: 0}, "UTC"

confirmation = (timestamp, zone) ->
  _, _, name = tz.info timestamp, zone
  "Your appointment is on #{tz.date '%A, %B %d, %Y at %H:%M', timestamp, zone} #{name}."

reschedule = (timestamp, zone, days) ->
  fields = tz.date "*t", timestamp, zone
  fields.day += days
  tz.time fields, zone

{
  :schedule
  :has_passed
  :is_afternoon
  :describe
  :anniversary
  :confirmation
  :reschedule
}
