# Instructions

You are writing the part of a server that deals with incoming requests.
Each request is a string, and different kinds of **handler** deal with different requests.
All handlers have a lot in common, so you will build a hierarchy of classes that share one base.

Your module returns a table holding four classes: `Handler`, `EchoHandler`, `PrefixHandler`, and `LoudHandler`.

## 1. Build the base handler

Define the class `Handler`.
Its constructor takes a name and stores it in the `name` field.
It has three methods:

- `can_handle(request)` returns `false`, because the base handler cannot handle anything.
- `handle(request)` returns `<name> ignored <request>`.
- `describe()` returns `Handler <name>`.

```moonscript
base = Handler "base"
base\can_handle "ping"  -- false
base\handle "ping"      -- "base ignored ping"
base\describe!          -- "Handler base"
```

## 2. Echo everything

Define `EchoHandler` as a subclass of `Handler`.

- `can_handle(request)` returns `true`.
- `handle(request)` returns `<name> echoes <request>`.

Everything else is inherited.

```moonscript
echo = EchoHandler "echo"
echo\handle "ping"  -- "echo echoes ping"
echo\describe!      -- "Handler echo"
```

## 3. Handle a prefix

Define `PrefixHandler` as a subclass of `Handler`.
Its constructor takes a name and a prefix, and stores the prefix in the `prefix` field.
Let the parent's constructor take care of the name.

- `can_handle(request)` returns `true` if the request starts with the prefix, and `false` otherwise.
- `handle(request)` returns `<name> accepts <request>` if it can handle the request.
  Otherwise, it does whatever the base handler does.

```moonscript
users = PrefixHandler "users", "/user"
users\handle "/user/42"  -- "users accepts /user/42"
users\handle "/home"     -- "users ignored /home"
```

## 4. Describe the prefix

Give `PrefixHandler` its own `describe` method, which adds ` (prefix: <prefix>)` to the end of the parent's description.

```moonscript
users = PrefixHandler "users", "/user"
users\describe!  -- "Handler users (prefix: /user)"
```

## 5. Echo loudly

Define `LoudHandler` as a subclass of `EchoHandler`.

- `handle(request)` does what `EchoHandler` does, but with the request in upper case.
- `quietly(request)` returns what `EchoHandler`'s `handle` would return, with the request unchanged.

```moonscript
loud = LoudHandler "loud"
loud\handle "ping"   -- "loud echoes PING"
loud\quietly "ping"  -- "loud echoes ping"
```

## 6. Set priorities

Each class has a `priority` value shared by its instances:

| Class | Priority |
| --- | --- |
| `Handler` | `1` |
| `EchoHandler` | `0` |
| `PrefixHandler` | `5` |
| `LoudHandler` | the same as `EchoHandler`, by inheriting it |

Add a `boost()` method that raises the priority of one handler by `10`, without affecting any other handler.
All four classes must have this method.

```moonscript
first = EchoHandler "first"
second = EchoHandler "second"

first\boost!
first.priority   -- 10
second.priority  -- 0
```

## 7. Keep a register

`Handler` keeps a list of the names of all its subclasses, in a class property called `registry`.

Whenever a class extends `Handler`, directly or through another subclass, its name is added to the list.

```moonscript
class HealthHandler extends LoudHandler

-- Handler.registry now includes "EchoHandler", "PrefixHandler",
-- "LoudHandler", and "HealthHandler"
```
