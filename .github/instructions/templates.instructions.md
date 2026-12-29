---
applyTo: "_layouts/**,_includes/**"
description: "Templates realise wireframes and render subdomain JSON-LD"
---

- A template realises its wireframe in `_design/`. Its element tree, semantic tags and ontology variants follow the wireframe.
- `default.html` owns the page's landmarks: the skip link, one `<header>`, one `<main id="skip-target">` and one `<footer>`. Other templates and includes add none of these. A footer-like or header-like block inside content is a `<div>`.
- Genesis custom elements (`genesis-header`, `genesis-footer`, `genesis-environment`) never set a landmark role that an inner element already provides.
- Copy comes from data, never from the template. Shared head, header, navigation and footer ship with working defaults, so a subdomain that sets nothing still builds.
- `{% seo %}` needs `jekyll-seo-tag` in the consumer's plugins. Any new plugin a template needs is a change to the subdomain contract.
