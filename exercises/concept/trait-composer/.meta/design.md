# Design

## Goal

The goal of this exercise is to introduce the helpers in the `moon` module.

## Learning objectives

- Tell classes, instances, and other values apart with `moon.is_instance` and `moon.type`.
- Ask whether an instance belongs to a class or to one of its subclasses with `moon.is_instance_of`, and guard it for other values.
- Group values with `moon.defaultbl`.
- Combine a list of tables with `moon.fold`, `moon.copy`, and `moon.mixin_table`, without changing the inputs.
- Add the abilities of a class to an object with `moon.mixin`, and share the methods of another object with `moon.mixin_object`.
- Turn the methods of an object into plain functions with `moon.bind_methods`.

## Out of scope

- `moon.p`, `moon.extend`, `moon.run_with_scope`, and `moon.debug.upvalue`.
- Loops, which are not a prerequisite.
- Error handling, so `moon.is_instance_of` is guarded and not caught.

## Concepts

The Concepts this exercise unlocks are:

- `moon-utilities`

## Prerequisites

- `modules-and-imports`
- `metatables`
