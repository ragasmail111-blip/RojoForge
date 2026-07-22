# Modules

## Configuration

Central project defaults for remote folder names, log level, DataStore settings, and feature flags.

## Networking

`Network.new(folderName)` creates a network object. On the server it creates remotes when requested. On the client it waits for remotes created by the server.

## Signal

Small local event class with `connect`, `once`, `fire`, `wait`, and `destroy`.

## Janitor

Cleanup utility for functions, Instances, RBXScriptConnections, and objects with cleanup-style methods.

## Promise

Minimal async helper with `andThen`, `catch`, `finally`, `resolve`, `reject`, and `delay`.

## DataStore

Server-side wrapper around DataStoreService with retry behavior for `get`, `set`, `update`, and `remove`.

## Logger

Structured logger with debug/info/warn/error levels and child logger support.

## Guards

Runtime guard helpers for common value checks.

