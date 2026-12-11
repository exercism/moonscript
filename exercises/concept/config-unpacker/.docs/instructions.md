# Instructions

You look after the deployment tools for a team that runs many small services.
Each service is described by a configuration table, and the tools keep digging the same values out of those tables.
You will write a **Config Unpacker** that pulls out the settings and turns them into readable summaries.

The examples below call your functions through the table your module returns, written as `ConfigUnpacker.server_url` and so on.

## 1. Build a server URL

Implement `server_url(server)`, where `server` is a table with a `host` field and, optionally, `port` and `secure` fields.
It returns a URL in the form `<scheme>://<host>:<port>`.

- If `port` is missing, use `80`.
- The scheme is `https` if `secure` is `true` and `http` if `secure` is `false`.
- If `secure` is missing, treat it as `true`.

```moonscript
ConfigUnpacker.server_url {host: "example.com", port: 8080, secure: false}
-- "http://example.com:8080"

ConfigUnpacker.server_url {host: "example.com"}
-- "https://example.com:80"
```

## 2. Plan the failover route

Implement `failover_route(hosts)`, where `hosts` is a list of one or more host names in order of preference.
If the first (primary) host fails, the tools switch to the second (backup) host.
It returns the first two names in the form `<primary> -> <backup>`.
If there is no second host, use `none` as the backup.
Any further hosts are ignored.

```moonscript
ConfigUnpacker.failover_route {"alpha", "beta", "gamma"}  -- "alpha -> beta"
ConfigUnpacker.failover_route {"alpha"}                   -- "alpha -> none"
```

## 3. Summarize the database settings

Implement `database_summary(config)`, where `config` has this shape:

```moonscript
config = {
  name: "billing"
  database: {
    host: "db.internal"
    credentials: {user: "admin", password: "secret"}
    replicas: {"db-2", "db-3"}
  }
}
```

A replica is a copy of the database on another server.
The function returns a summary in the form `<name>: <user>@<host> (first replica: <replica>)`.
You can assume that every field shown above is present, and that there is at least one replica.
Try storing the top-level `name` in a variable with a more descriptive name as you destructure it.

```moonscript
ConfigUnpacker.database_summary config
-- "billing: admin@db.internal (first replica: db-2)"
```

## 4. Report a health check

Implement `health_report(check)`, where `check` is a function that takes no arguments and returns two values: a boolean and a table.
Your function calls `check` once and returns a message describing the result.

- When the check passes, `check` returns `true` and a table with `service` and `latency` fields.
  The message is `<service> is up (<latency> ms)`.
- When the check fails, `check` returns `false` and a table with `service` and `reason` fields.
  The message is `<service> is down: <reason>`.

```moonscript
passing = -> true, {service: "api", latency: 12}
failing = -> false, {service: "db", reason: "timeout"}

ConfigUnpacker.health_report passing  -- "api is up (12 ms)"
ConfigUnpacker.health_report failing  -- "db is down: timeout"
```

## 5. Describe a connection

Implement `describe_connection(name, options, retries)`.
`options` is a table with optional `host` and `port` fields, and the whole table may be left out.
It returns a description in the form `<name> -> <host>:<port> (retries: <retries>)`.

Use these defaults for anything that is missing:

- `host` is `localhost`.
- `port` is `5432`.
- `retries` is `3`.

Destructure the options table directly in the parameter list.

```moonscript
ConfigUnpacker.describe_connection "orders", {host: "db.internal", port: 6000}, 5
-- "orders -> db.internal:6000 (retries: 5)"

ConfigUnpacker.describe_connection "orders", {port: 6000}
-- "orders -> localhost:6000 (retries: 3)"

ConfigUnpacker.describe_connection "orders"
-- "orders -> localhost:5432 (retries: 3)"
```
