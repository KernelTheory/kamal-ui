---
name: kamal-ui-design
description: Complete design system for kamal-ui. Read this before writing any UI code, component, or template. Covers every token, every component, and every layout pattern that can appear in the application.
---

# kamal-ui Design System

kamal-ui is a self-hosted web dashboard for Kamal deployments. The design language is **dense, dark, and precise** — a professional tool for engineers who live in terminals. It does not try to look friendly or approachable; it tries to be immediately readable under stress.

Every pixel is justified by information density. No decorative gradients, illustrations, or animations that do not serve data. The single aesthetic tension is between the warmth of the green accent (the color of "go", of "running", of "healthy") and the coldness of the zinc-black surface — a deployment tool should feel powerful but not sterile.

---

## 1. Design Tokens

Define all tokens as CSS custom properties on `:root`. Never hardcode a hex value inline. Every color, every shadow, every radius in the UI must reference a token from this list.

### 1.1 Color Tokens

```css
:root {
  /* ── Backgrounds ─────────────────────────────────────── */
  --bg-base:      #0D0F12;   /* Main app background */
  --bg-surface:   #13161B;   /* Sidebar, cards, panels */
  --bg-elevated:  #1A1E26;   /* Hover states, input fills, code panes */
  --bg-overlay:   #1F2430;   /* Dropdown menus, popovers, modals */

  /* ── Borders ─────────────────────────────────────────── */
  --border:       #252B38;   /* Default border on surfaces */
  --border-strong: #323B4E;  /* Emphasized borders, active outlines */

  /* ── Text ────────────────────────────────────────────── */
  --text-primary:   #E4E8F0; /* Main readable text */
  --text-secondary: #8892A4; /* Labels, metadata, secondary values */
  --text-muted:     #4A5468; /* Placeholders, disabled, timestamps */
  --text-inverse:   #0D0F12; /* Text on solid accent backgrounds */

  /* ── Accent (primary brand, healthy, deployed) ────────── */
  --accent:         #10B981; /* Emerald-500 */
  --accent-hover:   #0EA572; /* Accent on hover */
  --accent-muted:   #065F46; /* Accent backgrounds, tinted surfaces */
  --accent-glow:    rgba(16, 185, 129, 0.10); /* Selected row bg, active states */

  /* ── Semantic Status ─────────────────────────────────── */
  --success:      #10B981;
  --success-bg:   rgba(16, 185, 129, 0.10);
  --success-border: rgba(16, 185, 129, 0.25);

  --warning:      #F59E0B;
  --warning-bg:   rgba(245, 158, 11, 0.10);
  --warning-border: rgba(245, 158, 11, 0.25);

  --danger:       #EF4444;
  --danger-bg:    rgba(239, 68, 68, 0.10);
  --danger-border: rgba(239, 68, 68, 0.25);

  --info:         #3B82F6;
  --info-bg:      rgba(59, 130, 246, 0.10);
  --info-border:  rgba(59, 130, 246, 0.25);

  /* ── Terminal ────────────────────────────────────────── */
  --terminal-bg:  #090B0E;   /* Slightly deeper than --bg-base */
  --terminal-text: #D4D8E2;
  --terminal-cursor: #10B981; /* Accent, blinking block */

  /* ── Syntax Highlighting (YAML / code viewer) ─────────── */
  --syntax-key:     #6EE7B7; /* YAML keys, property names */
  --syntax-string:  #A5B4FC; /* String values */
  --syntax-number:  #FCA5A5; /* Numbers, booleans */
  --syntax-comment: #4A5468; /* Comments (same as --text-muted) */
  --syntax-punct:   #8892A4; /* Punctuation */
}
```

### 1.2 Typography Tokens

```css
:root {
  --font-ui:   "Inter", system-ui, -apple-system, sans-serif;
  --font-mono: "JetBrains Mono", "Fira Code", "Cascadia Code", monospace;
}
```

**Scale** (use only these sizes — no intermediate values):

| Token name  | px   | Usage                                                    |
| ----------- | ---- | -------------------------------------------------------- |
| `--text-10` | 10px | Section headers (uppercase), nav badges                  |
| `--text-11` | 11px | Table column headers, badge labels, sub-labels           |
| `--text-12` | 12px | Timestamps, tooltips, meta text, log lines               |
| `--text-13` | 13px | Primary UI text, table cells, button labels, form inputs |
| `--text-14` | 14px | Modal titles, empty-state titles                         |
| `--text-15` | 15px | Page titles, stat card values (smaller variant)          |
| `--text-24` | 24px | Stat card primary value (big numbers)                    |

**Weights**: 400 (normal body), 500 (medium — button labels, column headers, emphasis), 600 (semibold — page titles, large stat values only).

**Line heights**: 1.2 for single-line display text. 1.5 for body/labels. 1.6 for multi-line log output.

**Letter spacing**: Add `letter-spacing: 0.06em` only on 10px and 11px uppercase labels. No tracking adjustments elsewhere.

### 1.3 Spacing Tokens

All spacing derives from a 4px base unit. Use only these values:

```
2px  — icon-to-label micro gap, badge internal padding vertical
4px  — badge padding horizontal, very tight stacking
6px  — icon gap in buttons, tight inline gaps
8px  — default padding for compact elements
10px — input horizontal padding
12px — card internal padding (compact), table cell padding
14px — n/a (avoid, not on the grid)
16px — card padding default, section padding
20px — modal body padding, footer padding
24px — large card padding
32px — between major sections
40px — empty state vertical padding
48px — topbar height, project-switcher height
```

### 1.4 Border Radius Tokens

```css
:root {
  --radius-sm:   2px;   /* Badges, tags, tiny chips */
  --radius-md:   4px;   /* Buttons, inputs, cards, rows */
  --radius-lg:   6px;   /* Modals, dropdown menus, large cards */
  --radius-full: 9999px; /* Pill badges, status tags */
}
```

### 1.5 Shadow Tokens

Shadows are used only for floating elements. Surfaces use borders for separation.

```css
:root {
  --shadow-dropdown: 0 4px 16px rgba(0, 0, 0, 0.40);
  --shadow-modal:    0 8px 32px rgba(0, 0, 0, 0.50);
  --shadow-toast:    0 4px 16px rgba(0, 0, 0, 0.30);
}
```

### 1.6 Transition

Use a single transition standard everywhere: `transition: background-color 120ms ease, color 120ms ease, border-color 120ms ease, opacity 120ms ease`. Never transition `height`, `width`, `padding`, or `margin` (causes layout jank). The exception is the sidebar collapse animation: `transition: width 200ms ease`.

---

## 2. App Shell Layout

The app shell never changes between pages. It is a three-zone layout: sidebar + topbar + main content.

```
┌──────────────────────────────────────────────────────┐
│ Topbar                                    48px tall   │
├────────────┬─────────────────────────────────────────┤
│            │                                          │
│  Sidebar   │   Main Content Area                      │
│   240px    │   fills remaining width, scrollable      │
│   fixed    │                                          │
│            │                                          │
├────────────┘                                          │
│ (no footer)                                           │
└──────────────────────────────────────────────────────┘
```

- `body` and `html`: `height: 100vh`, `overflow: hidden`, `background: var(--bg-base)`
- App shell: CSS grid with `grid-template-columns: 240px 1fr`, `grid-template-rows: 48px 1fr`
- Main content: `overflow-y: auto`, `padding: 20px 24px`
- Sidebar: `overflow-y: auto` for long nav lists
- No horizontal scroll anywhere except inside terminal panes

---

## 3. Sidebar

**Structure** (top to bottom):
1. Project Switcher (48px)
2. Nav Items (fills available space)
3. Environment Switcher (pinned to bottom, 52px)

