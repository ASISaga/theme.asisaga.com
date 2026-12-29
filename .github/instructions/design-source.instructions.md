---
applyTo: "_design/**"
description: "The design source: DTCG tokens and JSON wireframes"
---

- Tokens are W3C DTCG JSON, with colours in OKLCH. `npm run tokens:build` regenerates `_sass/design/*-generated.scss`. Commit the token and its regenerated SCSS together.
- Text tokens meet WCAG AA against the surface they sit on: lightness at most 0.55 on light surfaces, at least 0.80 on dark ones.
- A wireframe validates against `_design/schema/node.schema.json`, and its ontology variants exist in `_sass/ontology/_interface.scss`.
- Each wireframe in `_design/layouts/` has one template of the same name in `_layouts/`, and each one in `_design/includes/` has one in `_includes/`. Changing a wireframe means updating its template in the same change.
- `_design/DESIGN.md` describes intent. Where it disagrees with the token files, the token files win.
