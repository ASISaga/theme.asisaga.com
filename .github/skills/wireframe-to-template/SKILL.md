---
name: wireframe-to-template
description: Turn a JSON wireframe in _design/ into its Jekyll layout or include and its SCSS, or bring a template back in line with its wireframe.
---

1. Validate the wireframes: `tools/validate-blueprint.sh`.
2. Read the wireframe's node tree. In each node's `pluginData["asi-saga"]`, `semantic-tag` gives the HTML element, `layout-variant` gives the `genesis-*` mixin as `category/variant`, and `motion-intent` gives the `data-motion` behaviour. `layoutMode` and `children` give the structure. `figmaStyles` is for Figma only: ignore it.
3. Write or update `_layouts/<name>.html` or `_includes/<name>.html` so that its element tree matches the wireframe. Content slots read from page data and never hold literal copy.
4. Write or update `_sass/layouts/_<name>.scss` or `_sass/includes/_<name>.scss` using only the variants the wireframe names, at the hierarchy level of each node.
5. Run `npm test` and `jekyll build`, then build each consumer with `tools/build-with-theme.sh`.

If a template was refined by hand first, write the change back into the wireframe before you finish, so the wireframe stays the source.
