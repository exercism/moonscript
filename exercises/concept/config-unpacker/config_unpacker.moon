-- Task 1: Build a server URL
server_url = (server) ->
  -- Take the host, port, and secure fields out of `server`, apply the
  -- fallbacks, and return a "<scheme>://<host>:<port>" string.

-- Task 2: Plan the failover route
failover_route = (hosts) ->
  -- Take the first two names out of the `hosts` list and return
  -- a "<primary> -> <backup>" string.

-- Task 3: Summarize the database settings
database_summary = (config) ->
  -- Reach into the nested tables of `config` and return
  -- a "<name>: <user>@<host> (first replica: <replica>)" string.

-- Task 4: Report a health check
health_report = (check) ->
  -- Call `check`, unpack both of its return values, and return
  -- a message saying whether the service is up or down.

-- Task 5: Describe a connection
describe_connection = (name, options, retries) ->
  -- Replace `options` with a pattern that unpacks the host and port,
  -- add the defaults, and return
  -- a "<name> -> <host>:<port> (retries: <retries>)" string.

{
  :server_url
  :failover_route
  :database_summary
  :health_report
  :describe_connection
}
