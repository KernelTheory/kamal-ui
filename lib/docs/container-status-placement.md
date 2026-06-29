# Container Status Placement Plan

Status: Executed  
Goal: Move the Container status CTA from the project header into the Containers panel header.

## Questions And Assumptions

1. Who uses it? Solo Kamal operator.
2. Success metric? Button appears next to `Containers`.
3. Should behavior change? No.
4. Should disabled state stay? Yes.
5. Should loading state stay? Yes.
6. Should CTA remain a link? Yes when enabled.
7. Should disabled CTA remain non-link? Yes.
8. Should deploy controls change? No.
9. Should project header have CTA? No.
10. Should table move? No.
11. Should CSS be new? Use existing `.panel-header`.
12. Should tests pin placement? Yes.
13. Should icon change? No.
14. Should mobile be redesigned? No.
15. Should accessibility change? No.
16. Should JS selectors change? No.
17. Should route change? No.
18. Security impact? None.
19. Risk? Low.
20. Future option? Extract partial if reused more.

## Files

- `app/views/projects/_project.html.erb`: move CTA into Containers panel header.
- `test/controllers/containers_controller_test.rb`: assert CTA placement.

## Todos

- Added placement assertion.
- Moved CTA markup.
- Kept lock variables available.
- Ran focused tests.
- Ran full suite.
- Rename doc without `todo-`.
