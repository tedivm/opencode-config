---
name: authoring-diataxis-documentation
description: Use when project documentation needs to be created, audited, restructured, or migrated with Diátaxis—especially when readers cannot find the right kind of help, pages mix learning with reference, or docs have drifted from the code and specs. Don't use for code comments, commit messages, changelogs, release-note-only edits, or one-off spelling fixes.
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/opencode-config
---

# Authoring Diátaxis Documentation

Build and maintain documentation around two axes:

1. **Who it serves** — personas and their use cases, covering front-end users and system-level users.
2. **What need it meets** — the four Diátaxis forms: tutorial, how-to guide, reference, explanation.

Each persona gets a **sub-site** of its own; its home page is the **persona gateway**, a wayfinding layer that organizes the pages serving that persona under **Learn**, **Do**, **Reference**, and **Understand**. Persona gateways are not a fifth Diátaxis form.

## Route the task

| Task                                                             | Open first                                                                                                                                   | Then                                                                                                                                                                                                                                                                                                                        |
| ---------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Create a documentation set or docs for a new project             | [generate-from-scratch.md](references/generate-from-scratch.md)                                                                              | [personas-and-use-cases.md](references/personas-and-use-cases.md), [topic-inventory.md](references/topic-inventory.md), [documentation-architecture.md](references/documentation-architecture.md), [formatting-and-structure.md](references/formatting-and-structure.md), [content-matrix.md](references/content-matrix.md) |
| Update docs after a feature, behavior, API, UI, or config change | [update-existing-docs.md](references/update-existing-docs.md)                                                                                | [topic-inventory.md](references/topic-inventory.md), [content-matrix.md](references/content-matrix.md), [formatting-and-structure.md](references/formatting-and-structure.md), [cross-linking.md](references/cross-linking.md), [quality-review.md](references/quality-review.md)                                           |
| Migrate or reorganize existing documentation                     | [generate-from-scratch.md](references/generate-from-scratch.md) + [migrate-existing-docs.md](references/migrate-existing-docs.md) supplement | [diataxis-model.md](references/diataxis-model.md), [documentation-architecture.md](references/documentation-architecture.md), [scratch-workspace.md](references/scratch-workspace.md)                                                                                                                                       |
| Audit docs without restructuring them                            | [audit-documentation.md](references/audit-documentation.md)                                                                                  | [quality-review.md](references/quality-review.md), [verifying-technical-claims.md](references/verifying-technical-claims.md)                                                                                                                                                                                                |
| Write or refactor a single page                                  | [diataxis-model.md](references/diataxis-model.md)                                                                                            | [voice-and-style.md](references/voice-and-style.md), the dedicated `voice-<form>.md` guide, [formatting-and-structure.md](references/formatting-and-structure.md), the form guide, [cross-linking.md](references/cross-linking.md)                                                                                          |
| Define personas, topics, use cases, or persona gateways          | [personas-and-use-cases.md](references/personas-and-use-cases.md)                                                                            | [topic-inventory.md](references/topic-inventory.md), [content-matrix.md](references/content-matrix.md), [formatting-and-structure.md](references/formatting-and-structure.md), [templates.md](references/templates.md)                                                                                                      |
| Orchestrate a large or parallel job                              | [subagent-playbook.md](references/subagent-playbook.md)                                                                                      | [scratch-workspace.md](references/scratch-workspace.md)                                                                                                                                                                                                                                                                     |
| Review completed docs before handoff                             | [quality-review.md](references/quality-review.md)                                                                                            | [verifying-technical-claims.md](references/verifying-technical-claims.md), form guides                                                                                                                                                                                                                                      |
| Add diagrams, custom SVGs, screenshots, or screenshot requests   | [visuals-and-diagrams.md](references/visuals-and-diagrams.md)                                                                                | [templates.md](references/templates.md), [quality-review.md](references/quality-review.md)                                                                                                                                                                                                                                  |
| Set up an Astro Starlight site or launch a local preview         | [starlight-and-preview.md](references/starlight-and-preview.md)                                                                              | [scripts/preview_docs.py](scripts/preview_docs.py)                                                                                                                                                                                                                                                                          |
| Not sure which path applies                                      | [router.md](references/router.md)                                                                                                            | Follow its questions and branch points                                                                                                                                                                                                                                                                                      |

