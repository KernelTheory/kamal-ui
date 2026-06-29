# Action CTA Locking Plan

Status: Executed  
Goal: Prevent users from starting overlapping operations by disabling action CTAs when one action is active or in-flight.

## Questions And Assumptions

1. Who is protected? Assumption: solo operator.
2. Success metric? One click disables other action CTAs immediately.
3. Which CTAs? Container status, deploy, redeploy, setup.
4. Should Cancel stay enabled? Assumption: yes.
5. Should project load buttons lock? Assumption: no.
6. Is container status persisted? Assumption: no.
7. Should running commands lock container status? Assumption: yes.
8. Should container status lock commands client-side? Assumption: yes.
9. Should server reject command overlap? Already yes.
10. Should links use disabled attr? Not possible; render disabled span server-side.
11. Should JS prevent double click? Assumption: yes.
12. Should confirmation cancel avoid lock? Assumption: yes.
13. Should disabled buttons explain why? Use title.
14. Should queued and running both lock? Yes.
15. Should succeeded/failed lock? No.
16. Should styling change? Minimal disabled styling.
17. Should Turbo be preserved? Yes.
18. Should command route change? No.
19. Security impact? No raw params or privilege changes.
20. Tests needed? Request tests plus focused JS-free markup checks.

## Files

- `app/views/projects/_project.html.erb`: render locked CTA state.
- `app/javascript/application.js`: disable action CTAs immediately after activation.
- `app/assets/stylesheets/application.css`: disabled action styles.
- `test/controllers/projects_controller_test.rb`: command lock markup.
- `test/controllers/containers_controller_test.rb`: container CTA lock markup.

## Todos

- Added test for active command disabling deploy controls.
- Added test for active command disabling container status.
- Added shared action lock attributes.
- Added disabled container status rendering.
- Added disabled submit buttons when locked.
- Added JS click/submit lock.
- Added disabled styles.
- Ran focused tests.
- Ran full suite.
- Rename doc without `todo-`.
