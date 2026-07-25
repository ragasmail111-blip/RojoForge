# RojoForge

RojoForge is my Rojo setup for Roblox projects. It gives me a clean place for client, server, shared code, remotes, cleanup, logging, config, and docs.

It is public because other people might want to copy pieces of it or use it as a base for their own games.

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

1. Install [Aftman](https://github.com/LPGhatguy/aftman).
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

## Current Release Scope

This is v0.1, so it is mostly the base project layout and a few useful modules. APIs may change while I keep adding examples, tests, and docs.

## Commands

```sh
stylua --check src tests examples
selene src tests examples
rojo build default.project.json --output build/RojoForge.rbxlx
```

## License

MIT License. See [LICENSE](LICENSE).
