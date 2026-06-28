# Phase 1 Foundation Plan

Status: Executed  
Source: `plan.md` Phase 1, sections 1-7, 11-12  
Goal: Build the smallest usable kamal-ui foundation: load one project, show prerequisites, run Kamal commands, stream output, inspect containers, and record activity.

## Assumptions

- Start with Rails + Hotwire + Action Cable, matching the product brief recommendation.
- Use SQLite locally and Rails defaults where possible.
- Use Active Job/Solid Queue for background command execution.
- Use Action Cable/Solid Cable for deploy output streaming.
- Use Basic Auth in Phase 1.
- Target first user: solo developer.
- Phase 1 supports Rails apps that already have Kamal configured.
- Target app must include Kamal gem version `>= 2.12.0`.
- Target app must have Docker installed and running; show a clear UI error if missing/stopped.
- Target app project files stay read-only from kamal-ui.
- No SSH pre-checks in Phase 1; deploy attempts should rely on the target app's existing Kamal setup.
- Project paths are local paths only; uploaded `deploy.yml` support is deferred.
- Filesystem paths are unrestricted; the selected directory must contain everything Kamal needs.
- Symlinks are allowed unless they break a concrete feature.
- Do not add mobile responsive work in Phase 1.
- Do not accept environment variable editing in Phase 1.
- Only check `.kamal/secrets` existence.
- Store deploy output in log files for now.
- Let users configure log rotation max size through the UI.
- Command cancellation should stop both the local process and the remote command where feasible.
- Concurrent deploys are blocked per project only; different projects can deploy simultaneously.
- Show dismissible prerequisites in a right-side panel.
- Record browser IP/session in audit entries.
- Do not redact failed command output in Phase 1.
- No dry-run deployment support in Phase 1.
- Container inspector refresh is manual, plus automatic refresh after deploy success.
- Show generated commands in the confirmation modal and activity feed.

## Approval Gates

- Rails backend confirmed.
- Basic Auth confirmed for Phase 1.
- Uploaded `deploy.yml` support deferred.
- Dry-run support deferred.
- Container refresh and command visibility decisions confirmed.

## Clarifying Questions

1. Who is the first real user? Answer: solo developer.
2. What exact success metric decides Phase 1 is done? Answer: ability to deploy any Rails app where Kamal is already configured.
3. Should Phase 1 support only local project paths? Answer: yes.
4. Should uploaded `deploy.yml` files be allowed in v1? Answer: no; ignore/defer for now.
5. Should kamal-ui mutate project files or stay read-only? Answer: stay read-only.
6. Should the app require Kamal installed on the host? Answer: Kamal must be part of the target Rails app being deployed.
7. Which Kamal version is the minimum supported version? Answer: `2.12.0`.
8. Should Docker CLI be required on the kamal-ui host? Answer: yes; display an error if Docker is missing or not running.
9. Should SSH checks run automatically when adding a project? Answer: no.
10. Should SSH host key verification be strict by default? Answer: no check in Phase 1.
11. Where should command output be retained? Answer: log files.
12. How long should deploy output be retained? Answer: configurable file rotation max size through UI.
13. Should command cancellation kill only the local process or remote commands too? Answer: both.
14. Should concurrent deploys be blocked per project or globally? Answer: per project only.
15. Should `kamal setup` be available before SSH checks pass? Answer: yes; assume Kamal setup requirements are already configured.
16. Should users be able to configure environment variables in the UI? Answer: no.
17. Should `.kamal/secrets` be parsed or only existence-checked? Answer: existence-checked only.
18. Should project path allow symlinks? Answer: yes, if it does not break features.
19. What filesystem paths are safe to expose in the UI? Answer: no restrictions.
20. Should Phase 1 include responsive mobile layouts? Answer: no.
21. Should audit entries include browser IP/session? Answer: yes.
22. Should failed command output be redacted before storage? Answer: no.
23. Should container state refresh on interval or only manually? Answer: manual refresh plus automatic refresh after deploy success.
24. Should generated commands be visible before execution? Answer: show them in the confirmation modal and activity feed.
25. Should there be an explicit dry-run mode? Answer: no; ignore/defer for now.

## Decision Explanations

### 23. Container State Refresh

This decides how the container inspector updates after initial load.

- Manual only: user clicks refresh; simplest and avoids repeated command execution.
- Interval refresh: app periodically runs inspection commands, for example every 30 seconds; better live visibility but creates more local process/SSH load.

Decision for Phase 1: manual refresh plus automatic refresh after deploy success.

### 24. Generated Commands Visibility

This decides whether the UI shows the exact command before running it, for example `bundle exec kamal deploy`.

- Visible command: improves trust/debugging and helps solo developers learn what ran.
- Hidden command: cleaner UI, but harder to verify what will run.

Decision for Phase 1: show the generated command in the confirmation modal and activity feed.

## Files To Create Or Edit

