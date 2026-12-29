---
applyTo: "assets/js/**"
description: "Shared JavaScript every subdomain loads"
---

- `_includes/head.html` loads `assets/js/common.js` and then the subdomain's `assets/js/script.js`. Keep that order and that file name: they are part of the subdomain contract.
- Animation uses the Motion library through `data-motion` attributes and `assets/js/common/motion-*.js`, and respects reduced motion.
- Behaviour hooks are `data-*` or ARIA attributes, never presentational classes.
