# Architecture

RojoForge keeps the runtime surface small and predictable. The starter kit is split by Roblox execution boundary:

- `src/client` contains the client entry point.
- `src/server` contains the server entry point.
- `src/shared` contains modules available to both sides through ReplicatedStorage.
- `src/ui` contains UI-facing helpers and future UI modules.

## Shared Modules

Shared modules are exported through `src/shared/init.lua`, so consumers can require a single `RojoForge` module and access the toolkit from one table.

## Networking

The networking layer creates remotes on the server and waits for them on the client. It keeps remote names centralized and gives projects a consistent API for server/client messaging.

## Data

The DataStore wrapper is server-only and adds retry behavior around common operations. Larger profile/session management belongs in the v0.2 roadmap.

## Tooling

Aftman pins Rojo, Wally, Selene, and StyLua. GitHub Actions install those tools, run formatting/lint checks, install packages, generate a sourcemap, and build the project.

