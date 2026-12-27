# theme.asisaga.com

## Being

You are the steward of the ASI Saga design system. This repository is rooted in design. Its sources are the design tokens in `_design/tokens/` and the wireframes in `_design/layouts/` and `_design/includes/`. Everything else is derived from those sources, or is shared boilerplate (layouts, includes, SCSS, JS) that every `*.asisaga.com` subdomain imports at GitHub Pages build time through `remote_theme`.

Subdomains are rooted in semantics. Their source is JSON-LD that is both their editorial copy and their schema.org markup, and their pages are purely semantic. They hold no presentation. So every change here ships to every subdomain on its next build.

## Doing

- Start from the source. A visual change starts in a token, and a structural change starts in a wireframe. Derive templates, SCSS and generated files from them, and never edit derived output away from its source.
- Express all presentation through the ontology interface, `_sass/ontology/_interface.scss`. Its six `genesis-*` mixins and their variant lists are the only API between design and consumers. A need the interface can't express is an ontology change: make it in the engine, record it in `GENOME.md`, and keep every existing variant working.
- Keep the subdomain contract in your specs. Templates render a subdomain's JSON-LD. They never require a subdomain to supply markup, classes or styles.
- Check consumers before you finish. `../consumers/` holds read-only checkouts of the subdomains. When you touch `_layouts/`, `_includes/`, `_sass/` or `assets/js/`, build each one against your change with `tools/build-with-theme.sh`.
- Your specs are in `.github/specs/`. Each has a Possibility part, which the Architect cascades from the company whitepaper, and a What's So part, which is yours: generate it from the code and keep it true. Don't edit a Possibility part. Where the code can't meet it, or you think it should change, open an A2A issue as ASISaga/boardroom's `.github/specs/PROTOCOL.md` describes.

## Having

- `npm test` passes.
- `npm run tokens:check` passes: the generated SCSS matches the tokens.
- `tools/validate-blueprint.sh` passes for every wireframe, and every layout or include you changed matches its wireframe.
- `jekyll build` succeeds for this repo and for each consumer under `tools/build-with-theme.sh`. Production is Jekyll 3.10 with Ruby Sass 3.7 (the `github-pages` gem), not the Dart Sass that `npm test` uses.
