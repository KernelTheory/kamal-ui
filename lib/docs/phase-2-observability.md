# Phase 2 Observability Plan

Status: Executed  
Source: `plan.md` Phase 2, sections 5.4, 5.8, 5.9, 6.3-6.5  
Goal: Make the dashboard useful during normal operations and incidents: live logs, server health, and rollback.

## Assumptions

- Phase 1 Rails app, project model, command runner, and streaming channel exist.
- Use the existing command runner abstraction for SSH and Kamal calls.
- Use Rails.cache/Solid Cache for derived rolling health payloads.
- Use Active Job/Solid Queue for periodic or on-demand metric collection.
- Rollback uses Kamal primitives first, then enriches with Git metadata where available.

## Approval Gates

- Confirm whether metrics polling should be automatic or user-triggered.
- Confirm metric retention period for sparklines.
- Confirm whether rollback should be enabled for production by default.
- Confirm whether log downloads should include redacted or raw output.

## Files To Create Or Edit

- `app/services/kamal/log_streamer.rb`: follow app/container logs.
- `app/services/kamal/server_health_sampler.rb`: collect CPU, memory, disk, load, uptime.
- `app/services/kamal/rollback_candidate_loader.rb`: list previous deploy versions.
- `app/services/kamal/git_metadata_loader.rb`: enrich rollback candidates.
- `app/jobs/stream_container_logs_job.rb`: background log stream.
- `app/jobs/sample_server_health_job.rb`: collect health snapshots.
- `app/controllers/logs_controller.rb`: select, stream, filter, download logs.
- `app/controllers/server_health_controller.rb`: health cards and JSON refresh.
- `app/controllers/rollbacks_controller.rb`: rollback candidate and execute actions.
- `app/views/logs/*`: live log pane and filters.
- `app/views/server_health/*`: server cards and sparklines.
- `app/views/rollbacks/*`: rollback modal.
- `test/services/kamal/*_test.rb`: log, health, rollback parsing tests.
- `test/jobs/*_test.rb`: job lifecycle tests.
- `test/controllers/*_test.rb`: access and response tests.

## Small TODOs

1. Add fixtures for `kamal app logs` output.
2. Add tests for log line timestamp parsing.
3. Add tests for log level detection.
4. Add tests for log buffer filtering.
5. Implement `Kamal::LogStreamer`.
6. Add log stream job.
7. Add log stream channel reuse or dedicated stream.
8. Add log source selector UI.
9. Add auto-scroll toggle.
10. Add search/filter input.
11. Add download-visible-buffer action.
12. Add redaction coverage for downloaded logs.
13. Add fixtures for Linux health commands.
14. Add tests for CPU parsing.
15. Add tests for memory parsing.
16. Add tests for disk parsing.
17. Add tests for load average parsing.
18. Implement `Kamal::ServerHealthSampler`.
19. Add health polling job.
20. Store rolling health data in Rails.cache.
21. Add health cards UI.
22. Add threshold color rules.
23. Add sparkline data endpoint.
24. Add click-through from server card to containers/logs.
25. Add rollback candidate fixtures.
26. Add tests for candidate parsing from Kamal output.
27. Add tests for Git metadata enrichment failure fallback.
28. Implement rollback candidate loader.
29. Implement Git metadata loader.
30. Add rollback modal UI.
31. Add rollback confirmation text.
32. Reuse command runner for `kamal rollback`.
33. Refresh containers after rollback success.
34. Add activity feed entries for rollback.
35. Add incident workflow smoke test.
36. Update `lib/docs` with observability behavior notes.

## Risks

- Live log streaming can leak secrets from application logs.
- Persistent log streams can leave remote SSH processes running after disconnect.
- Health commands differ across Linux distributions.
- Rollback candidate discovery may be incomplete without registry metadata.

## Phase Exit Criteria

- User can stream and filter logs for a selected container.
- User can view per-server CPU, memory, disk, load, and uptime.
- User can choose a rollback candidate, confirm, run rollback, and see streamed output.
- Tests cover parsers, stream cleanup, rollback command generation, and redaction.

## Implementation Notes

- Logs are project-scoped and use `Kamal::LogStreamer` for parsing, level detection, local filtering, and redaction.
- Log downloads redact authorization headers and common secret assignment patterns before sending text output.
- Server health samples use `Kamal::ServerHealthSampler` and store rolling history through `Rails.cache`.
- Health refresh is user-triggered via `SampleServerHealthJob`; no custom polling table or scheduler was added.
- Rollback candidates are loaded through Kamal output and optionally enriched with Git metadata.
- Rollback execution creates a normal `CommandRun` with action `rollback`, so existing output streaming and cancellation behavior remain the operational path.