**Sidebar container**: `width: 240px`, `background: var(--bg-surface)`, `border-right: 1px solid var(--border)`, `display: flex`, `flex-direction: column`

### 3.1 Project Switcher

The topmost element in the sidebar. Clicking it opens a dropdown to switch projects or add a new one.

- Height: 48px (matches topbar)
- Border-bottom: `1px solid var(--border)`
- Padding: `0 12px`
- Layout: flex row, items-center, justify-between
- Left: `14px` project name, `500` weight, `var(--text-primary)`, max-width 160px, truncate with ellipsis
- Right: chevron-down icon, `14px`, `var(--text-muted)`
- Hover: `background: var(--bg-elevated)`
- Open state: chevron rotates 180°, dropdown appears below

**Project Switcher Dropdown**:
- Same width as sidebar (240px)
- Background: `var(--bg-overlay)`
- Border: `1px solid var(--border-strong)`
- Border-radius: `0 0 var(--radius-lg) var(--radius-lg)` (continues sidebar)
- Shadow: `var(--shadow-dropdown)`
- List of projects (same row height 32px as nav items)
- Each row: project name + health dot (right-aligned)
- Divider before "+ Add Project" row
- "+ Add Project" row: `var(--accent)` colored label, plus icon

### 3.2 Sidebar Section Header

Groups nav items visually. Not clickable.

- Height: 24px
- Padding: `0 12px`
- Font: `10px`, `500` weight, uppercase, `letter-spacing: 0.06em`, `var(--text-muted)`
- Margin-top: `16px` (except first group)
- No background, no border

### 3.3 Nav Item

Each navigable destination in the sidebar.

- Height: 32px
- Padding: `0 12px`
- Border-radius: `var(--radius-md)` (inside sidebar, with 4px margin each side)
- Layout: flex row, items-center, gap: `8px`
- Icon: `16px`, color inherits from text
- Label: `13px`, `var(--text-secondary)` default

**States**:
- Default: icon + label in `var(--text-secondary)`
- Hover: background `var(--bg-elevated)`, text `var(--text-primary)`
- Active (current page): background `var(--accent-glow)`, text `var(--accent)`, icon `var(--accent)`, `border-left: 2px solid var(--accent)`, padding-left reduced by 2px to compensate

**Nav Badge** (notification count — only shown when something needs attention):
- Position: `margin-left: auto`
- Height: `16px`, min-width `16px`, border-radius `var(--radius-full)`
- Background: `var(--danger)` for errors, `var(--warning)` for warnings
- Font: `10px`, white, `font-weight: 500`

**Nav items list** (in order):
- Overview
- Deploy
- Containers
- Logs
- Proxy
- Domains
- Requests
- Servers
- Accessories
- _(divider)_
- Audit
- Config

### 3.4 Environment Switcher

Pinned to the bottom of the sidebar. Lets users switch between kamal destinations (production, staging, etc.).

- Height: 52px
- Border-top: `1px solid var(--border)`
- Padding: `0 12px`
- Layout: flex column, justify-center, gap `6px`
- Label above pills: `10px` uppercase `var(--text-muted)` "Environment"
- Pills row: flex row, gap `4px`, flex-wrap

**Environment Pill**:
- Height: `20px`, padding `0 8px`
- Border-radius: `var(--radius-full)`
- Font: `11px`, `500` weight
- Active: `background: var(--accent-muted)`, `color: var(--accent)`, no border
- Inactive: `background: transparent`, `border: 1px solid var(--border)`, `color: var(--text-muted)`
- Hover (inactive): `border-color: var(--border-strong)`, `color: var(--text-secondary)`
- "+ Add" pill: dashed border, `var(--text-muted)`

---

## 4. Topbar

Fixed at the top across all pages.

- Height: `48px`
- Background: `var(--bg-surface)`
- Border-bottom: `1px solid var(--border)`
- Padding: `0 20px`
- Layout: flex row, items-center, justify-between
- Z-index: 10 (above content, below modals)

**Left zone**: Page title — `15px`, `500` weight, `var(--text-primary)`, with optional breadcrumbs at `12px var(--text-muted)` below it (only if page is nested more than one level).

**Center zone** (optional, deploy-specific): Deploy lock indicator (see component §12.7). Only visible when a deploy lock is held. Flex-centered.

**Right zone**: flex row, gap `8px`, items-center:
- Last-refreshed label: `12px var(--text-muted)` e.g. "Refreshed 12s ago"
- Refresh icon-button
- Primary action button (e.g. "Deploy") — context-specific, not on every page

---

## 5. Breadcrumbs

Used only when a page is more than one level deep (e.g., Container → Logs for a specific container).

- Layout: flex row, gap `4px`, items-center
- Font: `12px`, `var(--text-secondary)`
- Separator: `/` character in `var(--text-muted)`, `0 2px`
- All items except last: `var(--text-muted)`, hover `var(--text-secondary)`, underline on hover
- Last item: `var(--text-primary)`, not linked
- No background, no border, no box of any kind

---

## 6. Tabs

Used for sub-sections within a page (e.g., Proxy: [Routes] [Domains] [TLS]).

- Container: flex row, `border-bottom: 1px solid var(--border)`, `margin-bottom: 16px`
- Tab item: height `36px`, padding `0 12px`, cursor pointer
- Font: `13px`, no weight change
- Default: `var(--text-secondary)`
- Hover: `var(--text-primary)`
- Active: `var(--text-primary)`, `border-bottom: 2px solid var(--accent)` (positioned at container bottom, not tab bottom — use negative margin-bottom: -1px to overlap container border)
- No background color change on any tab state

---

## 7. Buttons

All buttons: `display: inline-flex`, `align-items: center`, `justify-content: center`, `border-radius: var(--radius-md)`, `font-family: var(--font-ui)`, `font-size: 13px`, `font-weight: 500`, `cursor: pointer`, `white-space: nowrap`, `transition` (see §1.6), `border: 1px solid transparent`.

### 7.1 Primary Button

Used for the main action on a page (Deploy, Confirm).

```
background:    var(--accent)
color:         var(--text-inverse)
border-color:  var(--accent)
height:        32px
padding:       0 12px
```

Hover: `background: var(--accent-hover)`, `border-color: var(--accent-hover)`
Active (mousedown): `opacity: 0.85`
Disabled: `opacity: 0.38`, `cursor: not-allowed`

### 7.2 Secondary Button

Used for supporting actions (Redeploy, Refresh, Save Config).

```
background:    transparent
color:         var(--text-primary)
border-color:  var(--border-strong)
height:        32px
padding:       0 12px
```

Hover: `background: var(--bg-elevated)`
Active: `background: var(--bg-elevated)`, `opacity: 0.8`

### 7.3 Ghost Button

Used for tertiary actions (Cancel at the top level, less important actions).

```
background:    transparent
color:         var(--text-secondary)
border-color:  transparent
height:        32px
padding:       0 12px
```

Hover: `background: var(--bg-elevated)`, `color: var(--text-primary)`

### 7.4 Danger Outline Button

Used for destructive actions that are not the primary CTA (e.g., Remove Accessory).

```
background:    transparent
color:         var(--danger)
border-color:  var(--danger-border)
height:        32px
padding:       0 12px
```

Hover: `background: var(--danger-bg)`

### 7.5 Danger Solid Button

Used only in final confirmation dialogs for irreversible actions (e.g., "Confirm Remove").

```
background:    var(--danger)
color:         #fff
border-color:  var(--danger)
height:        32px
padding:       0 12px
```

Hover: `filter: brightness(1.1)`

### 7.6 Icon Button

Used for compact actions (refresh, close, copy, download).

