# Phase 4 Polish And Ecosystem Plan

Status: Draft, pending approval  
Source: `plan.md` Phase 4, sections 5.1, 5.10-5.12, 8-10  
Goal: Turn the working dashboard into a distributable open-source product with config UX, accessories, multi-project/environment support, packaging, and documentation.

## Assumptions

- Earlier phases provide stable project, command, stream, activity, and dashboard primitives.
- Multi-project support extends the Phase 1 project model instead of replacing it.
- Multi-environment support maps to Kamal destination flags and config variants.
- Distribution includes Docker first; gem packaging follows if approved.
- Documentation lives in `lib/docs` until a separate docs site is approved.

## Approval Gates

- Confirm Docker image name and registry.
- Confirm gem name and whether RubyGems publishing is in scope.
- Confirm license text and repository organization.
- Confirm docs site technology.
- Confirm accessory actions allowed by default: view-only, start/stop, restart, boot.

## Files To Create Or Edit

- `app/services/kamal/config_viewer.rb`: load merged config output.
- `app/services/kamal/config_diff.rb`: compare destination configs.
- `app/services/kamal/accessory_manager.rb`: status/logs/start/stop/restart/boot.
- `app/controllers/configs_controller.rb`: config viewer and diff.
- `app/controllers/accessories_controller.rb`: accessory actions.
- `app/controllers/environments_controller.rb`: destination switching.
- `app/views/configs/*`: YAML viewer, diff, redaction toggle.
- `app/views/accessories/*`: accessory table and action controls.
- `app/views/layouts/*`: multi-project sidebar and navigation polish.
- `Dockerfile`: production container image.
- `.dockerignore`: image hygiene.
- `kamal-ui.gemspec`: gem packaging if approved.
- `bin/kamal-ui`: gem executable if approved.
- `README.md`: install, quickstart, security posture.
- `CONTRIBUTING.md`: local setup and contribution rules.
- `CHANGELOG.md`: version history.
- `LICENSE`: MIT license text.
- `lib/docs/*`: user/admin docs and ADRs.
- `test/services/kamal/*_test.rb`: config/accessory tests.
- `test/system/*_test.rb`: core workflow coverage.

## Small TODOs

1. Add tests for `kamal config` output loading.
2. Add tests for secret redaction.
3. Implement config viewer service.
4. Add syntax-highlighted YAML UI.
5. Add reveal-secrets authorization gate.
6. Add tests for destination config diff.
7. Implement config diff service.
8. Add staging/production diff UI.
9. Add docs links from config sections.
10. Add accessory status parser fixtures.
11. Add tests for accessory status parsing.
12. Implement accessory manager status.
13. Add accessory table UI.
14. Add accessory logs action.
15. Add tests for start/stop/restart command builders.
16. Add accessory action confirmation modals.
17. Add accessory boot command support if approved.
18. Extend project model for multiple projects.
19. Add multi-project sidebar tests.
20. Add multi-project sidebar UI.
21. Persist active project context.
22. Add environment detection tests.
23. Implement destination loader.
24. Add environment switcher UI.
25. Ensure command builders include selected destination.
26. Add system test for switching environments.
27. Add Dockerfile.
28. Add Docker image smoke test.
29. Add `.dockerignore`.
30. Add runtime health endpoint.
31. Add README quickstart.
32. Add security documentation.
33. Add contributor setup documentation.
34. Add public roadmap documentation.
35. Add license file.
36. Add changelog.
37. Add gemspec if approved.
38. Add executable if gem approved.
39. Add packaging CI plan if repository tooling exists.
40. Add visual polish pass for dense operational UI.
41. Add responsive layout checks.
42. Add final end-to-end workflow test.
43. Rename completed plan docs by removing `todo-` after execution.

## Risks

- Accessory controls are high-impact operations and need explicit confirmation.
- Config reveal can expose secrets if authorization is weak.
- Multi-project and multi-environment state can cause commands to run against the wrong target.
- Packaging too early can slow core product validation.

## Phase Exit Criteria

- Users can inspect merged config and compare environments.
- Users can inspect and operate accessories within approved limits.
- Multiple projects and destinations are selectable without command ambiguity.
- Docker distribution is documented and smoke-tested.
- Open-source docs are ready for first external contributors.
