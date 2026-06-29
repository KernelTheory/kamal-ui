# Activity Feed Row UI Plan

## Approved Defaults
- Show each activity as one dense desktop row using existing activity feed structure.
- Add local timestamp from the command run record.
- Label metadata as `Port` and `Duration` with clear separators.
- Keep status badge, code styling, and full log action recognizable.
- Use truncation on desktop and responsive stacking on narrow screens.

## Phase 1: Test Current UI Contract
- [x] Edit `test/controllers/projects_controller_test.rb`.
- [x] Create a project with a completed command run including `created_at`, `started_at`, `completed_at`, and `browser_ip`.
- [x] Assert Activity Feed renders `Port`, `Duration`, compact duration, and timestamp text.
- [x] Assert the full log link remains available.

## Phase 2: Render Row Metadata
- [x] Edit `app/views/commands/_status.html.erb`.
- [x] Split the status header from metadata.
- [x] Add semantic timestamp output using `time_tag`.
- [x] Add labeled `Port` metadata.
- [x] Add labeled `Duration` metadata.
- [x] Preserve Turbo status target id.

## Phase 3: Compress Activity Row Layout
- [x] Edit `app/views/commands/_activity_item.html.erb`.
- [x] Group command, log preview, cancel action, and review link for one-row desktop layout.
- [x] Keep Turbo stream subscription inside the activity item.
- [x] Preserve existing ids for live log updates.

## Phase 4: Style Desktop And Mobile
- [x] Edit `app/assets/stylesheets/application.css`.
- [x] Make activity item use flexible grid columns on desktop.
- [x] Add compact metadata separators.
- [x] Ellipsize command and preview where needed.
- [x] Keep mobile readable by stacking row sections under narrow width.

## Phase 5: Verify And Finalize
- [x] Run focused controller tests.
- [x] Run relevant app tests if focused tests pass.
- [x] Rename this file to `lib/docs/activity-feed-row-ui.md`.

## Open Questions And Assumptions
- Timestamp uses `created_at`; it represents when the activity was requested.
- Duration uses existing `elapsed_seconds`; running commands continue showing elapsed time.
- Port label displays `browser_ip` because current data stores `127.0.0.1` there.
