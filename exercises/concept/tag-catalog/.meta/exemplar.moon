List = require 'pl.List'
Set = require 'pl.Set'
tablex = require 'pl.tablex'

name_of = (item) -> item.name

headline = (items, count) ->
  List(items)\slice(1, count)\map(name_of)\join ', '

affordable = (items, limit) ->
  List(items)\filter((item) -> item.price <= limit)\map name_of

total_price = (items) ->
  return 0 if #items == 0

  List(items)\map((item) -> item.price)\reduce (a, b) -> a + b

shared_tags = (first, second) ->
  Set(first.tags) * Set(second.tags)

all_tags = (items) ->
  return Set! if #items == 0

  List(items)\map((item) -> Set item.tags)\reduce (a, b) -> a + b

has_all_tags = (item, wanted) ->
  Set(wanted) < Set(item.tags)

snapshot = (item) ->
  tablex.deepcopy item

changed_fields = (before, after) ->
  fields = tablex.keys tablex.merge before, after, true
  changed = fields\filter (field) -> not tablex.deepcompare before[field], after[field]
  changed\sort!

with_defaults = (details, defaults) ->
  tablex.merge defaults, details, true

{:headline, :affordable, :total_price, :shared_tags, :all_tags,
 :has_all_tags, :snapshot, :changed_fields, :with_defaults}
