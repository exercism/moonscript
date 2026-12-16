# Instructions

You are writing the part of a web client that prepares requests.
A **request** is a table with these fields:

- `method`: the HTTP method, such as `"GET"`.
- `url`: the address, such as `"/search"`.
- `headers`: a table of header names and their values.
- `query`: a table of query parameter names and their values.

Your module returns a table with the functions `new_request`, `json_request`, `paginate`, `search_request`, and `login_builder`.
The examples below call them as `Requests.new_request` and so on.
It also uses the class `RequestBuilder`, which is already written for you in `builder.moon`.

Use `with` blocks for the tasks.

## 1. Start a request

Implement `new_request(method, url)`, which returns a new request with the given method and URL, and with empty `headers` and `query` tables.

```moonscript
request = Requests.new_request "GET", "/home"
-- {method: "GET", url: "/home", headers: {}, query: {}}
```

## 2. Prepare a JSON request

Implement `json_request(url, payload)`, which returns a request for the method `"POST"`.
The request has the field `body`, which holds `payload`.
It has two headers: `content-type` and `accept`, which are both `application/json`.

```moonscript
request = Requests.json_request "/items", '{"name": "pen"}'
request.body                     -- '{"name": "pen"}'
request.headers["content-type"]  -- "application/json"
request.headers.accept           -- "application/json"
```

## 3. Add paging

Implement `paginate(request, page, per_page)`, which sets the query parameters `page` and `per_page` of an existing request.
It changes the request that was given, and returns it.

```moonscript
request = Requests.new_request "GET", "/items"
Requests.paginate request, 2, 50

request.query.page      -- 2
request.query.per_page  -- 50
```

## 4. Search

Implement `search_request(term, page)`, which uses the `RequestBuilder` class to make a `"GET"` request for the URL `/search`.
It has the query parameters `q`, which is `term`, and `page`, and the header `accept` with the value `text/html`.
It returns the finished request, which is the result of the `build` method.

The methods `header` and `param` of `RequestBuilder` do not return the builder, so they cannot be chained.

```moonscript
request = Requests.search_request "moon", 3
request.url            -- "/search"
request.query.q        -- "moon"
request.query.page     -- 3
request.headers.accept -- "text/html"
```

## 5. Log in

Implement `login_builder(user)`, which returns the builder itself, not the request.
It is a `RequestBuilder` for the method `"POST"` and the URL `/login`, with the query parameter `user` set to `user`.
The caller can add more to it before it is built.

```moonscript
builder = Requests.login_builder "ada"
builder\header "x-client", "cli"
request = builder\build!

request.method         -- "POST"
request.query.user     -- "ada"
request.headers["x-client"]  -- "cli"
```
