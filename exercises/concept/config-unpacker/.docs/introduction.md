# Introduction

## Destructuring

**Destructuring** copies values out of a table and into variables in a single step.
Write the shape of the table on the left side of `=`, with variable names where you want the values to go.

### Destructuring by key

Use `{:key}` to create a variable with the same name as a table key:

```moonscript
server = {host: "localhost", port: 8080, secure: false}

{:host, :port} = server
-- host is "localhost", port is 8080
```

`{:host, :port} = server` is shorthand for these two lines:

```moonscript
host = server.host
port = server.port
```

You only list the keys you need.

To store a value under a different variable name, write `key: name`.
This reads the field `key` into a new variable called `name`:

```moonscript
server = {host: "localhost", port: 8080}

{host: address} = server
-- address is "localhost"
```

A key that is not in the table produces `nil`.
To supply a fallback value, use `or=` on the line after the destructuring.
Because `or=` also replaces `false`, don't use it for a field where `false` is a valid value:

```moonscript
server = {host: "localhost"}

{:host, :port} = server
port or= 80
-- port is 80
```

For a field where `false` is valid, check for `nil` instead, as in `secure = true if secure == nil`.

### Destructuring by position

For a sequence, put plain variable names (no colons) inside `{ }`.
They receive the elements at index 1, 2, and so on.
Extra elements, such as `12` here, are ignored:

```moonscript
point = {3, 7, 12}

{x, y} = point
-- x is 3, y is 7
```

### Nested destructuring

Patterns can be nested to reach into tables inside tables:

```moonscript
service = {
  name: "api"
  server: {host: "example.com", ports: {80, 443}}
}

{:name, server: {:host, ports: {http, https}}} = service
-- name is "api", host is "example.com", http is 80, https is 443
```

Here `server:` and `ports:` only show the path to follow; they do not create variables named `server` or `ports`.

Every table along the path must exist.
If one is missing, your program stops with the error `attempt to index a nil value`.
This happens because you cannot read a field from `nil`.
If a nested table is optional, destructure it in a second step with a fallback:

```moonscript
service = {name: "worker"}

{:server} = service
{:host} = server or {}
-- host is nil
```

### Destructuring multiple return values

When a function returns several values, you can destructure any of them.
Just write a pattern in place of that value's variable name.

```moonscript
fetch = -> true, {user: "ada", id: 7}

ok, {:user, :id} = fetch!
-- ok is true, user is "ada", id is 7
```

The value you destructure must be a table.
If a function can return `nil` in that position (for example `false, nil` on failure), capture it in a plain variable, check the status, and then destructure it.

### Destructuring function parameters

A parameter can be a pattern too.
The caller passes one table, and the function body receives its fields as variables:

```moonscript
address = ({:host, :port}) -> "#{host}:#{port}"

address {host: "localhost", port: 8080}  -- "localhost:8080"
```

Destructured parameters can be mixed with ordinary parameters, including ones with default values:

```moonscript
describe_service = (name, {:host, :port}, retries = 3) ->
  "#{name} at #{host}:#{port}, #{retries} retries"

describe_service "api", {host: "localhost", port: 80}
-- "api at localhost:80, 3 retries"
```

To let the caller leave out the whole table, give the pattern a default, such as `= {}`.
This default is used only when the argument is missing or `nil`.
Fields missing from the table are still `nil`, so fill them in with `or=`:

```moonscript
address = ({:host, :port} = {}) ->
  host or= "localhost"
  port or= 80
  "#{host}:#{port}"

address!               -- "localhost:80"
address {port: 8080}   -- "localhost:8080"
```