- `Gemfile`: Rails and test dependencies if the app is scaffolded here.
- `config/application.rb`: framework defaults and queue/cable setup.
- `config/routes.rb`: dashboard, project, command, and stream routes.
- `app/controllers/projects_controller.rb`: add/list/select Kamal projects.
- `app/controllers/commands_controller.rb`: deploy/redeploy/setup/cancel actions.
- `app/controllers/containers_controller.rb`: container inspector endpoint.
- `app/models/project.rb`: persisted project metadata.
- `app/models/command_run.rb`: command state, actor metadata, exit status, duration.
- `app/services/kamal/config_loader.rb`: parse and normalize `deploy.yml`.
- `app/services/kamal/command_builder.rb`: build safe Kamal command arrays.
- `app/services/kamal/command_runner.rb`: run subprocesses and stream output.
- `app/services/kamal/container_inspector.rb`: parse `kamal details` / app details.
- `app/services/kamal/prerequisite_checker.rb`: check target app Kamal version, Docker availability, and `.kamal/secrets` existence.
- `app/services/log_rotation_config.rb`: store and validate log max size.
- `app/channels/command_output_channel.rb`: stream live command output.
- `app/jobs/run_kamal_command_job.rb`: background command execution.
- `app/jobs/cancel_kamal_command_job.rb`: stop local and remote command work.
- `app/controllers/authentication_controller.rb` or Rails HTTP Basic setup: Basic Auth entry point.
- `app/views/projects/*`: project loader and sidebar UI.
- `app/views/dashboard/*`: first operational dashboard.
- `db/migrate/*`: projects and command runs tables.
- `db/migrate/*`: log rotation config table or project settings column.
- `test/services/kamal/*_test.rb`: unit tests for parsers/builders/runners.
- `test/controllers/*_test.rb`: request/controller coverage.
- `test/jobs/run_kamal_command_job_test.rb`: job behavior.

## Small TODOs

1. Write tests for YAML config parsing with minimal `deploy.yml`.
2. Write tests for destination-specific config path detection.
3. Write tests for rejecting missing/unreadable config files.
4. Write tests for local path project loading.
5. Implement `Kamal::ConfigLoader`.
6. Add project persistence model.
7. Add project validation rules.
8. Add project create/list routes.
9. Add minimal project loader UI.
10. Write tests for command array generation.
11. Implement `Kamal::CommandBuilder` without shell string interpolation.
12. Add deploy/redeploy/setup command definitions.
13. Write tests for command run state transitions.
14. Add `CommandRun` model.
15. Add command-run migration.
16. Write tests for command locking per project.
17. Implement command lock check.
18. Write tests for background command execution success.
19. Write tests for background command execution failure.
20. Implement `RunKamalCommandJob`.
21. Add command output persistence.
22. Add Action Cable stream for command output.
23. Add terminal-style output pane.
24. Add cancel endpoint and tests.
25. Implement local process cancellation tracking.
26. Implement best-effort remote command cancellation.
27. Write prerequisite checker tests for Kamal version.
28. Write prerequisite checker tests for Docker missing/stopped.
29. Write prerequisite checker tests for `.kamal/secrets` existence.
30. Implement `Kamal::PrerequisiteChecker`.
31. Add dismissible prerequisites side panel.
32. Write container parser tests from sample Kamal output.
33. Implement `Kamal::ContainerInspector`.
34. Add container table UI.
35. Add manual refresh action.
36. Add automatic refresh after deploy success.
37. Add generated command preview to confirmation modal.
38. Add generated command display to activity feed.
39. Add activity feed query.
40. Add activity feed UI.
41. Include browser IP/session in audit entries.
42. Add Basic Auth tests.
43. Implement Basic Auth.
44. Add log file writer tests.
45. Implement file-backed command output storage.
46. Add log rotation max-size validation tests.
47. Add log rotation configuration UI.
48. Add system smoke test for load project -> run fake command.
49. Document Phase 1 setup and limits in `lib/docs`.

## Risks

- Shell injection risk if commands are built as strings.
- Long-running subprocess and remote cancellation cleanup is easy to get wrong.
- Kamal output formats may change between versions.
- Unredacted command logs can contain secrets if Kamal or the app prints them.
- Unrestricted filesystem paths can expose sensitive local files if the UI is reachable by others.

## Phase Exit Criteria

- A user can add one Kamal project from a path.
- The app can run `kamal deploy`, `kamal redeploy`, and `kamal setup`.
- The app is protected by Basic Auth.
- Output streams live and is retained in an activity feed.
- Basic container status is visible after command completion.
- Generated commands are shown before execution and in command history.
- Tests cover command building, parser behavior, state transitions, prerequisites, file logs, and cancellation.

## Execution Notes

- Implemented as a Rails 8.1 app with SQLite, Hotwire/Turbo, Basic Auth, and compact operational UI.
- Added project loading from local paths only; uploaded config and dry-run support are deferred.
- Added file-backed command logs with configurable max size.
- Added prerequisite checks for target-app Kamal version, Docker availability, and `.kamal/secrets` existence.
- Added Kamal command execution for deploy, redeploy, setup, live Turbo output append, activity feed, cancellation, and per-project locking.
- Added manual container refresh and automatic container load after latest successful command.
- Verified with Rails tests, routes, Zeitwerk, and RuboCop.