Always load the relevant form guide, the dedicated form voice guide ([voice-tutorial.md](references/voice-tutorial.md), [voice-how-to.md](references/voice-how-to.md), [voice-reference.md](references/voice-reference.md), [voice-explanation.md](references/voice-explanation.md), or [voice-gateway.md](references/voice-gateway.md)), [voice-and-style.md](references/voice-and-style.md), [formatting-and-structure.md](references/formatting-and-structure.md), and [templates.md](references/templates.md) before editing a page.

## Core model

| Form            | Serves                  | Answers                         | Default voice                        | Page job                                                             |
| --------------- | ----------------------- | ------------------------------- | ------------------------------------ | -------------------------------------------------------------------- |
| Tutorial        | Development of skill    | "Can you teach me to…?"         | "We…" plus concrete imperative steps | Provide a reliable learning experience                               |
| How-to guide    | Application of skill    | "How do I…?"                    | Direct imperative, task-focused      | Help a competent user achieve a real goal                            |
| Reference       | Information             | "What is…?"                     | Neutral, declarative, austere        | Describe the machinery and its behavior accurately                   |
| Explanation     | Understanding           | "Why…?" / "Tell me about…"      | Discursive, contextual, reflective   | Build a mental model and explain tradeoffs                           |
| Persona gateway | Wayfinding across forms | "Where do I start for my role?" | Outcome-oriented, audience-aware     | Group the persona's pages under Learn, Do, Reference, and Understand |

**Compass test:** Ask whether the content directs action or describes what is; then whether it serves skill development or application of skill. Resolve mixed pages by extracting each need into its proper form.

**Topics and content matrix:** Build a topic inventory from planning docs, OpenSpec, code/tests, tickets, and existing docs, then map each persona × topic/use case against the four forms. **For every substantive topic, plan all four forms by default**—Learn, Do, Reference, and Understand are different framings, not redundant copies. Record `needed`, `planned`, `drafted`, `exists`, `needs-update`, `not-needed`, or `not-applicable`; use `not-needed` only with a real reason, never because another form covers the facts. Every major topic needs an Understand page. See [topic-inventory.md](references/topic-inventory.md).

**Default greenfield structure and framework:** use **Astro Starlight** for a new docs site unless the user or environment requires another framework. In Starlight, `<docs-root>` is `src/content/docs/`, so the persona sub-sites live under `src/content/docs/<persona-slug>/`. Each persona is a self-contained sub-site with an `index.md` gateway and form directories inside:

```text
docs/
  index.md                    # documentation home: directory of persona sub-sites
  deployer/                   # persona sub-site
    index.md                  # persona gateway and sub-site home
    tutorials/
    how-to/
    reference/
    explanation/
  application-developer/
    index.md
    tutorials/
    how-to/
    reference/
    explanation/
```

Create a form directory only when it contains a real page. If a page serves several personas, keep one canonical copy in the owning persona's sub-site and link it from the other gateways; create a persona-specific page only when examples, permissions, or prerequisites genuinely differ.

## Writing for human readers

This skill is written for agents. Its reference prose is **not** a writing style to copy into product documentation.

