# Phase 3 Proxy And Traffic Plan

Status: Draft, pending approval  
Source: `plan.md` Phase 3, sections 5.5-5.7, 6.3-6.4  
Goal: Surface Kamal proxy state, domain health, and request traffic without direct server access.

## Assumptions

- Phase 1 command execution and Phase 2 streaming/health foundations exist.
- Use Kamal proxy commands where available before parsing raw files.
- Use SSH log reads only through constrained command builders.
- Use Rails.cache/Solid Cache for rolling traffic windows unless durable retention is approved.

## Approval Gates

- Confirm target Kamal proxy version and command output format.
- Confirm whether access logs are enabled and where they live.
- Confirm traffic retention requirements.
- Confirm whether request headers may be shown in UI.
- Confirm whether PII scrubbing is required before display/storage.

## Files To Create Or Edit

- `app/services/kamal/proxy_status_loader.rb`: load proxy status.
- `app/services/kamal/proxy_status_parser.rb`: normalize entrypoints, routes, services, targets, TLS.
- `app/services/kamal/domain_auditor.rb`: correlate routes with containers and TLS.
- `app/services/kamal/access_log_reader.rb`: read retained proxy access logs.
- `app/services/kamal/access_log_parser.rb`: parse request rows.
- `app/services/traffic/window_calculator.rb`: RPS, percentiles, error rates.
- `app/jobs/sample_proxy_status_job.rb`: refresh proxy state.
- `app/jobs/sample_request_traffic_job.rb`: refresh traffic cache.
- `app/controllers/proxy_controller.rb`: proxy dashboard.
- `app/controllers/domains_controller.rb`: domain audit table.
- `app/controllers/traffic_controller.rb`: traffic metrics and request table.
- `app/views/proxy/*`: proxy dashboard panels.
- `app/views/domains/*`: domain audit table.
- `app/views/traffic/*`: traffic dashboard and table.
- `test/services/kamal/*_test.rb`: proxy/access-log parser coverage.
- `test/services/traffic/window_calculator_test.rb`: metric calculations.

## Small TODOs

1. Collect sample `kamal proxy status` output.
2. Collect sample `kamal-proxy status` output.
3. Add parser tests for entrypoints.
4. Add parser tests for routes.
5. Add parser tests for services.
6. Add parser tests for targets.
7. Add parser tests for TLS state.
8. Implement proxy status parser.
9. Add proxy status loader using command builder.
10. Add fallback behavior when proxy is not bootstrapped.
11. Add proxy dashboard route.
12. Add entrypoints panel.
13. Add routes panel.
14. Add services panel.
15. Add targets panel.
16. Add TLS panel.
17. Add domain auditor tests.
18. Implement route-to-container correlation.
19. Implement TLS status correlation.
20. Add domain auditor table.
21. Add filters for TLS and active state.
22. Collect sample access log lines.
23. Add access log parser tests for method/path/status.
24. Add parser tests for latency and size.
25. Add parser tests for malformed lines.
26. Implement access log parser.
27. Implement access log reader.
28. Add traffic window calculator tests for RPS.
29. Add tests for status code percentages.
30. Add tests for average latency.
31. Add tests for P95 latency.
32. Implement traffic window calculator.
33. Cache traffic windows with Rails.cache.
34. Add traffic metrics panel.
35. Add recent requests table.
36. Add time-window selector.
37. Add row expansion only for approved safe fields.
38. Add PII/header redaction tests.
39. Add incident workflow smoke test.
40. Update `lib/docs` with proxy/log prerequisites.

## Risks

- Proxy output and log formats may not be stable.
- Access logs may contain sensitive paths, query strings, or headers.
- Percentiles can be misleading with tiny samples.
- Polling too aggressively can create SSH and disk pressure.

## Phase Exit Criteria

- Proxy state is visible with clear healthy/misconfigured states.
- Domain auditor shows host, path, service, TLS, route, and container backing.
- Traffic dashboard shows RPS, status breakdown, error rate, average latency, and P95.
- Tests cover parser fixtures, redaction, and metric calculations.
