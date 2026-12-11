-- This class is provided, and you do not need to change it.
-- The methods `header` and `param` do not return the builder.
class RequestBuilder
  new: (@method, @url) =>
    @headers = {}
    @query = {}

  header: (name, value) =>
    @headers[name] = value

  param: (name, value) =>
    @query[name] = value

  build: =>
    {method: @method, url: @url, headers: @headers, query: @query}

-- Task 1: Start a request
new_request = (method, url) ->
  -- Return a request table with empty headers and query tables.

-- Task 2: Prepare a JSON request
json_request = (url, payload) ->
  -- Return a POST request with a body and the two JSON headers.

-- Task 3: Add paging
paginate = (request, page, per_page) ->
  -- Set the query parameters of the request, and return the request.

-- Task 4: Search
search_request = (term, page) ->
  -- Use a RequestBuilder to make the search request, and return the built request.

-- Task 5: Log in
login_builder = (user) ->
  -- Return a RequestBuilder for the login request, without building it.

{
  :RequestBuilder
  :new_request
  :json_request
  :paginate
  :search_request
  :login_builder
}
