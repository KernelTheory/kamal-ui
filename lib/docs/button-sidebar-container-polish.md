# Button Sidebar Container Polish Plan

Status: Executed
Goal: Adjust button label sizing, remove duplicate sidebar brand text, align the sidebar form with project detail content, and tighten the Container status CTA beside the Containers title.

## Questions And Assumptions

1. Who uses this? Solo operator.
2. Success metric? Cleaner visual hierarchy.
3. Button labels only? Yes, not body text.
4. All pages? Apply shared button CSS.
5. Remove global header brand? No.
6. Remove sidebar brand? Yes.
7. Keep Load Project card? Yes.
8. Align sidebar with content? Match content top padding.
9. Move Container status? Already in panel; tighten beside title.
10. Reduce CTA width? Yes.
11. Increase refresh icon? Yes.
12. Preserve loading state? Yes.
13. Preserve disabled state? Yes.
14. Preserve route? Yes.
15. Preserve tests? Yes.
16. New JS? No.
17. Accessibility impact? Keep text label.
18. Security impact? None.
19. Risk? Low.
20. Future? Extract sidebar shell partial if repeated more.

## Files

- `app/views/dashboard/show.html.erb`: remove sidebar `h1`.
- `app/views/projects/show.html.erb`: remove sidebar `h1`.
- `app/views/commands/show.html.erb`: remove sidebar `h1`.
- `app/assets/stylesheets/application.css`: button font, sidebar padding, container CTA sizing.
- `test/controllers/layout_test.rb`: assert sidebar brand is absent.

## Todos

- Added sidebar brand absence test.
- Removed sidebar brand headings.
- Aligned sidebar top padding.
- Increased shared button label font.
- Reduced Container status CTA footprint.
- Moved Container status beside title via panel-specific layout.
- Increased refresh icon size.
- Ran focused tests.
- Ran full suite.
- Rename doc without `todo-`.
