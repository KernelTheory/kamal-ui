# AGENTS.md

These instructions apply to automated coding agents contributing to `kamal-ui`.

## Project Context

`kamal-ui` is a local-first Rails dashboard for operating applications deployed with Kamal. It is intended for trusted operator environments and currently has no built-in authentication.

Be conservative with changes. This tool can execute deployment commands against real infrastructure, so correctness, clear tests, and safe defaults matter more than speed.

## Before Editing

- Read `README.md`.
- For UI work, read `lib/docs/design.md`.
- Inspect the relevant controller, model, service, job, view, and test files before changing code.
- Check `git status --short` and do not overwrite unrelated local changes.
- Prefer existing Rails, Minitest, Turbo, Stimulus, and service-object patterns.

## Development Workflow

- Keep changes small and focused.
- Add or update tests for behavior changes.
- Use the smallest relevant test while iterating, then run the full relevant suite.
- Run `bin/rails test` for backend behavior changes.
- Run `bin/ci` before submitting broad or release-facing changes when practical.
- For UI changes, capture screenshots of the rendered state, including important empty, loading, hover, and error states when they are affected.
- Keep documentation in sync when setup, commands, deployment expectations, security posture, or operator workflows change.

## Code Style

- Follow the existing Rails structure.
- Keep controllers thin and put Kamal-specific command/parsing logic under `app/services/kamal`.
- Keep files and methods small.
- Prefer explicit, readable Ruby over clever abstractions.
- Avoid adding new dependencies unless the benefit is clear and documented.
- Do not add authentication, deployment, background job, database, or frontend frameworks without maintainer approval.

## Safety

- Never commit secrets, `.kamal/secrets`, Rails master keys, registry credentials, SSH keys, local databases, or command logs containing sensitive output.
- Do not silently skip, weaken, or delete tests to make a change pass.
- Do not run destructive commands against a selected Kamal project unless the user explicitly asks for that behavior.
- Treat generated command output as potentially sensitive.
- Do not expose the app publicly in examples without mentioning external access control.

## Pull Requests

Every PR should include:

- A short summary of what changed.
- The reason the change is needed.
- Tests run and their results.
- Screenshots for UI changes.
- Any deployment, data, security, or compatibility risks.

Prefer one concern per PR. Separate mechanical cleanup from behavior changes when possible.
