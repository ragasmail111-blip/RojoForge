# RojoForge

RojoForge is a modern, open-source starter kit for Roblox developers using Rojo. It provides a production-ready project structure, reusable systems, and development tooling so developers can spend less time configuring projects and more time building games.

## Features

- Rojo project structure for client, server, shared, and UI code.
- Networking abstraction over RemoteEvent and RemoteFunction.
- Signal/event class for local events.
- Janitor-style cleanup utility.
- Promise helpers for async workflows.
- DataStore wrapper with retry behavior.
- Structured logging and configuration modules.
- Runtime guard helpers and Luau editor tooling.
- Example game wired against the starter modules.
- GitHub Actions for linting and Rojo build validation.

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
src/client      Client entry point.
src/server      Server entry point.
src/shared      Reusable modules replicated to client and server.
src/ui          UI-facing helpers and future components.
tests           TestEZ-style specs and testing notes.
examples        Complete examples built on RojoForge.
docs            Architecture, module, and roadmap documentation.
```

## Current Release Scope

The first release focuses on the foundation: project structure, reusable utilities, documentation, and CI. RojoForge is new, so the README and application responses describe intended impact without overstating adoption.

## Commands

```sh
stylua --check src tests examples
selene src tests examples
rojo build default.project.json --output build/RojoForge.rbxlx
```

## License

MIT License. See [LICENSE](LICENSE).



## Status

RojoForge is in active early development.
