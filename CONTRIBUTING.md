# Contributing

Thanks for helping improve RojoForge. This project is early, so clear issues, small pull requests, and practical examples are especially valuable.

## Development Setup

1. Install Aftman.
2. Run `aftman install`.
3. Run `wally install`.
4. Run `rojo serve default.project.json`.

## Pull Requests

- Keep changes focused on one module or workflow.
- Add or update docs when behavior changes.
- Add tests or example coverage for reusable modules.
- Use conventional commit style for titles when possible, like `feat(networking): add middleware hooks`.

## Quality Checks

Run these before opening a pull request:

```sh
stylua --check src tests examples
selene src tests examples
rojo build default.project.json --output build/RojoForge.rbxlx
```

## Scope

RojoForge is intended to stay framework-light. New modules should solve common Roblox project setup problems without forcing a specific game architecture.

