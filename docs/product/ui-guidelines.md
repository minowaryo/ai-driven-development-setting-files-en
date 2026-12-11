# UI Guidelines

> This file defines the project-specific UI/design specifications.
> AI must always refer to this file when generating mockups or implementing the frontend.
> Product words, color meanings and other UX specifics of the project go in their own sections above
> "Design System" as the product needs them; the generic UI / UX rules are `.claude/rules/16-ui-design.md`.

---

## Design System

How screens are built so they look like one product. The working order, the UX list and the check
before reporting are in `.claude/rules/16-ui-design.md`. Fill this section in when the first screen
is approved on screen, and add a new pattern or shared component here in the same commit that
introduces it.

### Reference Screens

| Screen type | Copy from |
|---|---|
| List with filters and paging | `[path]` |
| Detail page | `[path]` |
| Form | `[path]` |

### Tokens

- **Color**: semantic tokens only — `[e.g. background / foreground / muted / border / primary / destructive]`. Not allowed: `[e.g. hex values, raw palette shades]`.
- **Color meanings** (color carries meaning only, always with an icon or word):

  | Meaning | Hue |
  |---|---|
  | Success / done | `[e.g. green]` |
  | Needs attention | `[e.g. amber]` |
  | Error / destructive | `[e.g. red]` |

- **Type**: page title `[classes]` · section title `[classes]` · body `[classes]` · secondary `[classes]` · font `[FONT]`
- **Space and shape**: page padding `[e.g. 16px]` · between blocks `[e.g. 16px]` · radius `[e.g. 8px]`
- **Layout**: breakpoints Mobile `< 768px`, Tablet `768px–1024px`, Desktop `> 1024px`; container max width `[e.g. 1280px]`
- **Icons**: library `[e.g. Heroicons / Lucide]`; sizes `[e.g. 16px inline / 20px button]`
- **Feedback after a save**: `[e.g. toast / the page shows the new state]`; paging `[e.g. 20 per page]`

### Patterns

| Pattern | Classes / markup |
|---|---|
| Page wrapper + title block | `[...]` |
| Table (header, row, empty row) | `[...]` |
| Filter bar | `[...]` |
| Form field (label, input, help, error) | `[...]` |
| Buttons (primary / secondary / destructive) | `[...]` |
| Badge / state | `[...]` |
| Empty block | `[...]` |

### Shared Components

| Need | Component |
|---|---|
| `[e.g. status badge]` | `[path]` |

---

## Mockup Creation Rules (for AI)

Instructions for AI when generating mockups:

1. Read this file (`ui-guidelines.md`) before generating HTML
2. Include the corresponding UC number in the file name (e.g. `screen-UC006-filter.html`)
3. Place the file in `docs/product/mockups/`
4. Add the screen to the list in `docs/product/mockups/README.md`
5. Do not use real data — render with dummy data
6. Interactions are not required (static HTML is fine)

### Mockup Generation Prompt Template

```
Read docs/product/use-cases.md [UC-XXX] and docs/product/ui-guidelines.md,
then generate an HTML mockup for [screen name] as docs/product/mockups/screen-UC[XXX]-[screen-name].html (e.g. screen-UC006-order-list.html).
Real data is not needed. Please use dummy data.
```
