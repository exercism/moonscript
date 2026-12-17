List = require 'pl.List'
Set = require 'pl.Set'
tablex = require 'pl.tablex'

-- Task 1: Write the headline
headline = (items, count) ->
  -- Return the names of the first `count` items, joined with ", ".

-- Task 2: Find the affordable items
affordable = (items, limit) ->
  -- Return a list of the names of the items with a price up to the limit.

-- Task 3: Add up the prices
total_price = (items) ->
  -- Return the sum of the prices of the items.

-- Task 4: Find the shared tags
shared_tags = (first, second) ->
  -- Return a set of the tags that both items have.

-- Task 5: Collect all the tags
all_tags = (items) ->
  -- Return a set of every tag that at least one item has.

-- Task 6: Check the required tags
has_all_tags = (item, wanted) ->
  -- Return true if the item has every tag in the list `wanted`.

-- Task 7: Take a snapshot
snapshot = (item) ->
  -- Return a copy of the item that does not share any table with it.

-- Task 8: Find the changed fields
changed_fields = (before, after) ->
  -- Return a sorted list of the names of the fields that have a different value.

-- Task 9: Fill in the defaults
with_defaults = (details, defaults) ->
  -- Return a new table with the defaults, and the values of details on top.

{:headline, :affordable, :total_price, :shared_tags, :all_tags,
 :has_all_tags, :snapshot, :changed_fields, :with_defaults}
