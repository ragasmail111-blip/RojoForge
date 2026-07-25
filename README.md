# RojoForge

![License](https://img.shields.io/github/license/ragasmail111-blip/RojoForge)
![Rojo](https://img.shields.io/badge/Rojo-7.7.0-red)
![Luau](https://img.shields.io/badge/Luau-typed%20later-blue)

RojoForge is a Roblox + Rojo project I am building to keep my game code organized. It has the basic stuff I usually want in a project: remotes, signals, cleanup, logging, config, DataStore helpers, tests, and examples.

It is not trying to be a huge framework yet. I am keeping it small first, then adding more pieces as I actually need them.

## Features

- Client, server, shared, and UI folders already split for Rojo.
- RemoteEvent and RemoteFunction helpers.
- Signal class for local events.
- Janitor-style cleanup utility.
- Small Promise helper for async code.
- DataStore wrapper with retries.
- Logger and config modules.
- Runtime guard helpers.
- Luau tooling config for editors and linting.
- Basic example game.
- GitHub Actions for linting and Rojo builds.

## Quick Start

1. Install [Aftman](https://github.com/LPGhatguy/aftman) or use the included Rokit config.
2. Install the project tools:

```sh
aftman install
```

3. Install Wally packages:

```sh
wally install
```

4. Start Rojo:

```sh
rojo serve default.project.json
```

5. Connect from the Rojo Studio plugin.

## Project Layout

```text
src/client      Client scripts.
src/server      Server scripts.
src/shared      Code shared by client and server.
src/ui          UI helpers and UI code.
tests           TestEZ specs and test notes.
examples        Example places using RojoForge.
docs            Notes for modules, architecture, and roadmap.
```

## Modules

| Module | Path | Use |
| --- | --- | --- |
| Network | `src/shared/Networking/Network.lua` | RemoteEvents and RemoteFunctions. |
| Signal | `src/shared/Signals/Signal.lua` | Local events without BindableEvents. |
| Janitor | `src/shared/Cleanup/Janitor.lua` | Cleans connections, instances, and callbacks. |
| Promise | `src/shared/Utils/Promise.lua` | Small async helper. |
| DataStore | `src/shared/Data/DataStore.lua` | Server-side DataStore calls with retries. |
| Logger | `src/shared/Utils/Logger.lua` | Simple prefixed logs. |
| Configuration | `src/shared/Configuration.lua` | Shared settings for the project. |
| Guards | `src/shared/Types/Guards.lua` | Runtime checks for common values. |

## Small Examples

### Signal

```lua
local RojoForge = require(game.ReplicatedStorage.RojoForge)
local signal = RojoForge.Signal.new()

signal:connect(function(player, amount)
	print(player.Name, amount)
end)

signal:fire(player, 50)
signal:destroy()
```

### Cleanup

```lua
local RojoForge = require(game.ReplicatedStorage.RojoForge)
local janitor = RojoForge.Janitor.new()

janitor:add(part, "Destroy")
janitor:add(connection, "Disconnect")
janitor:add(function()
	print("cleaned")
end)

janitor:cleanup()
```

### Networking

```lua
local RojoForge = require(game.ReplicatedStorage.RojoForge)
local network = RojoForge.Network.new()

network:onServerEvent("BuyItem", function(player, itemId)
	print(player.Name, itemId)
end)
```

## Tests

There are a couple of TestEZ-style specs in `tests/` right now. I want to add more coverage for Promise, DataStore, and Networking as those APIs settle.

Current checks:

```sh
stylua --check src tests examples
selene src tests examples
rojo build default.project.json --output build/RojoForge.rbxlx
```

## Current Release Scope

This is v0.1, so it is mostly the base project layout and a few useful modules. APIs may change while I keep adding examples, tests, docs, and better type coverage.

## Roadmap

- Add more module docs.
- Add more examples for networking and saving data.
- Add TestEZ coverage for the rest of the shared modules.
- Add typed Luau exports where it helps.
- Add basic server security helpers for remotes.

## License

MIT License. See [LICENSE](LICENSE).
