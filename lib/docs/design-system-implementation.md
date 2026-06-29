# Design System Implementation

## Phase 1 - Tests

- [x] Edit `test/controllers/layout_test.rb` to assert the global header remains accessible.
- [x] Edit `test/controllers/layout_test.rb` to assert the shell still exposes the project sidebar.
- [x] Edit `test/controllers/projects_controller_test.rb` to preserve deploy action forms.
- [x] Edit `test/controllers/projects_controller_test.rb` to preserve activity row selectors.
- [x] Edit `test/controllers/commands_controller_test.rb` to preserve command log stream targets.
- [x] Edit `test/controllers/logs_controller_test.rb` to preserve log filters and download form.

## Phase 2 - CSS Tokens

- [x] Edit `app/assets/stylesheets/application.css` to add `design.md` token names.
- [x] Keep light and dark themes; do not make the app dark-only.
- [x] Replace hardcoded UI colors with token references.
- [x] Add focus-visible styles for interactive elements.
- [x] Add compact app shell, topbar, sidebar, content, panel, button, form, table, badge, terminal, card, and empty-state styles.

## Phase 3 - Markup Alignment

- [x] Keep `app/views/layouts/application.html.erb` behavior and match the 48px topbar pattern through CSS.
- [x] Keep `app/views/dashboard/show.html.erb` sidebar/content workflow intact.
- [x] Keep `app/views/projects/_form.html.erb` behavior and use compact form structure through CSS.
- [x] Edit `app/views/projects/_list.html.erb` to expose active project state clearly.
- [x] Edit `app/views/projects/_project.html.erb` to align deploy controls, observability, containers, and activity sections.
- [x] Keep `app/views/commands/show.html.erb` behavior and align command output through terminal CSS.
- [x] Keep `app/views/logs/index.html.erb` behavior and align filters/log output through CSS.
- [x] Keep `app/views/server_health/show.html.erb` behavior and align health cards through CSS.
- [x] Keep `app/views/rollbacks/index.html.erb` behavior and align rollback cards through CSS.
- [x] Keep `app/views/commands/_activity_item.html.erb` unchanged because CSS covered compact activity rows.

## Phase 4 - JavaScript Compatibility

- [x] Keep `app/javascript/application.js` unchanged because theme and autoscroll behavior still worked.
- [x] Preserve `data-action-lock-target`, `data-container-status-link`, and `data-log-autoscroll`.

## Phase 5 - Verification

- [x] Run focused controller tests.
- [x] Run full Rails test suite if focused tests pass.
- [x] Fix regressions.
- [x] Rename this file to `lib/docs/design-system-implementation.md` after execution.

## Open Questions And Assumptions

- Assumption: dark-only implementation is rejected; theme compatibility must remain.
- Assumption: existing uncommitted files are user work and must be preserved.
- Assumption: unimplemented design pages can remain absent; current features should get the design treatment.
- Assumption: global docs link and theme toggle stay because tests currently require them.
