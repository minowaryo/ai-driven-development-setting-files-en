---
paths:
  - "**/resources/js/**/*.{vue,jsx,tsx}"
  - "**/resources/js/**/{i18n,locales,lang}/**"
  - "**/resources/views/**"
  - "**/resources/css/**"
  - "**/lang/**"
  - "docs/product/mockups/**"
  - "docs/product/ui-guidelines.md"
---

# 16-ui-design.md — UI / UX Standard

Every screen looks and behaves like one product. The project's specifics (reference screens,
tokens, class patterns, shared components, words on screen) are in `docs/product/ui-guidelines.md`:
read it before the first UI change of a session.

## Order of work

1. Reuse a shared component.
2. Else copy the reference screen of the same type, class for class.
3. Else build the new pattern as a component and add it to `ui-guidelines.md` in the same commit.

Never give an existing element (title, table, badge, filter, empty state) a second look.

## UX

- One screen, one question: what answers it comes first; the rest folds away or is one link away. No screen, tab or menu item the task does not ask for.
- A title, one line saying what the screen is for, a way back (breadcrumb), at most one primary action.
- The user's words, not system words; a state reads as who / what / when.
- Every empty state says what to do next.
- An action the user may not take is shown disabled with the reason — never shown and then refused.
- Required fields are marked; errors sit under the field and say how to fix it; after a save the screen shows the new state.
- Destructive actions ask first; no dialog inside a dialog; long work gets its own page.
- Filters, search and selection live in the URL, so a shared link opens the same view.
- Works by keyboard (real buttons and links, visible focus), at phone width with no sideways page scroll, in light and dark.

## Visual

- Tokens only — semantic colors, the type scale, the spacing steps in the guidelines. No hex, raw palette shades or arbitrary `[...]` values.
- Color carries meaning only (the guidelines list each) and never alone: add an icon or a word.
- Hierarchy: one primary line per row or block; codes, dates and owners smaller and muted; numbers in columns aligned (tabular).
- One icon set at the guideline sizes; an icon-only button has an accessible name.
- A class pattern needed on a second screen becomes a component.

## Before reporting UI work

- [ ] Matched the reference screen; no new tokens or one-off looks
- [ ] The UX list holds (title line, empty state, disabled with reason, URL state, keyboard, phone width, dark)
- [ ] Built, and opened next to its reference screen
- [ ] The report lists "Design choices for review": what the guidelines did not settle
