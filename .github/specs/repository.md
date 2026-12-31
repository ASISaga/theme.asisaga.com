# Repository Specification

**Version**: 1.1.0  
**Status**: Active  
**Last Updated**: 2026-12-31

## Overview

The repository follows a tri-layer stack architecture: Data (Figma & DTCG JSON), Logic (Jekyll & Liquid), and Presentation (SCSS & Vanilla Motion).

## Implementation Status

This is a partial inventory of the requirements below, not a complete audit
of every requirement in `.github/specs/`. **Built** means the indicated part
exists in this checkout; **partial** means only part of the specified path
exists; **missing** means the specified artifact or integration was not found.
States do not establish end-to-end correctness.

| Requirement | State | Evidence and remaining gap |
|---|---|---|
| DTCG token source and SCSS generation | partial | `_design/tokens/*.json` and `.github/skills/style-dictionary/sd.config.mjs` generate `_sass/design/*-generated.scss`, imported by `_sass/ontology/_index.scss`. The specified `_data/tokens.yml` output is absent. |
| Spring physics token extensions | missing | The checked-in token files do not define the specified stiffness, damping and mass extensions. |
| Zero hard-coded hex or pixel values in the final build | partial | The token source itself contains pixel values, for example `_design/tokens/5-effects.json`; the final build has not been exhaustively audited. |
| Figma REST API layout to `_data/layout.yml` | missing | `_design/` contains local blueprints and `_data/design/` contains their copies, but the specified Figma REST-to-YAML integration was not found. |
| Blueprint synchronization | partial | `.github/skills/blueprint-to-code/scripts/blueprint-sync.sh` resolves local blueprints into `_data/design/`; its dry run reports 25 files would be updated. |
| Recursive semantic Liquid assembly | partial | `_includes/node.html` implements a recursive blueprint renderer, but production layouts do not call it or consume `_data/layout.yml`. |
| Jekyll layouts and semantic includes | built | `_layouts/` and `_includes/` provide the theme's existing Liquid assembly. |
| Dart Sass and ontological mixins | built | `assets/css/style.scss` imports the ontology and theme bundle; `npm test` compiles and validates SCSS. |
| Figma layout-key driven SCSS generation | missing | The specified `SCSS_Synthesizer` path translating layout keys to CSS was not found. |
| Motion library integration | partial | `assets/js/common/motion-*.js` supplies Motion utilities and presets, but the specified DTCG-driven `data-motion-type` orchestration was not found. |
| Named Token_DNA_Validator, Layout_Ontologist, Jekyll_Architect, SCSS_Synthesizer and Physics_Orchestrator skills | missing | Those named skill directories are absent from `.github/skills/`; existing style-dictionary, blueprint and motion skills cover parts of their intended work. |

The business requirements in `workflows.md` and `enterprise-capabilities.md`
describe BusinessInfinity Azure Functions and AOS-backed services, not this
theme's implementation. Their dispatcher, orchestration, knowledge, risk,
decision, covenant and agent APIs are absent from this checkout. These specs
may be stale against Boardroom 5.0 and require an Architect proposal rather
than implementation in the theme; no conclusion about the other repositories'
current code is implied.

## Details

1. Design Tokens: The "Genetic" Layer
Tokens are maintained natively in W3C DTCG Format to act as the universal DNA for the project.
 * JSON Schema: W3C DTCG Standard.
 * Motion Extensions: Includes $extensions for Spring Physics constants (Stiffness, Damping, Mass).
 * Recommended Library: Style Dictionary v4.
 * Agent Skill: Token_DNA_Validator
   * Logic: Transforms DTCG JSON into _sass/_tokens.scss variables and _data/tokens.yml for Jekyll access.
   * Constraint: Zero hard-coded hex or pixel values in the final build.
2. Figma Layout: The "Skeletal" Layer
The Figma JSON Schema (REST API v1) is the source of truth for structural hierarchy and spatial constraints.
 * Format: Agnostic JSON Node Tree (as per your provided example).
 * Agnostic Property Mapping:
   * layoutMode: "VERTICAL" \rightarrow flex-direction: column
   * layoutAlign: "STRETCH" \rightarrow width: 100%
 * Recommended Library: @figma/rest-api-spec.
 * Agent Skill: Layout_Ontologist
   * Logic: Identifies the "Being" of the UI (e.g., "Received Bubble" \rightarrow semantic <article> with a "left" orientation).
3. Jekyll Assembler: The "Semantic" Layer
Jekyll serves as the Logic Processor. It does not define design; it purely assembles the Skeletal Layer into Semantic HTML5.
 * Input: _data/layout.yml (The Figma JSON tree).
 * Implementation: Recursive Liquid Templates (_includes/node.html).
 * Agent Skill: Jekyll_Architect
   * Logic: Iterates through the JSON tree. It maps node name or type to the correct HTML5 tags.
   * Example: A node named "Header" becomes <header>, while "Input Field" becomes <input>.
4. SCSS Generator: The "Surface" Layer
SCSS is the rendering engine. It consumes the DNA (Tokens) and the Skeleton (Layout JSON) to apply visual rules.
 * Standard: Dart Sass.
 * Recommended Library: jekyll-sass-converter (v3+).
 * Agent Skill: SCSS_Synthesizer
   * Logic: Uses mixins to translate Figma-specific layout keys (itemSpacing, paddingLeft, etc.) into modern CSS Flexbox and Grid.
   * Architecture: _sass/ contains _layout.scss (logic-driven) and _tokens.scss (data-driven).
5. Vanilla Motion: The "Nervous System"
Interactive behaviors are managed by the framework-agnostic Motion library, executed post-render.
 * Recommended Library: motion (Vanilla JS package).
 * Agent Skill: Physics_Orchestrator
   * Action: Identifies animated nodes via data-attributes (e.g., data-motion-type="spring") generated by Jekyll.
   * Logic: Pulls values from the DTCG JSON and applies animate(element, keyframes, transition).
The Build Protocol Summary
| Step | Owner | Input | Output |
|---|---|---|---|
| 1. Define DNA | Designer / Agent | tokens.json | _data/tokens.yml & _sass/_tokens.scss |
| 2. Define Skeleton | Designer / Agent | layout.json | _data/layout.yml |
| 3. Assemble HTML | Jekyll | layout.yml | index.html (Semantic HTML5) |
| 4. Compile Styles | SCSS | _tokens.scss | assets/css/main.css |
| 5. Animate | Vanilla JS | motion.js | Interactive micro-interactions |
