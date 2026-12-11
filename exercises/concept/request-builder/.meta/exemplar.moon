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

new_request = (method, url) ->
  with {}
    .method = method
    .url = url
    .headers = {}
    .query = {}

json_request = (url, payload) ->
  with request = new_request "POST", url
    .body = payload
    with request.headers
      ["content-type"] = "application/json"
      .accept = "application/json"

paginate = (request, page, per_page) ->
  with request.query
    .page = page
    .per_page = per_page
  request

search_request = (term, page) ->
  builder = with RequestBuilder "GET", "/search"
    \param "q", term
    \param "page", page
    \header "accept", "text/html"
  builder\build!

login_builder = (user) ->
  with RequestBuilder "POST", "/login"
    \param "user", user

{
  :RequestBuilder
  :new_request
  :json_request
  :paginate
  :search_request
  :login_builder
}
