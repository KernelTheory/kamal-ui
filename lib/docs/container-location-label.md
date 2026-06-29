# Container Location Label Plan

Status: Executed  
Goal: Stop mislabeling remote containers as local when their remote port binding uses loopback.

## Questions And Assumptions

1. Who needs this? Solo Kamal operator.
2. Success metric? Postgres remote accessory is labeled Remote.
3. Which table? Containers.
4. Data source? `kamal details`.
5. Does `kamal details` run local Docker? Assumption: no, it reports remote hosts.
6. Is `127.0.0.1` local to browser? No.
7. Is `127.0.0.1` local to remote host? Yes.
8. Should image `localhost:5555/...` mean local? No.
9. Should port `127.0.0.1:5432` mean local? No.
10. Should Kamal proxy be remote? Yes.
11. Should app web container be remote? Yes.
12. Should accessory DB be remote? Yes.
13. Should we remove local label entirely? For current source, yes.
14. Future local Docker inspection? Add explicit source later.
15. DB migration needed? No.
16. Security impact? None.
17. UI copy change? No.
18. Tests needed? Parser regression.
19. Risk? Low; removes bad heuristic.
20. Rollback? Restore heuristic if a true local source is added.

## Files

- `app/services/kamal/container_inspector.rb`: classify `kamal details` rows as remote.
- `test/services/kamal/container_inspector_test.rb`: add loopback-port regression.

## Todos

- Added failing test for `127.0.0.1:5432` Postgres row.
- Removed port/name loopback heuristic.
- Ran focused parser test.
- Ran full suite.
- Rename doc without `todo-`.