- **Be concise and pointed.** Keep most paragraphs to 1–3 sentences, one idea per paragraph, and bullets short. Cut restatements, warm-up paragraphs, and repeated summaries.
- **Match formatting to the information.** Tables for toolchains, options, limits, and comparisons; steps for procedures; diagrams for flows, relationships, state, and boundaries; callouts for warnings; fenced code for examples. Do not write everything as prose or as giant bullets.
- **Rich means structured, not long.** A substantive explanation should combine short prose with diagrams, tables, comparisons, examples, or callouts where they fit. A wall of text is not depth.
- **Give each form its own job and voice.** The same topic can appear in Learn, Do, Reference, and Understand; that cross-form duplication is expected and should be linked, not merged or deleted. Never mark a form unnecessary just because another form mentions the same facts. Each form has a dedicated `voice-<form>.md` reference; use separate writer subagents for different forms so the voices do not flatten into one generic style.
- **Gateways orient; they do not dump.** Open each persona gateway with a high-level system overview from that persona's perspective and link its Understand pages. Low-level toolchain, config, and constraint details belong in Reference or Understand, not in gateway bullets.
- **The docs home is product-first.** A visitor from a shared link may know nothing about the product. Before role cards, explain in plain user-facing terms what the product is, who it is for, and what people do with it; add a compact core-ideas table and a simple flow diagram where it helps. Each role header/card title links to that persona's overview gateway. No role-only directory, tech-stack intro, or marketing copy. See [formatting-and-structure.md](references/formatting-and-structure.md).
- **Link named technologies externally.** When docs name a language, framework, library, database, platform, protocol, standard, API, or external service, link it to official docs/specs/repo on first useful mention or in a toolchain/reference table or External references section. External linking is expected coverage, not optional polish; verify URLs. See [cross-linking.md](references/cross-linking.md).
- **Use richer layouts when the framework supports them.** Tables, diagrams, cards, callouts, and tabs are encouraged; prefer native Starlight/Markdown features over hand-rolled HTML. See [formatting-and-structure.md](references/formatting-and-structure.md).

## Cross-linking

Cross-linking is a required part of the architecture, not cleanup. Readers arrive from search, a persona gateway, or a sibling page; every page must connect them to the next useful need. Plan and review links as deliberately as pages.

