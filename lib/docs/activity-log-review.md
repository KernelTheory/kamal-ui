# Activity Log Review Plan

Status: Executed  
Goal: Let users inspect a complete log for one activity while keeping the activity feed lightweight and collapsed by default.

Follow-up: Command log review pages are project-scoped and subscribe to the same command stream so logs and status keep updating on both the project activity feed and the command detail page. Legacy `/commands/:id` URLs redirect to the nested project command URL.

## Clarifying Questions And Assumptions

1. Who uses this first? Assumption: solo Kamal operator.
2. What is success? Assumption: a user can open one full activity log.
3. Which workflow matters most? Assumption: post-command troubleshooting.
4. Should logs stream live? Assumption: keep existing live stream behavior.
5. Should full logs render inline? Assumption: use a per-activity page for now.
6. Should previews be expanded by default? Assumption: no.
7. How many preview lines? Assumption: two.
8. Should generated command remain visible? Assumption: yes.
9. Should all full logs load on project show? Assumption: no.
10. Initial activity count? Assumption: five.
11. Older activity loading? Assumption: CTA increases limit.
12. Max loaded activities? Assumption: cap at fifty.
13. Should log downloads be added? Assumption: defer.
14. Should logs be redacted? Assumption: preserve current behavior.
15. Should missing logs error? Assumption: show empty state.
16. Should another project access be blocked? Assumption: Basic Auth covers Phase 1.
17. Should mobile be redesigned? Assumption: no.
18. Should custom JS be added? Assumption: avoid it.
19. Should storage change? Assumption: no DB migration.
20. Should old tests be preserved? Assumption: yes.
21. Is this a security-sensitive path? Assumption: only whitelisted ids; no raw path params.

## Files

- `config/routes.rb`: add command `show` route.
- `app/controllers/commands_controller.rb`: load one command run and full log.
- `app/controllers/projects_controller.rb`: page activity feed by capped limit.
- `app/services/kamal/command_log_reader.rb`: read preview/full log content.
- `app/views/commands/_activity_item.html.erb`: collapsed preview and CTA.
- `app/views/commands/show.html.erb`: full single-activity log page.
- `app/views/commands/_status.html.erb`: shared live status row for feed/detail.
- `app/assets/stylesheets/application.css`: collapsed preview styles.
- `test/services/kamal/command_log_reader_test.rb`: log reader coverage.
- `test/controllers/commands_controller_test.rb`: full log request coverage.
- `test/controllers/projects_controller_test.rb`: activity paging/preview coverage.

## Phases And Todos

### Phase 1: Tests

- Add unit test for two-line preview.
- Add unit test for full log content.
- Add request test for single activity log page.
- Add request test for default activity limit.
- Add request test for load-more CTA.

### Phase 2: Implementation

- Add reader service.
- Add `commands#show`.
- Add route.
- Add full log view.
- Replace inline full-tail read with preview.
- Add activity limit params.
- Add load-more link.
- Add CSS for compact preview.

### Phase 3: Verify

- Completed focused tests.
- Completed full test suite.
- Rename this doc without `todo-` when executed.
- Added nested command route and command detail stream target.
- Added command status broadcast coverage.
