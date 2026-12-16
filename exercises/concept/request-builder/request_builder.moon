RequestBuilder = require "builder"

-- Task 1: Start a request
new_request = (method, url) ->
  -- Return a plain request table with empty headers and query tables (do not use RequestBuilder).

-- Task 2: Prepare a JSON request
json_request = (url, payload) ->
  -- Return a plain POST request table with a body and the two JSON headers (do not use RequestBuilder).

-- Task 3: Add paging
paginate = (request, page, per_page) ->
  -- Set the query parameters of the request (do not use RequestBuilder), and return the request.

-- Task 4: Search
search_request = (term, page) ->
  -- Use RequestBuilder to make the search request, and return the built request.

-- Task 5: Log in
login_builder = (user) ->
  -- Use RequestBuilder to return a builder for the login request, without building it.

{
  :new_request
  :json_request
  :paginate
  :search_request
  :login_builder
}