- **Link each persona sub-site end to end.** The gateway (`<docs-root>/<persona-slug>/index.md`) links every page serving that persona. Every content page links back to its own gateway (`../index.md`) and to secondary persona gateways it serves (`../../<other-persona>/index.md`).
- **Frame every gateway by need, not by a use-case table.** Use `Learn` (tutorials), `Do` (how-to guides), `Reference` (reference pages), and `Understand` (explanation) as the gateway's main sections. List the pages serving the persona in each section with short, outcome-oriented link text or a one-line description. Omit sections with no real pages instead of showing empty headings or placeholder links. Use cases remain internal planning tools in the content matrix; they do not need to appear as a published table.
- **Connect adjacent forms and prerequisites.** Link the same use case or topic across forms: tutorial ↔ how-to/explanation, how-to ↔ reference/explanation, reference ↔ how-to/explanation, explanation ↔ tutorial/how-to/reference. Every content page ends with a compact footer (or the project's equivalent):
  - **Who this is for:** required; links to its persona gateway(s).
  - **Prerequisites:** required when the page assumes setup, access, a version, or prior learning.
  - **Related:** grouped links with `Learn`, `Do`, `Reference`, and `Understand` where the target exists.
- **Link across personas without duplicating content.** A shared page lives in one owning sub-site. Other persona gateways link across (`../<other-persona>/index.md` or `../../<other-persona>/...` from a page). Only clone a page when the persona genuinely needs different examples, access, or sequence.
- **Link externally with purpose.** Cite authoritative specifications, upstream docs, standards, advisories, or source repos where they add authority or depth. Verify URLs, prefer stable/versioned pages, and keep essential instructions local.
- **Plan and audit links.** Record links in `07-link-plan.md`; check internal links, anchors, gateway coverage, orphans, external URLs, and reciprocal links during review. If a page points to another as a next step, the target should link back through its gateway or Related block when appropriate.
- **Generated-reference exception.** If generated leaf pages cannot render footer links, do not hand-edit generated output. Link every generated page from a hand-written reference hub or gateway, record the exception in `06-decisions.md` and `07-link-plan.md`, and prefer adding a generator template hook.

See [cross-linking.md](references/cross-linking.md) for the link graph, examples, and audit checklist.

## Visuals and screenshots

Use visuals deliberately to make structure, flow, state, and UI paths easier to understand. Text remains the source of truth; visuals support it.

- **Choose the simplest durable medium.** Use Mermaid for maintainable diagrams that should live as text in reviews and git (flows, sequences, states, relationships). Use a custom SVG when layout, precision, or branding needs exceed Mermaid; keep its source and verify accessibility. Use a screenshot only when the reader needs the real UI's layout or state, not as decoration.
- **Make every visual accessible and verified.** Use a natural caption and alt text or a semantic/nearby-prose accessible description—never a visible "Text equivalent" label or compliance tag. Give visuals accurate labels and verify diagrams against OpenSpec and the underlying code/tests; verify screenshots against the current UI. Never invent a diagram that contradicts the product or use a fake screenshot as if it were real.
- **Use the diagram usefulness test in both directions.** Add a diagram when relationships, state, boundaries, sequence, or ownership are genuinely clearer visually than as steps/prose. Do not omit a valuable diagram, and do not add one that merely repeats adjacent steps, a table, or decoration. Review both missing and redundant diagrams.
- **Design custom SVGs for light and dark themes.** Dark mode is an accessibility requirement. Use a transparent background where it makes sense, or a background panel where the drawing needs one; if one SVG cannot hold contrast in both themes, ship light and dark variants selected by the site theme. Verify contrast and legibility in both modes.
- **Plan screenshots through a request list.** When UI documentation needs screenshots, create or update `findings/screenshot-requests.md` in the run workspace with exact screen, role, data, viewport/theme, redactions, target filename, and priority for the developer.
- **Handle missing screenshots honestly.** Until a requested screenshot is provided, use either a commented request at the intended location or a clearly labeled, genuinely useful temporary diagram/wireframe/placeholder. Never publish an image that could be mistaken for a real screenshot. Replace temporary visuals when the real capture arrives.

See [visuals-and-diagrams.md](references/visuals-and-diagrams.md) for medium selection, Mermaid/SVG/screenshot standards, and the request-list template.

## Operating rules

- Start with personas, topics, and use cases—not page titles. Explicitly consider developers/integrators, deployers/operators, maintainers/contributors, admins/security/compliance, and front-end end users. Mark non-applicable categories with a reason.
- Express use cases as outcomes, not feature names. Topics are the conceptual units; mine planning, OpenSpec, wireframes, tickets, and existing docs for them, not just the code surface.
- Default to all four forms for every substantive topic; write a real Understand page for every major topic/subsystem/boundary/tradeoff. Missing forms need a recorded reason, not a minimal-coverage shortcut.
- Give every content page exactly **one primary form**. When a page mixes forms, split it and cross-link the pieces. Do not solve mixed content by deleting useful coverage from another form.
- Match the form's voice and structure. A tutorial does not lecture, a how-to does not teach, reference does not instruct, and explanation does not become a procedure dump or spec dump. Load the dedicated form voice guide and keep form voices distinct.
- Format for scanning: tables for sets of facts, diagrams for relationships/flow/state, steps for procedures, callouts for warnings, code blocks for examples, short paragraphs everywhere. Avoid mega-bullets and walls of prose. See [formatting-and-structure.md](references/formatting-and-structure.md).
- Give persona gateways a high-level `Overview` of the system from that persona's perspective; keep low-level facts in Reference/Understand pages. Do not publish authoring metadata or evidence status in user-facing docs.
- Make each persona a sub-site at `<docs-root>/<persona-slug>/`; its `index.md` is the gateway. Create form directories only when needed; never create empty directories.
- Verify commands, APIs, UI labels, defaults, constraints, and external sources against OpenSpec and the underlying code/tests, plus current authoritative docs. Never invent behavior or URLs.
- Preserve existing content, URLs, and history. Ask before deleting content, breaking URLs, or making other destructive changes. An explicit current-turn user request counts as approval; record it in `00-brief.md` or `06-decisions.md`, still preserve unique content, and check for a less destructive alternative first. Use `git mv` for tracked moves.
- Do not commit or push without explicit approval. Staging needed for review or caused by `git mv` is allowed; never stage scratch files.
- Work incrementally. A complete, useful slice beats a half-finished rewrite. Diátaxis is a guide for ongoing improvement, not a one-shot scaffold.
- Make visuals part of authoring, not garnish: include a diagram when it genuinely clarifies non-obvious flow, state, boundaries, sequence, or relationships; skip it when steps/table/prose already make the relationship clear. Missing useful diagrams and redundant diagrams are both review findings. Use diagrams or custom SVGs, screenshots only where the real UI matters, and an explicit screenshot request list for images the developer must supply.
- Prefer Astro Starlight for greenfield docs sites; adapt to an existing project's framework. When previewing locally, use `scripts/preview_docs.py` and let it pick a free port—never hardcode a port. Report the URL, PID, and stop command, and stop only tracked PIDs.
- Resolve the scratch root first: use the temporary directory specified by the harness or project instructions; if none is specified, use `./tmp`. Never assume `./tmp` when a harness provides a temp directory. The run workspace is `<scratch-root>/diataxis/<run-id>/`.
- Treat the run workspace as scratch only: never link to it from docs, never publish it, never commit it.
- Use subagents for parallel discovery, modeling, drafting, and review. **Route all actual prose to `opencode-go/glm-5.3-flash` subagents:** any new or rewritten user-facing documentation prose—pages, sections, gateway/docs-home copy, summaries, narrative/captions—goes to a `general` subagent on `opencode-go/glm-5.3-flash`. Keep research, source verification, code/tests, structural analysis, and review on the session model (default `deepseek-v4.1-flash` unless the user set another). The parent owns final integration and verification but delegates substantive prose drafting/rewrites to a GLM-5.3-Flash subagent.

## Standard workflow

[generate-from-scratch.md](references/generate-from-scratch.md) is the **single base playbook** for both generation and migration. Migration (and major restructuring) is that same 10-phase workflow with the existing documentation tree as an additional source. Load [migrate-existing-docs.md](references/migrate-existing-docs.md) as a supplement—not a second workflow—for baseline inventory, content-atom classification, the migration map, content-preservation checks, and URL/redirect differences. Those additions map onto the base phases; do not duplicate or fork the base instructions.

1. **Frame the task.** Determine the path (generate, update, migrate, audit, single page), docs root, docs framework, build/link checks, and project conventions. Resolve the scratch root, create the run workspace for multi-page work, and write `00-brief.md`.
2. **Discover.** Inventory existing docs and inspect **planning docs** (architecture, concepts, frontend designs, wireframes, walkthroughs, research notes, roadmaps), OpenSpec specs/change proposals/designs, the underlying code/tests, product surfaces (UI, CLI, API, config, deployment, roles), and **both open and closed tickets** in the inferred tracker (commonly GitHub Issues via `gh`). Planning docs are first-class sources for concepts and explanation topics. Reconcile planned vs shipped vs retired behavior. Enumerate named external technologies, frameworks, standards, protocols, and services from dependencies/config/code/planning; verify official docs/spec URLs for the external-link map. Identify visual and screenshot needs. Write files in the run workspace.
3. **Model users and topics.** Identify front-end and system-level personas and their use cases. Build a **topic inventory** of every major subsystem, domain, boundary, workflow, state machine, design decision, and tradeoff from all sources; for each substantive topic list Learn, Do, Reference, and Understand candidates. Every major topic gets an Understand page. Record it in `04-use-cases.md` (or `findings/topics.md`).
4. **Map content.** Classify existing content with the compass, build the topic/use-case matrix, choose the persona sub-site structure, and create the link plan (`07-link-plan.md`). For migration, add the source-to-target migration map before moving anything. Default to all four forms per substantive topic; mark `not-needed` only with a reason that is not "another form covers it."
5. **Author or migrate in waves.** Start with one vertical slice covering one priority **topic across all four forms**, validating structure, voice, formatting, and richness. Then fan out by topic/persona/form. Write drafts to the run workspace and let the parent promote them. Subagents never edit final docs. Author useful diagrams/tables inside pages and create `findings/screenshot-requests.md` for UI captures.
6. **Cross-link.** Complete a dedicated linking pass before review: update persona gateway Learn/Do/Reference/Understand sections, page footers, prerequisites, same-topic cross-form links, cross-persona links, navigation, and external references against `07-link-plan.md`.
7. **Review independently.** Check topic/understanding coverage, form purity, voice, technical accuracy, persona coverage, **formatting richness and concision** (tables/diagrams/callouts where they fit, no mega-bullets or walls of text, no gateway fact dumps), **external link coverage for named technologies/standards**, cross-links, visuals, metadata, and accessibility. Use reviewers who did not author the pages. Fix and re-review until gates pass.
8. **Integrate and verify.** Update navigation and redirects, run the docs build, link checks, lint, and relevant tests, verify the cross-link and visuals audits, and confirm screenshot-request statuses are accurate. For a local preview, run `scripts/preview_docs.py` on the docs project and report its URL, PID, and stop command. Confirm no scratch paths or placeholders leaked into docs.
9. **Report.** Summarize pages created/moved/updated, topics/personas/use cases covered, explanation count and coverage gaps, formatting/visual richness, cross-link coverage, outstanding screenshot requests, verification performed, unresolved assumptions, and approvals still needed.

## Subagent orchestration

Load [selecting-models](../selecting-models/SKILL.md) for model routing. **All actual prose subagents run on `opencode-go/glm-5.3-flash`:** form writers (tutorial, how-to, reference, explanation), the persona-gateway/docs-home writer, and any prose rewrite/editor subagent. Research, planning, discovery, external-link research, technical verification, formatting/link/persona review, and visual/accessibility review run on the session model (default `deepseek-v4.1-flash` unless the user explicitly set another). Do not run every subagent on one model; do not let DeepSeek wrap up final prose. If a review or integration step requires substantive prose changes, delegate them to a GLM-5.3-Flash subagent. Keep concurrency at two in flight ideally and four as the hard ceiling.

Use subagents when the task spans more than one form or roughly six or more pages, and for every migration or audit. For a single-page edit, use one reviewer if useful; do not manufacture a swarm. Do not fan out authoring until the persona/use-case map and, for migrations, the migration map are accepted. Parent acceptance recorded in `06-decisions.md` is sufficient for evidence-backed maps; explicit user confirmation is required for assumed personas, destructive actions, and URL breaks.

| Wave          | Subagent work                                                                                                                                                                                                  | Writes to                                                                          |
| ------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------- |
| Discovery     | Codebase/OpenSpec explorer, **planning/concept explorer**, existing-docs inventory/audit, external-source researcher                                                                                           | `findings/`                                                                        |
| Modeling      | Separate front-end and system-level persona mappers; **topic/understanding mapper**; information architect                                                                                                     | `findings/`                                                                        |
| Authoring     | Form-specialized prose writers on `glm-5.3-flash`—separate subagents per form, each loading its `voice-<form>.md`; persona-gateway/docs-home writer on `glm-5.3-flash`; visual/diagram author on session model | `drafts/<form>/`; `drafts/personas/<persona-slug>/index.md`; diagram source/drafts |
| Cross-linking | Parent applies `07-link-plan.md`; optional link auditor checks gateways, footers, and cross-persona links                                                                                                      | `07-link-plan.md` (parent), `reviews/link-audit.md` (subagent)                     |
| Review        | Form/compass reviewer, voice editor, **formatting/richness editor**, technical verifier, link/persona-coverage auditor, visual/accessibility reviewer                                                          | `reviews/`                                                                         |

Cross-linking is a parent-owned gate between Authoring and Review. A subagent may audit drafts for missing links and write `reviews/link-audit.md`, but the parent applies final link changes and updates `07-link-plan.md`. The parent also owns `findings/screenshot-requests.md` and verifies visuals before review.

Rules for handoffs:

- The parent owns the numbered scratch files and all final documentation. Subagents write only assigned `findings/`, `drafts/`, and `reviews/` files; they never edit final docs.
- Prose subagents (`glm-5.3-flash`) draft or rewrite from verified source material and must preserve facts, links, code, commands, and constraints. Research/analysis subagents (session model) produce evidence, outlines, and verification; they do not compose final prose.
- Use `general` for any subagent that must write a file, review, or audit. `explore` is read-only and cannot write findings files; if using it, have it return findings in its final message for the parent to record.
- Give every subagent the absolute run workspace path, exact inputs to read, relevant reference files to load, absolute output path, ownership boundaries, acceptance criteria, and required return format.
- Require each subagent to return a compact summary: files written, key findings, confidence/assumptions, blockers, and open questions. Do not rely on the final message for details that belong in a file.
- Never assign two subagents to edit the same file. Do not delegate tightly dependent sequential decisions.
- Load [subagent-playbook.md](references/subagent-playbook.md) for prompts, retries, and the full wave model.

## Scratch workspace

Resolve `<scratch-root>` before creating files: use the temp/scratch directory specified by the harness or project instructions; if none is specified, use `./tmp`. Record both `<scratch-root>` and the absolute run workspace path in `00-brief.md`, and pass the absolute path to every subagent.

Create `<scratch-root>/diataxis/<run-id>/` for any task that touches more than one page, more than one form, personas, migration, or audit. Use a run ID such as `20261228-1530-deploy-docs`. For a substantive single-page edit, use at minimum `00-brief.md` and `08-review.md`; a typo fix does not need a workspace.

```text
<scratch-root>/diataxis/<run-id>/
  00-brief.md          scope, mode, docs root, scratch root, constraints, approvals
  01-inventory.md      docs/URL inventory and current-form guesses
  02-code-signals.md   OpenSpec, code, UI/CLI/API/config/deploy signals, roles
  03-personas.md       personas, evidence, status, prioritization
  04-use-cases.md      topic inventory + persona outcomes, mapped to forms
  05-content-matrix.md persona × topic/use case × form plan and gaps
  06-decisions.md      accepted decisions, rationale, open questions
  07-link-plan.md      planned persona/adjacent-form/external/cross-persona links
  08-review.md         review findings and resolutions
  09-report.md         final handoff report
  findings/            subagent research, migration map, screenshot requests, audit reports
  drafts/<form>/       page drafts awaiting parent promotion
  drafts/personas/<persona-slug>/index.md  persona gateway drafts
  reviews/             independent review reports
```

The parent writes numbered files after each phase and merges subagent output. Subagents read these files instead of relying on conversation memory. If the scratch root is inside the repository, check that it is git-ignored; ask the user to ignore it or approve a local `.git/info/exclude` entry, do not edit shared ignore files unilaterally, and verify with `git check-ignore` before handoff. If the harness supplies a temp directory outside the repository, record that no repo ignore is needed. Leave the workspace in place for the user to inspect unless they ask for cleanup. For multi-root repositories, see [router.md](references/router.md) Path 11.

## Done means

- [ ] Every front-end and system-level persona category was considered; applicable personas have sub-sites, gateways, and use cases; non-applicable categories are marked with reasons.
- [ ] The topic inventory covers planning, OpenSpec, code/tests, tickets, and existing docs; every substantive topic has all four forms planned and a real Understand page (or an explicit written reason otherwise).
- [ ] High-priority topic/use-case rows are mapped in the content matrix; gaps are explicit and justified. Explanations are not a token handful.
- [ ] Every content page has one primary form and follows that form's dedicated voice guide and structure; multi-form work used separate writers so the voices remain distinct.
- [ ] All new or rewritten user-facing prose was produced or edited by `glm-5.3-flash` subagents; research, source verification, code/tests, structural analysis, and review remained on the session model (DeepSeek V4.1 Flash unless the user set another). Any prose change needed after review was delegated to the prose model, not written on DeepSeek.
- [ ] Pages are formatted richly where the material calls for it: tables for sets of facts, diagrams for flows/relationships/state, callouts for warnings, code blocks for examples, short paragraphs, no mega-bullets or prose walls.
- [ ] Persona gateways provide a high-level `Overview` of the system from that persona's perspective and link Understand pages; no low-level gateway fact dumps or authoring metadata/evidence status are published.
- [ ] The docs home explains what the product is in plain user-facing terms, orients core concepts (and a simple flow diagram where useful), then routes by role/need; no role-only directory, tech-stack intro, or marketing copy.
- [ ] Each persona gateway links all relevant pages; pages link back; adjacent forms, prerequisites, same-topic cross-form links, and cross-persona links are connected; no orphan pages or broken links remain.
- [ ] Named technologies, frameworks, standards, protocols, libraries, platforms, and external services are linked to verified official docs/specs/repos—inline, in toolchain/reference tables, or in a short External references section. Missing external links for named stack elements are fixed or explicitly justified.
- [ ] A dedicated cross-linking pass was completed before review and verified after integration.
- [ ] Visuals are useful, not redundant, and not missing where a diagram would materially help; they have natural captions, accessible descriptions (prose or semantic markup), accurate labels, and a verified source. No visible "Text equivalent" labels or fake screenshots are published.
- [ ] `findings/screenshot-requests.md` lists every missing or stale UI screenshot with exact instructions, target path, and status; temporary visuals are clearly labeled and ready to replace.
- [ ] Technical claims, commands, API details, UI labels, diagrams, and external links were verified from OpenSpec, code/tests, or current authoritative docs; human prose is concise, pointed, and free of copied skill-instruction density.
- [ ] Existing URLs are preserved or redirected; no deletion, URL break, or other destructive change happened without approval.
- [ ] The project's docs build/lint/link checks pass, or unavailable checks are reported with the plain-Markdown fallback.
- [ ] Scratch files are not linked, published, or staged; the final report lists what changed and what remains uncertain.
- [ ] If a preview was launched, its URL, PID, and stop command were reported; no server was killed by port or left unmentioned.

## References

- [router.md](references/router.md) — pick-your-own-adventure decision map through all workflows and edge cases.
- [diataxis-model.md](references/diataxis-model.md) — the four forms, compass, map, mixed-page triage, and edge artifacts.
- [topic-inventory.md](references/topic-inventory.md) — deriving topics from planning/OpenSpec/tickets and ensuring rich Understand coverage.
- [personas-and-use-cases.md](references/personas-and-use-cases.md) — persona discovery, mandatory coverage, use cases, and persona gateways.
- [documentation-architecture.md](references/documentation-architecture.md) — persona sub-sites, navigation, naming, URLs, metadata, and scaling.
- [content-matrix.md](references/content-matrix.md) — persona × topic/use case × form planning, statuses, and gap analysis.
- [voice-and-style.md](references/voice-and-style.md) — cross-form voice matrix, universal style rules, concision, and persona calibration.
- [voice-tutorial.md](references/voice-tutorial.md) — dedicated language profile for tutorials.
- [voice-how-to.md](references/voice-how-to.md) — dedicated language profile for how-to guides.
- [voice-reference.md](references/voice-reference.md) — dedicated language profile for reference pages.
- [voice-explanation.md](references/voice-explanation.md) — dedicated language profile for explanations, including concision and reference-boundary rules.
- [voice-gateway.md](references/voice-gateway.md) — dedicated language profile for persona gateways and the docs-home portal.
- [formatting-and-structure.md](references/formatting-and-structure.md) — format chooser, rich page composition, tables/diagrams/callouts, gateway overviews, and concision rules.
- [tutorials.md](references/tutorials.md) — writing learning-oriented tutorials.
- [how-to-guides.md](references/how-to-guides.md) — writing goal-oriented how-to guides.
- [reference.md](references/reference.md) — writing information-oriented technical reference.
- [explanation.md](references/explanation.md) — writing understanding-oriented explanation.
- [cross-linking.md](references/cross-linking.md) — link graph, Related blocks, persona links, external references, and audits.
- [visuals-and-diagrams.md](references/visuals-and-diagrams.md) — Mermaid, custom SVG, screenshots, request lists, and temporary visuals.
- [starlight-and-preview.md](references/starlight-and-preview.md) — Astro Starlight setup/conventions and repeatable local preview.
- [scripts/preview_docs.py](scripts/preview_docs.py) — framework-detecting local preview launcher with free-port selection and tracked-PID stop.
- [scratch-workspace.md](references/scratch-workspace.md) — exact run workspace files, ownership, cadence, and lifecycle.
- [subagent-playbook.md](references/subagent-playbook.md) — roles, waves, prompt contracts, sample prompts, and integration rules.
- [generate-from-scratch.md](references/generate-from-scratch.md) — the base 10-phase documentation playbook for generation and migration.
- [update-existing-docs.md](references/update-existing-docs.md) — impact analysis and update playbook for existing docs.
- [migrate-existing-docs.md](references/migrate-existing-docs.md) — supplement to the base playbook for existing docs as source, replacement, migration map, and URL preservation.
- [audit-documentation.md](references/audit-documentation.md) — read-only audit rubric, severity, findings, and report.
- [quality-review.md](references/quality-review.md) — independent review gates, checklists, and acceptance criteria.
- [templates.md](references/templates.md) — copyable templates for scratch files, pages, gateways, links, and reports.
- [worked-example.md](references/worked-example.md) — a small end-to-end example of the personas, matrix, voices, and links.
- [verifying-technical-claims.md](references/verifying-technical-claims.md) — source precedence, command/API verification, and external-link checks.
