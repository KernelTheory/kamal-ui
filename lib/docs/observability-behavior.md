# Observability Behavior

Phase 2 adds three project-scoped operational screens.

- Logs: load or queue log streaming, filter by source, level, and search text, then download the visible buffer with server-side redaction.
- Server Health: queue an on-demand sample job and read rolling CPU, memory, disk, load, and uptime snapshots from `Rails.cache`.
- Rollback: inspect candidates from `kamal app images`, enrich with Git metadata when available, confirm by typing the project name, then run rollback as a normal `CommandRun`.

Operational defaults:

- Health sampling is user-triggered.
- Cached health history keeps the most recent 60 samples.
- Rollback is available but guarded by explicit confirmation.
- Downloaded logs are redacted, not raw.
