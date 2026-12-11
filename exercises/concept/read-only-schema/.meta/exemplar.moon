with_defaults = (defaults, values = {}) ->
  setmetatable values, {__index: defaults}

defaults_of = (tbl) ->
  meta = getmetatable tbl
  meta and meta.__index

is_default = (tbl, key) ->
  rawget(tbl, key) == nil and tbl[key] != nil

lazy = (compute) ->
  setmetatable {}, {
    __index: (tbl, key) ->
      value = compute key
      rawset tbl, key, value
      value
  }

record = (validators) ->
  data = {}
  setmetatable {}, {
    __index: data
    __newindex: (tbl, key, value) ->
      validate = validators[key]
      error "unknown field #{key}" unless validate
      error "invalid value for #{key}" unless validate value
      data[key] = value
  }

read_only = (tbl) ->
  setmetatable {}, {
    __index: tbl
    __newindex: ->
      error "table is read-only"
  }

{
  :with_defaults
  :defaults_of
  :is_default
  :lazy
  :record
  :read_only
}
