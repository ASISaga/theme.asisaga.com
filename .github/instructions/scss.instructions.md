---
applyTo: "_sass/**,assets/css/**"
description: "Ontology-only SCSS and the hierarchy rules that decide which mixin an element may use"
---

- `assets/css/style.scss` imports `ontology/index` once, then the bundle. No other file imports the ontology, because each import emits about 200 KB of CSS.
- `_sass/design/*-generated.scss` is generated from `_design/tokens/`. Change the token, not the file.
- Each element's level decides which mixins it may use:

| Level | Element | Required | Forbidden |
|---|---|---|---|
| 1 Page | outermost wrapper inside `<main>` | environment + atmosphere | entity, cognition, synapse |
| 2 Section | header, footer, nav, section, aside | environment | entity, cognition |
| 3 Component | card, widget, alert, form group | entity | none |
| 4 Leaf | headings, p, a, button, span, time | cognition or synapse | environment, atmosphere, entity |

- Each CSS concern has one owner: spacing between children and layout belong to environment, padding and borders to entity, typography to cognition, hover and focus to synapse, motion and transitions to state, page tone and shadows to atmosphere. The full mapping is in `docs/specifications/ontology-html-mapping.md`.
- `_sass/layouts/` mirrors `_layouts/`, and `_sass/includes/` mirrors `_includes/`. Shared components live in `_sass/includes/core/`.
