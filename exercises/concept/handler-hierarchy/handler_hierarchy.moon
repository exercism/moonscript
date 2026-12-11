-- Task 1: Build the base handler
class Handler
  -- Task 7: add the registry and the hook that fills it.

  -- Task 6: add the shared priority and the `boost` method.

  new: (name) =>
    -- Store the name.

  can_handle: (request) =>
    -- The base handler cannot handle anything.

  handle: (request) =>
    -- Say that the request was ignored.

  describe: =>
    -- Return a short description of the handler.

-- Task 2: Echo everything
class EchoHandler
  -- Make this a subclass of Handler, and override what differs.

-- Task 3: Handle a prefix
-- Task 4: Describe the prefix
class PrefixHandler
  -- Make this a subclass of Handler that also takes a prefix.

-- Task 5: Echo loudly
class LoudHandler
  -- Make this a subclass of EchoHandler.

{
  :Handler
  :EchoHandler
  :PrefixHandler
  :LoudHandler
}