```
background:    transparent
border-color:  transparent
width:         28px
height:        28px
padding:       0
border-radius: var(--radius-md)
```

Icon inside: `16px`, `var(--text-muted)`
Hover: `background: var(--bg-elevated)`, icon becomes `var(--text-primary)`

Use this for: topbar refresh, modal close (×), log download, table row copy actions.

### 7.7 Split Button (Deploy with sub-options)

The primary Deploy button combined with a dropdown trigger for Redeploy / Setup.

- Left half: Primary button with main label, normal left padding, `border-right: 1px solid var(--accent-hover)`, `border-radius: var(--radius-md) 0 0 var(--radius-md)`
- Right half: Primary button, width `28px`, padding `0`, `border-radius: 0 var(--radius-md) var(--radius-md) 0`, contains only a chevron-down icon `12px`
- Right half hover: `background: var(--accent-hover)`
- Right half opens a dropdown menu of secondary deploy actions

### 7.8 Button with Icon

When a button includes an icon alongside a label:
- Icon: `14px`, positioned left of label
- Gap between icon and label: `6px`
- Spinner replaces icon during loading state; label stays visible

### 7.9 Button Sizes

Default is `height: 32px`. Only two other sizes exist:
- Small (`height: 26px`, `font-size: 12px`, `padding: 0 8px`): used inside table rows, compact toolbars
- Large (`height: 40px`, `padding: 0 16px`): used only for the main Deploy CTA on the Deploy page

---

## 8. Dropdown Menu

Floating menu that appears from a button click. Used by Split Button, context menus, project switcher.

```
background:    var(--bg-overlay)
border:        1px solid var(--border-strong)
border-radius: var(--radius-lg)
box-shadow:    var(--shadow-dropdown)
min-width:     160px
padding:       4px 0
```

**Menu Item**:
- Height: `28px`
- Padding: `0 12px`
- Font: `13px`, `var(--text-secondary)`
- Hover: `background: var(--bg-elevated)`, `color: var(--text-primary)`
- Active/pressed: `background: var(--bg-elevated)`, `opacity: 0.75`
- Icon (optional): `14px`, `var(--text-muted)`, left of label, gap `8px`
- Danger variant: default color `var(--danger)`, hover `background: var(--danger-bg)`

**Menu Separator**:
- `height: 1px`, `background: var(--border)`, `margin: 4px 0`

**Menu Section Label**:
- Height `20px`, padding `0 12px`, font `11px`, `var(--text-muted)`, uppercase tracking

Positioning: always `position: absolute`, prefer open-downward, flip to upward when less than 200px below the trigger. Z-index: `100`.

---

## 9. Form Components

### 9.1 Text Input

```
height:        32px
background:    var(--bg-base)
border:        1px solid var(--border)
border-radius: var(--radius-md)
padding:       0 10px
font-size:     13px
font-family:   var(--font-ui)
color:         var(--text-primary)
width:         100%  (default inside forms)
```

Placeholder: `var(--text-muted)`
Focus: `border-color: var(--accent)`, `outline: none` (no box-shadow, keep it flat)
Error state: `border-color: var(--danger)`
Disabled: `background: var(--bg-surface)`, `color: var(--text-muted)`, `cursor: not-allowed`

**Inline error message** below the input: `font-size: 12px`, `color: var(--danger)`, `margin-top: 4px`

### 9.2 Path Input

A text input for file system paths. Inherits all text input rules, plus:
- Font: `var(--font-mono)`
- Left icon: folder-open `14px` `var(--text-muted)`, `padding-left: 32px` on input
- Right: optional "Browse" button if a file picker is available

### 9.3 Search Input

- Height: `30px` (2px shorter for use atop tables)
- Same styling as text input
- Left icon: magnifier `13px` `var(--text-muted)`, `padding-left: 30px`
- Right: clear × icon-button, visible only when input has a value
- No form label needed — the magnifier icon self-labels

### 9.4 Select

Visually matches the text input. A custom select, not a native `<select>`:
- Styled like text input with chevron-down icon right-aligned (`padding-right: 32px`)
- Dropdown follows the Dropdown Menu component spec (§8)
- Selected option replaces the input text
- A "nothing selected" state shows a placeholder in `var(--text-muted)`

### 9.5 Toggle Switch

Used for boolean settings (autoscroll, auto-refresh, read-only proxy state).

```
Track:
  width:    28px
  height:   16px
  border-radius: 8px
  Off → background: var(--bg-elevated), border: 1px solid var(--border-strong)
  On  → background: var(--accent), border: none

Thumb:
  width:  12px, height: 12px
  border-radius: 50%
  background: white
  position: absolute, top 1px (off), left 2px (off) → left: 14px (on)
  transition: left 120ms ease
```

**Toggle with Label** (the usual pattern):
- Flex row, gap `8px`, items-center
- Label: `13px var(--text-secondary)`, left or right (right preferred)

### 9.6 Checkbox

- Box: `14px × 14px`, `border-radius: var(--radius-sm)`
- Unchecked: `border: 1px solid var(--border-strong)`, `background: var(--bg-base)`
- Checked: `background: var(--accent)`, `border-color: var(--accent)`, white checkmark SVG centered
- Focus-visible: `outline: 2px solid var(--accent)`, `outline-offset: 2px`

### 9.7 Form Group

The standard wrapper for a label + input pair:

```
display:       flex
flex-direction: column
gap:           4px

Label: font-size 12px, font-weight 500, color var(--text-secondary), margin 0
Input: (see 9.1)
```

Multiple form groups stack with `gap: 16px` in a form.

---

## 10. Status & Badge System

Color must never be the only signal. Every status indicator must include both a color and a text label or icon.

### 10.1 Status Dot

A small circle used inline with container names, server cards, nav items.

- Size: `8px × 8px`, `border-radius: 50%`
- `display: inline-block`, `flex-shrink: 0`

| State        | Fill color             | Extra                                                  |
| ------------ | ---------------------- | ------------------------------------------------------ |
| `running`    | `var(--success)`       | subtle ring: `box-shadow: 0 0 0 3px var(--success-bg)` |
| `warning`    | `var(--warning)`       | pulsing animation (see §10.6)                          |
| `stopped`    | `var(--danger)`        | —                                                      |
| `missing`    | `var(--text-muted)`    | —                                                      |
| `unknown`    | `var(--border-strong)` | —                                                      |
| `connecting` | `var(--info)`          | spinning animation                                     |

### 10.2 Badge / Pill

The standard label chip used in tables, rollback cards, container types.

```
display:       inline-flex
align-items:   center
height:        18px
padding:       0 6px
border-radius: var(--radius-full)
font-size:     11px
font-weight:   500
letter-spacing: 0.04em
text-transform: uppercase
white-space:   nowrap
```

| Variant   | Background           | Text color              |
| --------- | -------------------- | ----------------------- |
| `success` | `var(--success-bg)`  | `var(--success)`        |
| `warning` | `var(--warning-bg)`  | `var(--warning)`        |
| `danger`  | `var(--danger-bg)`   | `var(--danger)`         |
| `info`    | `var(--info-bg)`     | `var(--info)`           |
| `neutral` | `var(--bg-elevated)` | `var(--text-secondary)` |
| `accent`  | `var(--accent-glow)` | `var(--accent)`         |

Use `success` for: Running, Healthy, Success, TLS active.
Use `warning` for: Partial, Warning, Degraded.
Use `danger` for: Stopped, Failed, Error, TLS expired.
Use `info` for: Let's Encrypt, Staging, building.
Use `neutral` for: roles, types, generic labels.
Use `accent` for: "Running" on the current-version rollback card.

### 10.3 Tag (role, type, env labels)

