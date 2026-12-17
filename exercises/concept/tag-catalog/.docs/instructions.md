# Instructions

You are working on the catalog of a small online shop.
An **item** is a table with these fields:

- `name`: the name of the item, such as `"pen"`.
- `price`: the price, as a number.
- `tags`: a list of text tags, such as `{"office", "blue"}`.

You use the Penlight modules `pl.List`, `pl.Set`, and `pl.tablex` for the tasks.
Your module returns a table with the functions `headline`, `affordable`, `total_price`, `shared_tags`, `all_tags`, `has_all_tags`, `snapshot`, `changed_fields`, and `with_defaults`.
The examples below call them as `Catalog.headline` and so on, and `items` is this list:

```moonscript
items = {
  {name: "pen", price: 3, tags: {"office", "blue"}}
  {name: "lamp", price: 25, tags: {"home", "office"}}
  {name: "mug", price: 8, tags: {"home", "blue", "gift"}}
}
```

## 1. Write the headline

Implement `headline(items, count)`, which returns the names of the first `count` items as one text, with `", "` between the names.
If there are fewer items than `count`, it uses all of them.

```moonscript
Catalog.headline items, 2  -- "pen, lamp"
Catalog.headline items, 0  -- ""
```

## 2. Find the affordable items

Implement `affordable(items, limit)`, which returns a list of the names of the items with a price up to and including `limit`.
The names are in the same order as the items.

```moonscript
Catalog.affordable items, 8  -- {"pen", "mug"}
Catalog.affordable items, 1  -- {}
```

## 3. Add up the prices

Implement `total_price(items)`, which returns the sum of the prices of all items.
The total of no items is `0`.

```moonscript
Catalog.total_price items  -- 36
Catalog.total_price {}     -- 0
```

## 4. Find the shared tags

Implement `shared_tags(first, second)`, which returns a set of the tags that both items have.

```moonscript
shared = Catalog.shared_tags items[1], items[2]
shared.office  -- true
shared.blue    -- nil
#shared        -- 1
```

## 5. Collect all the tags

Implement `all_tags(items)`, which returns a set of every tag that at least one item has.
The result for no items is an empty set.

```moonscript
tags = Catalog.all_tags items
tags.gift  -- true
#tags      -- 4
```

## 6. Check the required tags

Implement `has_all_tags(item, wanted)`, which returns `true` when the item has every tag in the list `wanted`, and `false` when it does not.
An item has all the tags when no tag is wanted.

```moonscript
Catalog.has_all_tags items[3], {"home", "gift"}    -- true
Catalog.has_all_tags items[3], {"home", "office"}  -- false
Catalog.has_all_tags items[3], {}                  -- true
```

## 7. Take a snapshot

Before an editor changes an item, the shop saves a copy of it.
Implement `snapshot(item)`, which returns a copy of the item.
The copy has the same content, but it shares no table with the item, so changes to the item do not change the copy, and the other way around.

```moonscript
item = {name: "pen", price: 3, tags: {"office"}}
saved = Catalog.snapshot item

item.tags[1] = "home"
saved.tags[1]  -- "office"
```

## 8. Find the changed fields

An item can have a `details` table, with fields such as `color` and `size`, and `size` can hold a table.
Implement `changed_fields(before, after)`, which takes two details tables and returns a sorted list of the names of the fields that are different, in alphabetical order.
A field is different when it has a new value, when it was added, or when it was removed.
A field that holds a table is different only when the content of the table is different.
Two separate tables with the same content are not different.

```moonscript
before = {color: "blue", stock: 4, size: {w: 4, h: 2}}
after = {color: "blue", stock: 3, size: {w: 4, h: 2}, weight: 10}

Catalog.changed_fields before, after  -- {"stock", "weight"}
```

## 9. Fill in the defaults

Implement `with_defaults(details, defaults)`, which returns a new table with all the fields of `defaults` and of `details`.
When both have a field, the value of `details` is used.
The tables `details` and `defaults` do not change.

```moonscript
defaults = {color: "grey", stock: 0}
result = Catalog.with_defaults {color: "blue"}, defaults

result.color  -- "blue"
result.stock  -- 0
```
