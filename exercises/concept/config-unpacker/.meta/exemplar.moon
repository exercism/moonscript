server_url = (server) ->
  {:host, :port, :secure} = server
  port or= 80
  secure = true if secure == nil
  scheme = if secure then "https" else "http"
  "#{scheme}://#{host}:#{port}"

failover_route = (hosts) ->
  {primary, backup} = hosts
  backup or= "none"
  "#{primary} -> #{backup}"

database_summary = (config) ->
  {name: service, database: {:host, credentials: {:user}, replicas: {replica}}} = config
  "#{service}: #{user}@#{host} (first replica: #{replica})"

health_report = (check) ->
  ok, {:service, :latency, :reason} = check!
  if ok
    "#{service} is up (#{latency} ms)"
  else
    "#{service} is down: #{reason}"

describe_connection = (name, {:host, :port} = {}, retries = 3) ->
  host or= "localhost"
  port or= 5432
  "#{name} -> #{host}:#{port} (retries: #{retries})"

{
  :server_url
  :failover_route
  :database_summary
  :health_report
  :describe_connection
}