For shorter non-status labels like `web`, `worker`, `main`, image tags, paths.

```
display:       inline-flex
align-items:   center
height:        18px
padding:       0 5px
border-radius: var(--radius-sm)
border:        1px solid var(--border)
background:    var(--bg-elevated)
font-size:     11px
font-family:   var(--font-mono)  ← monospace always
color:         var(--text-secondary)
```

### 10.4 Deploy Lock Badge

Shown in the topbar center only when a deploy lock is active.

```
display:       inline-flex
align-items:   center
gap:           6px
height:        28px
padding:       0 10px
border-radius: var(--radius-md)
background:    var(--warning-bg)
border:        1px solid var(--warning-border)
color:         var(--warning)
font-size:     12px
animation:     lock-pulse 2s ease-in-out infinite
```

`@keyframes lock-pulse`: border-color fades between `var(--warning-border)` and `var(--warning)` over 2s.

Icon: `lock-closed` `14px`, `var(--warning)`, left of label.
Label text: `"Locked · {actor}"` — actor is the username or hostname holding the lock.

### 10.5 Environment Badge

Compact pill used anywhere the current environment must be shown inline.

- Same dimensions as Badge (§10.2)
- `production`: danger variant (it's live — treat with respect)
- `staging`: info variant
- Custom destinations: neutral variant

### 10.6 Pulse Animation

For warning-state status dots and the lock badge border:

```css
@keyframes pulse {
  0%, 100% { opacity: 1; }
  50%       { opacity: 0.4; }
}
```

Apply with `animation: pulse 2s ease-in-out infinite`. Never use pulse on success or danger states — only warning (ambiguous, needs attention but not broken).

---

## 11. Table

The most used component in the app. Containers, domains, requests, audit, accessories — all are tables.

```
width:         100%
border-collapse: collapse
table-layout:  auto
```

No outer border, no outer border-radius. The table bleeds to the content area padding edges.

### 11.1 Table Header Row

```
height:        32px
border-bottom: 1px solid var(--border)
position:      sticky
top:           0
background:    var(--bg-base)  /* Must match page bg to work as sticky header */
z-index:       1
```

**Header Cell** (`<th>`):
```
padding:       0 12px
font-size:     11px
font-weight:   500
letter-spacing: 0.06em
text-transform: uppercase
color:         var(--text-muted)
text-align:    left
white-space:   nowrap
cursor:        default
```

Sortable header: `cursor: pointer`. Shows sort icon on hover (`↕` muted) and on active sort (`↑` or `↓` in `var(--accent)`). Active sort column header text becomes `var(--text-secondary)`.

Right-align numeric columns: apply `text-align: right` to both `<th>` and `<td>` for consistency.

### 11.2 Table Body Row

```
height:        40px  (default)
border-bottom: 1px solid var(--border)
background:    transparent
transition:    background-color 120ms ease
cursor:        default
```

Hover: `background: var(--bg-elevated)`
Selected: `background: var(--accent-glow)`, `border-left: 2px solid var(--accent)` (reduce first cell padding-left by 2px)
Expandable: `cursor: pointer`
Last row: keep `border-bottom` (avoids border-collapse edge cases)

### 11.3 Table Cell (`<td>`)

Base:
```
padding:       0 12px
font-size:     13px
color:         var(--text-primary)
white-space:   nowrap
vertical-align: middle
overflow:      hidden
text-overflow: ellipsis
max-width:     240px  (unless column is explicitly wide)
```

**Cell variants**:

| Variant        | Font                  | Color                 | Notes                                                                       |
| -------------- | --------------------- | --------------------- | --------------------------------------------------------------------------- |
| Primary text   | var(--font-ui) 13px   | var(--text-primary)   | Default                                                                     |
| Secondary text | var(--font-ui) 12px   | var(--text-secondary) | Metadata                                                                    |
| Mono           | var(--font-mono) 12px | var(--text-primary)   | IPs, ports, hashes, image tags                                              |
| Mono muted     | var(--font-mono) 11px | var(--text-muted)     | Long hashes, paths (truncated)                                              |
| Multi-line     | —                     | —                     | Primary line (13px) + secondary line (12px text-secondary), row height 48px |
| Badge cell     | —                     | —                     | Contains a Badge component, left-aligned                                    |
| Status cell    | —                     | —                     | Status dot + 6px gap + 13px label                                           |
| Number cell    | var(--font-mono) 13px | var(--text-primary)   | `text-align: right`, `font-variant-numeric: tabular-nums`                   |
| Actions cell   | —                     | —                     | `text-align: right`, icon-buttons visible only on row hover                 |

**Actions cell behavior**: buttons have `opacity: 0` by default. Parent `<tr>:hover` sets them to `opacity: 1`. This keeps the table clean at rest.

### 11.4 Expanded Row Detail Panel

When a table row is clickable for expansion:

- Below the clicked row, full `colspan` spans all columns
- Background: `var(--bg-surface)`, `border-bottom: 1px solid var(--border-strong)`
- Padding: `16px 12px`
- Content: key-value pairs in a 2-column or 3-column grid
- Animation: `max-height` transition from `0` to content height, `200ms ease-out`, `overflow: hidden`

### 11.5 Table Toolbar

Lives directly above a table. Contains search, filters, and a results count.

```
height:        40px
display:       flex
align-items:   center
gap:           8px
margin-bottom: 8px
```

Left: Search Input (240px wide), then filter Selects (120px each)
Right (margin-left auto): results count label `"N results"` in `12px var(--text-muted)`

### 11.6 Empty Table State

When a table has no rows to show:

- In `<tbody>`, a single `<tr>` with full `colspan`
- Height of the empty state cell: `160px`
- Content centered (flex column, items-center, justify-center)
- Icon: `32px`, `var(--text-muted)`, appropriate for the data type (containers icon for containers table, etc.)
- Title: `14px`, `500`, `var(--text-secondary)`
- Description (optional): `13px`, `var(--text-muted)`, `max-width: 260px`, centered
- CTA button (optional): Secondary style

### 11.7 Table Loading State

Replace all `<tbody>` rows with `N` skeleton rows (match the expected row count or default to 5). Each skeleton row has the same height as a real row. Cells contain skeleton lines (see §18.3 Skeleton Loader).

---

## 12. Terminal & Output Components

### 12.1 Terminal Pane

```
background:    var(--terminal-bg)
border:        1px solid var(--border)
border-radius: 0 0 var(--radius-md) var(--radius-md)  /* top is handled by pane header */
font-family:   var(--font-mono)
font-size:     12px
line-height:   1.6
color:         var(--terminal-text)
padding:       12px
overflow-y:    auto
overflow-x:    auto
white-space:   pre
min-height:    320px
max-height:    520px
resize:        vertical
```

Custom scrollbar (webkit):
```
::-webkit-scrollbar { width: 6px; height: 6px; }
::-webkit-scrollbar-track { background: transparent; }
::-webkit-scrollbar-thumb { background: var(--border-strong); border-radius: 3px; }
::-webkit-scrollbar-thumb:hover { background: var(--text-muted); }
```

### 12.2 Terminal Pane Header

Sits directly above the Terminal Pane, visually connected.

```
height:        32px
background:    var(--bg-elevated)
border:        1px solid var(--border)
border-bottom: none
border-radius: var(--radius-md) var(--radius-md) 0 0
padding:       0 12px
display:       flex
align-items:   center
justify-content: space-between
```

Left side: Status dot (§10.1) + `8px` gap + process name (13px `var(--font-mono)` `var(--text-secondary)`) — e.g. `kamal deploy`
Right side: flex row of icon-buttons: Autoscroll toggle (§12.6), Clear, Download

### 12.3 Log Line

A single line in the terminal pane.

```
display:       block  (or flex for timestamp column)
```

**Timestamped log format** (container logs, kamal-proxy access logs):
```
[timestamp]   [level?]   [message]

timestamp: min-width 72px, color var(--text-muted), user-select none
level:     colored per §12.4
message:   var(--terminal-text)
```

Between timestamp and message: at least `8px` gap (achieved with padding or a fixed-width span).

### 12.4 Log Line Level Colors

| Level   | Text color              | Background tint                                |
| ------- | ----------------------- | ---------------------------------------------- |
| `DEBUG` | `var(--text-muted)`     | none                                           |
| `INFO`  | `var(--text-secondary)` | none                                           |
| `WARN`  | `var(--warning)`        | none                                           |
| `ERROR` | `var(--danger)`         | `rgba(239, 68, 68, 0.04)` on the whole line    |
| `FATAL` | `var(--danger)`         | `rgba(239, 68, 68, 0.08)` + `font-weight: 500` |

Level keyword itself rendered as a tag: padded span with small caps, width-fixed (e.g. always 5 chars wide for consistent column alignment).

### 12.5 Deploy Output Pane (specialized terminal)

The terminal pane used specifically for streaming kamal command output. Inherits all terminal pane rules, plus:

**Stage Progress Bar** (above the pane header):
```
display:       flex
align-items:   center
gap:           0
height:        36px
background:    var(--bg-surface)
border:        1px solid var(--border)
border-bottom: none
border-radius: var(--radius-md) var(--radius-md) 0 0
padding:       0 16px
```

Each stage: `13px var(--text-muted)` with `→` separators between them.
- Completed stage: `var(--success)` with `✓` prefix
- Active stage: `var(--text-primary)` + `500` weight + inline spinner (14px)
- Pending stage: `var(--text-muted)`
- Failed stage: `var(--danger)` + `✗` prefix

Stages for `kamal deploy`: **Build** → **Push** → **Deploy** → **Verify**
Stages for `kamal setup`: **Bootstrap** → **Accessories** → **Build** → **Push** → **Deploy**
Stages for `kamal rollback`: **Lock** → **Switch** → **Verify**

**Output line color overrides** for kamal CLI output:
- Lines containing a hostname (e.g., `web-1.example.com`): text `var(--info)`
- Lines starting with `INFO` or `→`: text `var(--text-secondary)`
- Lines containing `ERROR` or `FATAL`: text `var(--danger)`
- Deploy success footer line: `var(--accent)` + `✓ Deployed in 42s`
- Error exit footer line: `var(--danger)` + `✗ Failed — exit code 1`

### 12.6 Autoscroll Control

A floating button that appears inside the terminal pane when the user scrolls up (breaking the autoscroll follow mode).

```
position:      sticky
bottom:        8px
right:         8px
float:         right
```

Styled as a small Primary button: `height: 26px`, label `↓ Resume`, font-size `12px`. Disappears (opacity 0, pointer-events none) when the user is at the bottom. Transition: `opacity 150ms`.

### 12.7 Waiting State (empty terminal before command starts)

When the pane is mounted but no command is running:
- Background: `var(--terminal-bg)`, same as active state
- Center content: blinking cursor `█` in `var(--accent)` + `8px` gap + `"Ready"` in `var(--text-muted)` mono
- Cursor blink: `@keyframes blink { 0%, 100% { opacity: 1 } 50% { opacity: 0 } }` at `1.2s step-start`

---

## 13. Metrics & Chart Components

### 13.1 Stat Card

Used in the dashboard overview row to show high-level metrics (deploy status, request count, error rate, etc.).

```
background:    var(--bg-surface)
border:        1px solid var(--border)
border-radius: var(--radius-lg)
padding:       16px
min-width:     140px
flex:          1
```

Layout (top to bottom):
1. **Label**: `11px`, `500`, uppercase, `letter-spacing: 0.06em`, `var(--text-muted)`, `margin-bottom: 8px`
2. **Value**: `24px`, `600`, `var(--text-primary)`, `line-height: 1`, `margin-bottom: 4px`
3. **Sub-label or trend**: `12px`, `var(--text-secondary)`

**Trend indicator** (optional, below value):
- `↑ 12%` in `var(--danger)` if the metric getting bigger is bad (error rate, latency)
- `↓ 12%` in `var(--success)` if the metric getting smaller is good
- `↑ 12%` in `var(--success)` if more is better (RPS, uptime)
- Always followed by a period label: `vs last hour`

**Stat card states**:
- Loading: show skeleton for label + value placeholders
- Error (could not fetch): value shows `—` in `var(--text-muted)`

### 13.2 Metric Row (inline metrics)

Used in the Request Traffic page header and elsewhere for tightly packed live numbers.

```
display:       flex
align-items:   center
gap:           16px
flex-wrap:     wrap
```

Each metric is `label: value` text, no border, no box:
- Label: `11px var(--text-muted)`
- Value: `13px var(--text-primary) 500`
- Separator: `· var(--text-muted)` (the character, not a CSS border)

### 13.3 Sparkline Chart

A small in-line time-series line chart. Used inside server cards (CPU, memory over time) and traffic monitor.

```
width:  100%
height: 40px
```

Implementation: SVG path. No axes, no grid lines, no labels.
- Line: `stroke: var(--accent)`, `stroke-width: 1.5`, `fill: none`
- Area fill: linear gradient from `var(--accent) at 30% opacity` (top) to `transparent` (bottom), applied as SVG `<linearGradient>` fill beneath the path
- Most recent data point: `<circle r="3" fill="var(--accent)">`
- Hover: vertical hairline (`stroke: var(--border-strong)`) + tooltip (§16.2) with exact value and timestamp

### 13.4 Progress Bar (server resource usage)

Used in server cards for CPU, memory, disk, load.

```
height:        4px
background:    var(--bg-elevated)
border-radius: var(--radius-full)
overflow:      hidden

.fill:
  height:        100%
  border-radius: var(--radius-full)
  transition:    width 400ms ease
```

Fill color based on value:
- `< 70%`: `var(--success)`
- `70% – 89%`: `var(--warning)`
- `≥ 90%`: `var(--danger)`

Always paired with a label row above (or beside) it:
- Left: metric name `11px var(--text-muted)` (e.g. "CPU")
- Right: value `11px var(--text-secondary)` (e.g. "67%")

### 13.5 Traffic Status Bar

A segmented horizontal bar representing request status code breakdown. Used in the Requests page header.

```
height:        8px
border-radius: var(--radius-full)
overflow:      hidden
display:       flex
```

Segments are flex children with `flex: [proportion]`:
- 2xx: `var(--success)` — always first (leftmost)
- 3xx: `var(--info)`
- 4xx: `var(--warning)`
- 5xx: `var(--danger)`

Hover over a segment: tooltip with label (e.g., "2xx: 847 requests, 88.3%").

Below the bar: a legend row with one legend item per present segment:
- Each item: `6px` color dot + `8px` gap + `11px var(--text-muted)` label + `8px` gap + `11px var(--text-secondary)` count

---

## 14. Cards

### 14.1 Server Card

Used in the Servers page, grid layout (3 columns default, 2 on narrow, 1 on mobile).

```
background:    var(--bg-surface)
border:        1px solid var(--border)
border-radius: var(--radius-lg)
padding:       16px
cursor:        pointer
transition:    border-color 120ms ease
```

Hover: `border-color: var(--border-strong)`
Click: navigates to per-server detail view

**Card layout (top to bottom)**:
1. **Header row**: hostname (mono 13px `var(--text-primary)` 500, truncate) + status dot (right, §10.1)
2. `margin-bottom: 14px`
3. **Metrics block**: 4 stacked groups with `gap: 10px` between them.
   Each group (CPU / Memory / Disk / Load Average):
   - Row: label (11px `var(--text-muted)`) + value (11px `var(--text-secondary)`, `margin-left: auto`)
   - Progress bar below (§13.4)
4. `margin-top: 12px`
5. **Footer**: Uptime label (12px `var(--text-muted)`)

### 14.2 Container Card (detail panel)

Shown in the expandable row panel of the Containers table, or as a standalone card in a server detail view.

```
background:    var(--bg-surface)
border:        1px solid var(--border)
border-radius: var(--radius-md)
padding:       12px
```

**Layout**:
- Header row: container name (mono 12px `var(--text-primary)`) + role tag + status dot, space-between
- Divider
- Key-value grid (2 columns): Image, Created, Ports, Host, Labels
- Action footer: [View Logs] ghost button + [Details] ghost button

### 14.3 Rollback Version Card

Listed inside the Rollback modal. Selectable, one per available version.

```
height:         72px
border:         1px solid var(--border)
border-radius:  var(--radius-md)
background:     var(--bg-surface)
padding:        0 14px
display:        flex
align-items:    center
gap:            12px
cursor:         pointer
transition:     border-color 120ms, background 120ms
```

Hover: `border-color: var(--border-strong)`, `background: var(--bg-elevated)`
Selected: `border: 2px solid var(--accent)`, `background: var(--accent-glow)` (reduce padding-left/right by 1px to compensate for 2px border)

**Layout (left to right)**:
1. Radio button (16px circle, custom styled, checked = solid `var(--accent)` fill)
2. **Text block** (flex column, flex 1, overflow hidden):
   - Line 1: commit message (13px `var(--text-primary)`, 500, truncate) + `"Running"` badge (if current, accent variant)
   - Line 2: author avatar initial (20px circle `var(--bg-elevated)`) + author name (12px `var(--text-secondary)`) + `·` + relative time (12px `var(--text-muted)`)
3. **Image tag** (mono 11px `var(--text-muted)`, right-aligned, flex-shrink 0, max-width 100px, truncate)

The currently-deployed version must always be listed first and prominently labeled.

---

## 15. Overlays

### 15.1 Modal

```
/* Backdrop */
position: fixed; inset: 0;
background: rgba(0, 0, 0, 0.70);
backdrop-filter: blur(2px);
z-index: 200;
display: flex; align-items: center; justify-content: center;

/* Container */
background:    var(--bg-surface)
border:        1px solid var(--border-strong)
border-radius: var(--radius-lg)
box-shadow:    var(--shadow-modal)
display:       flex
flex-direction: column
max-height:    80vh
overflow:      hidden
```

Width variants:
- Default: `480px`
- Rollback (list content): `560px`
- Wide (config diff, YAML): `760px`

**Modal Header**:
```
height:        52px
padding:       0 20px
display:       flex
align-items:   center
justify-content: space-between
border-bottom: 1px solid var(--border)
flex-shrink:   0
```
Title: `15px`, `500`, `var(--text-primary)`
Close: icon-button (§7.6) with × icon, right side

**Modal Body**:
```
padding:       20px
overflow-y:    auto
flex:          1
```

**Modal Footer**:
```
height:        60px
padding:       0 20px
display:       flex
align-items:   center
justify-content: flex-end
gap:           8px
background:    var(--bg-base)
border-top:    1px solid var(--border)
border-radius: 0 0 var(--radius-lg) var(--radius-lg)
flex-shrink:   0
```
Buttons order: Cancel (ghost or secondary) on left, Confirm (primary or danger solid) on right.

### 15.2 Confirm Dialog

A small, focused dialog for irreversible confirmations. No modal body overflow.

- Width: `360px`
- No scrolling
- Body: `24px` padding, flex column, `gap: 12px`

**Body content**:
- Icon row: `32px` icon centered, `var(--warning)` for warnings, `var(--danger)` for destructive
- Title: `14px`, `500`, `var(--text-primary)`, centered
- Description: `13px`, `var(--text-secondary)`, `max-width: 280px`, centered, `text-align: center`

Footer same as modal footer (§15.1). For destructive confirms: Cancel (ghost) + Danger Solid button.

### 15.3 Toast Notification

Appears in the top-right corner of the viewport, stacked if multiple.

```
position:      fixed
top:           16px
right:         16px
z-index:       300
display:       flex
flex-direction: column
gap:           8px
width:         320px
```

Individual toast:
```
background:    var(--bg-overlay)
border:        1px solid var(--border-strong)
border-radius: var(--radius-lg)
border-left:   3px solid [type color]  /* overrides left border */
box-shadow:    var(--shadow-toast)
padding:       12px 14px
display:       flex
flex-direction: column
gap:           4px
```

**Top row**: icon (16px, type-colored) + 8px gap + main message (13px `var(--text-primary)` 500) + `margin-left: auto` + close icon-button (16px × 16px)

**Sub-message row** (optional): 12px `var(--text-secondary)`

**Progress bar** (bottom, inside toast):
```
height:        2px
background:    var(--border)
margin:        8px -14px -12px  /* extends to edges */
```
Inner fill: type color, `animation: shrink [duration]s linear forwards`
`@keyframes shrink { from { width: 100% } to { width: 0% } }`

Dismissal timing: Success = 4s, Warning = 6s, Error = no auto-dismiss (manual ×)

Toast entry: `transform: translateX(calc(100% + 16px))` → `translateX(0)`, `opacity: 0 → 1`, `transition: 200ms ease-out`
Toast exit: `opacity: 1 → 0`, `transform: scale(0.96)`, `transition: 150ms ease-in`

Type → border-left color mapping:
- `success`: `var(--success)`
- `warning`: `var(--warning)`
- `error`: `var(--danger)`
- `info`: `var(--info)`

### 15.4 Tooltip

Appears on hover after a 300ms delay. Disappears immediately on mouse-leave.

```
background:    var(--bg-overlay)
border:        1px solid var(--border)
border-radius: var(--radius-md)
padding:       4px 8px
font-size:     12px
color:         var(--text-primary)
max-width:     200px
white-space:   normal
pointer-events: none
z-index:       400
```

Arrow: 5px CSS triangle. Colored to match background. Positioned based on preferred side.
Auto-flip: if tooltip would overflow viewport edge, flip to the opposite side.

### 15.5 Popover

Click-triggered, more content than a tooltip. Used for expanded filter options, SSH key detail.

```
background:    var(--bg-overlay)
border:        1px solid var(--border-strong)
border-radius: var(--radius-lg)
box-shadow:    var(--shadow-dropdown)
padding:       14px
max-width:     300px
z-index:       150
```

Dismiss: click outside or press Escape.

---

## 16. Feedback & State Components

### 16.1 Empty State

Used when a view has no data. Present a reason and a path forward.

```
display:       flex
flex-direction: column
align-items:   center
justify-content: center
padding:       40px 20px
gap:           8px
```

- Icon: `32px`, `var(--text-muted)` — matches the data type, not a generic sad face
- Title: `14px`, `500`, `var(--text-secondary)`, centered
- Description: `13px`, `var(--text-muted)`, `max-width: 260px`, centered, `text-align: center`
- CTA button (optional): secondary style, `margin-top: 8px`

**Copy rules**: Title is factual ("No containers found"). Description explains why and what to do ("Run `kamal setup` to deploy your application for the first time."). No exclamation marks, no apologies.

### 16.2 Loading Spinner

Three sizes:

| Name   | Size | Use case                                    |
| ------ | ---- | ------------------------------------------- |
| Inline | 14px | Inside a button while loading, next to text |
| Panel  | 24px | In a card or pane while data fetches        |
| Page   | 40px | Full-page first load (rare)                 |

Implementation: SVG circle with `stroke-dasharray` and `stroke-dashoffset` animation, or a CSS border trick:
```css
.spinner {
  border: 2px solid var(--bg-elevated);
  border-top-color: var(--accent);
  border-radius: 50%;
  animation: spin 600ms linear infinite;
}
@keyframes spin { to { transform: rotate(360deg); } }
```

Never show a spinner for an operation expected to complete in < 200ms.

### 16.3 Skeleton Loader

Replaces content while data loads. Use immediately on mount — never show a blank panel.

```css
.skeleton {
  background: linear-gradient(
    90deg,
    var(--bg-elevated)    0%,
    var(--bg-overlay)    50%,
    var(--bg-elevated)  100%
  );
  background-size: 200% 100%;
  animation: shimmer 1.5s ease-in-out infinite;
  border-radius: var(--radius-sm);
}
@keyframes shimmer {
  0%   { background-position: 200% 0; }
  100% { background-position: -200% 0; }
}
```

Shape the skeleton div to match the content it replaces:
- Text line: `height: 12px`, `border-radius: 6px`
- Short text: `width: 40%`
- Medium text: `width: 65%`
- Long text: `width: 85%`
- Table cell: `height: 12px`, full cell width
- Stat value: `height: 24px`, `width: 60px`
- Circle (avatar, status dot): `border-radius: 50%`
- Never show skeleton for > 5 seconds; fall back to error state

### 16.4 Inline Error

For component-level failures (single panel or card failed to load):

```
background:    var(--danger-bg)
border:        1px solid var(--danger-border)
border-radius: var(--radius-md)
padding:       12px
display:       flex
align-items:   flex-start
gap:           10px
```

- Icon: `alert-circle`, `16px`, `var(--danger)`, `flex-shrink: 0`
- Right block: title (13px `var(--danger)` 500) + message (12px `var(--text-secondary)` below, margin-top 2px)
- Retry button: ghost style, `height: 26px`, `font-size: 12px`, `margin-top: 8px`

### 16.5 Banner / Alert

Full-width informational bar. Used for: deploy lock notice, pending upgrade, TLS expiry warning.

```
width:         100%
padding:       0 16px
height:        40px
display:       flex
align-items:   center
gap:           10px
border-left:   3px solid [type color]
background:    [type]-bg
font-size:     13px
color:         var(--text-primary)
```

Type colors follow the §10.2 badge system. Right side: optional action link (13px `var(--accent)` underline) + `margin-left: auto` + optional dismiss icon-button.

For multi-line banners (detailed warning), remove fixed height, add `padding: 12px 16px`.

---

## 17. Page-Specific Layouts

### 17.1 Containers Page

```
┌────────────────────────────────────────────────────────┐
│ "Containers"                   Auto-refresh: ON  [↻]  │
├────────────────────────────────────────────────────────┤
│ [🔍 Search containers]  [Role ▾]  [Host ▾]    12 rows  │
├──────────────────────────────────────────────────────  │
│  ● │ Name      │ Role  │ Image        │ Host │ Status │
├──────────────────────────────────────────────────────  │
│  ● │ myapp-... │ web   │ myapp:abc12  │ w-1  │ ● Running │
│  ─ expanded row ────────────────────────────────────── │
│    Image: myapp:abc1234f  Port: 3000   Host: web-1    │
│    Created: 2h ago        Labels: [role=web] [+2]     │
│                              [View Logs]  [Copy ID]   │
│  ─────────────────────────────────────────────────── │
│  ● │ myapp-... │ web   │ myapp:abc12  │ w-2  │ ● Running │
└────────────────────────────────────────────────────────┘
```

### 17.2 Deploy Page

```
┌────────────────────────────────────────────────────────┐
│ "Deploy"           [● Locked · alice] [Deploy ▾][Cancel]│
├───────────────────────────────┬────────────────────────┤
│ Terminal pane                 │ Stage progress         │
│ (fills height)                │                        │
│                               │ ✓ Build                │
│ → Building image...           │ ✓ Push                 │
│ → Pushing to registry...      │ → Deploy  ◌            │
│ web-1.example.com             │   Verify               │
│ ✓ Deployed in 48s             │ ─────────────────────  │
│                               │ web-1  ✓               │
│                               │ web-2  ◌               │
└───────────────────────────────┴────────────────────────┘
```

Stage progress sidebar: `width: 200px`, `flex-shrink: 0`, `padding: 16px`, `border-left: 1px solid var(--border)`

### 17.3 Logs Page

```
┌────────────────────────────────────────────────────────┐
│ "Logs"  [web-1.example.com ▾]  [myapp-web ▾]  [↓ Follow]│
├────────────────────────────────────────────────────────┤
│                                                        │
│ 14:32:01  INFO  App started on port 3000               │
│ 14:32:02  INFO  GET /health 200 1ms                    │
│ 14:32:15  ERROR PG::ConnectionError: connection ...    │
│ 14:32:16  INFO  Retrying connection (1/3)...           │
│                                                        │
│                                        [↓ Resume] ← floating │
└────────────────────────────────────────────────────────┘
```

Terminal pane fills all remaining height (`flex: 1`). No max-height cap on this page.

### 17.4 Proxy Dashboard Page

```
┌────────────────────────────────────────────────────────┐
│ "Proxy"                                        [↻]     │
├─────────────────────────────────────────────────────── │
│ [Routes] [Services] [TLS]  ← Tabs                      │
├────────────────────────────────────────────────────────┤
│ Host              Path  Service    Targets  TLS  Active │
│ myapp.com         /     myapp      3 ✓      LE   ◉     │
│ www.myapp.com     /     myapp      3 ✓      LE   ◉     │
│ api.myapp.com     /     myapp-api  2 ✓      LE   ◉     │
└────────────────────────────────────────────────────────┘
```

### 17.5 Requests Page

```
┌────────────────────────────────────────────────────────┐
│ "Requests"  RPS: 142 · Error rate: 0.8% · P95: 87ms   │
├────────────────────────────────────────────────────────┤
│ ████████████████▒▒░░  ← traffic status bar             │
│ ● 2xx: 987  ● 3xx: 41  ● 4xx: 9  ● 5xx: 3            │
├────────────────────────────────────────────────────────┤
│ [🔍 Search path]  [Status ▾]  [Last: 15 min ▾]  1040  │
├────────────────────────────────────────────────────────┤
│ Time      Method  Path             Status  Latency     │
│ 14:33:01  GET     /api/users       200     12ms        │
│ 14:33:01  POST    /api/sessions    201     88ms        │
│ 14:33:00  GET     /api/payments    500     1243ms  ← danger row tint │
└────────────────────────────────────────────────────────┘
```

Request table row: if status ≥ 500, apply `background: var(--danger-bg)` to the row.

### 17.6 Rollback Modal

```
┌───────────── Roll Back ─────────────── ✕ ─┐
│ Select a version to roll back to.          │
├────────────────────────────────────────────┤
│ ○  abc1234  Add retry logic for PG   2h   │  ← "Running" badge
│ ●  def5678  Fix invoice template     6h   │  ← selected
│ ○  ghi9012  Bump Rails to 7.2        1d   │
│ ○  jkl0123  Add caching layer        3d   │
├────────────────────────────────────────────┤
│               [Cancel]  [Roll Back →]      │
└────────────────────────────────────────────┘
```

### 17.7 Overview / Dashboard Page

```
┌────────────────────────────────────────────────────────┐
│ "myapp · main"                  Deployed 2h ago  [↻]  │
├────────────────────────────────────────────────────────┤
│ [Deploy Status] [Containers] [RPS] [Error %] [P95] [Uptime] ← stat cards row │
├──────────────────────────────────┬─────────────────────┤
│ Container table (last 10 rows)   │ Server cards        │
│ compressed view, no toolbar      │ (compact variant)   │
│                                  │                     │
│ [View all containers →]          │ web-1 ✓  web-2 ✓  │
├──────────────────────────────────┴─────────────────────┤
│ Recent activity (last 5 events)                        │
│ ✓ Deploy · abc1234 · Alice · 2h ago                   │
│ ✓ Deploy · def5678 · Bob · 8h ago                     │
└────────────────────────────────────────────────────────┘
```

---

## 18. Utility Components

### 18.1 Key-Value Pair

Used in detail panels, server info, config sections.

```
display:       flex
align-items:   baseline
gap:           12px
```

- Key: `min-width: 120px`, `font-size: 12px`, `color: var(--text-muted)`, no-wrap
- Value: `font-size: 13px`, `color: var(--text-primary)`, wraps if needed

For mono values (IPs, hashes, paths): value uses `var(--font-mono)` `12px`.

**Copyable value**: on hover, show a tiny copy icon-button (12px) to the right of the value. On click: copy to clipboard, icon briefly becomes a checkmark.

Multiple key-value pairs stack with `gap: 8px` in a `flex-direction: column` wrapper.

### 18.2 Divider

```css
.divider-h { height: 1px; background: var(--border); margin: 16px 0; }
.divider-v { width: 1px; background: var(--border); align-self: stretch; }
```

No decorative dividers. Dividers mark structural boundaries only (e.g., between modal header and body, between sidebar sections).

### 18.3 Time Display

All relative timestamps must:
1. Render the relative form by default: `"3 minutes ago"`, `"2 hours ago"`, `"Yesterday"`
2. Switch to absolute (`"Jun 14, 2025 14:32"`) for times > 24h
3. Carry a `title` attribute (or tooltip on hover) showing the full ISO 8601 timestamp: `"2025-06-14T14:32:01Z"`

Font: always `var(--text-muted)` `12px`. Never call attention to timestamps; they are reference data.

### 18.4 SSH Connection Indicator

Used beside a server hostname anywhere a per-server connection state matters.

- A `8px` status dot (§10.1 variants)
- `connecting` state: use the spinning spinner dot (14px spinner)
- Tooltip on the dot: `"Connected · 42ms"` or `"Connection failed: timeout"`

### 18.5 Pagination

```
display:       flex
align-items:   center
gap:           4px
margin-top:    12px
```

- "Showing 1–50 of 248" label: `12px var(--text-muted)`, `margin-right: auto`
- Prev / Next buttons: Ghost style, `height: 28px`, `width: 28px`, `padding: 0`, icon only (chevron)
- Page number buttons: `height: 28px`, `width: 28px`, `font-size: 12px`, Ghost style default, Primary style for active page
- Ellipsis `…`: `var(--text-muted)` centered in 28px space

### 18.6 YAML / Code Viewer

```
background:    var(--bg-base)
border:        1px solid var(--border)
border-radius: var(--radius-md)
padding:       0
overflow:      hidden
```

Header bar:
```
height:        32px
padding:       0 12px
display:       flex
align-items:   center
justify-content: space-between
background:    var(--bg-elevated)
border-bottom: 1px solid var(--border)
font-size:     12px
color:         var(--text-muted)
font-family:   var(--font-mono)
```

Code body:
```
padding:       12px 16px
font-family:   var(--font-mono)
font-size:     12px
line-height:   1.6
overflow:      auto
```

Syntax colors: see §1.1 syntax tokens.

Line numbers: left column, `min-width: 28px`, `text-align: right`, `padding-right: 16px`, `color: var(--text-muted)`, `user-select: none`, `border-right: 1px solid var(--border)`

Copy button: icon-button in the header bar, right side. On click: transitions to ✓ for 2 seconds.

### 18.7 Diff Viewer (Config Compare)

Built on top of the YAML Viewer. Two side-by-side panes.

```
display:       grid
grid-template-columns: 1fr 1fr
gap:           0
border:        1px solid var(--border)
border-radius: var(--radius-md)
overflow:      hidden
```

Each pane header: shows `"base"` or `"staging"` label in the header bar.

Diff line types:
- **Added**: `background: rgba(16, 185, 129, 0.08)`, `border-left: 2px solid var(--success)`, `padding-left: calc(16px - 2px)`
- **Removed**: `background: rgba(239, 68, 68, 0.08)`, `border-left: 2px solid var(--danger)`, `padding-left: calc(16px - 2px)`
- **Unchanged**: default code body style

---

## 19. Accessibility Baseline

These rules are non-negotiable. Every component must satisfy all of them.

1. **Focus visible**: Every interactive element must have `:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; }`. Never use `outline: none` without a replacement. The `focus` style may be hidden (using `:focus:not(:focus-visible)`), but `:focus-visible` must always be present.

2. **Color + shape**: Every status signal must use color plus at least one other differentiator (icon, label, shape, pattern). Never rely on color alone.

3. **Minimum contrast**: `var(--text-primary)` on `var(--bg-base)` must clear 7:1. `var(--text-secondary)` on `var(--bg-surface)` must clear 4.5:1. `var(--accent)` on `var(--bg-base)` must clear 3:1 (used for large text and UI components, not body text).

4. **Keyboard navigation**: All interactive elements must be reachable by Tab. Dropdown menus must support arrow keys. Modals must trap focus. Escape must close modals and dropdowns.

5. **ARIA**: Tables must have `role="table"` with proper `thead` / `tbody` / `th scope`. Status dots must have `aria-label`. Icon-only buttons must have `aria-label` or `title`. Modals must use `role="dialog"` with `aria-labelledby`.

6. **Reduced motion**: Any animation that is purely aesthetic must be disabled under `@media (prefers-reduced-motion: reduce)`. Deploy stage transitions and essential loading spinners may remain.

---

## 20. Implementation Rules for Code Generation

When writing any UI code for kamal-ui, always follow these rules in addition to the component specs above:

1. **Token-only colors**: Never write `color: #10B981` — always `color: var(--accent)`. This makes theming possible later.

2. **Monospace data**: IP addresses, port numbers, commit hashes, image tags, container names, file paths, command output, YAML — all must use `font-family: var(--font-mono)`.

3. **Skeleton first**: When a component fetches data on mount, render skeleton placeholders immediately. Never show a white/blank flash.

4. **Tables need empty states**: A `<tbody>` with zero rows must always contain an empty-state row spanning all columns. Zero-row `<tbody>` with no content is always a bug.

5. **Terminal output whitespace**: The deploy output and log panes must use `white-space: pre` and `overflow-x: auto`. The kamal CLI output uses tabs and formatting that must be preserved.

6. **Autoscroll logic**: A log pane autoscrolls to the bottom as new lines arrive unless the user has manually scrolled up. Detect this with a scroll event listener: if `scrollTop + clientHeight < scrollHeight - threshold (8px)`, the user has scrolled up and autoscroll should pause. Show the Resume control (§12.6).

7. **Relative time updates**: Relative timestamps ("3 minutes ago") must be re-calculated periodically (every 30s). They must not be static strings baked in at render time.

8. **Status dot always paired**: Never render a status dot alone. Always pair it with a text label or at minimum an `aria-label` on the dot element.

9. **Actions in tables only on hover**: Table row actions (buttons in the rightmost cell) must be visually hidden at rest and appear only on row hover. This keeps the table scannable.

10. **No horizontal app scroll**: The app shell must never produce a horizontal scrollbar. Individual content zones (terminal panes, wide tables, code viewers) may scroll internally, but the outer shell does not.
