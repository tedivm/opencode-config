# Documentation Router: Pick Your Own Adventure

## Contents

- How to use this router
- Path 1: Create a documentation set from scratch
- Path 2: A blank project with no code yet
- Path 3: Document a new feature in existing docs
- Path 4: Update docs after a behavior, API, UI, or config change
- Path 5: Migrate or reorganize legacy docs
- Path 6: Audit without editing
- Path 7: Write or refactor one page
- Path 8: Build or refresh personas and use cases
- Path 9: Add or repair cross-links
- Path 10: Review and hand off
- Path 11: Huge repository or multi-product docs
- Path 12: Small fixes, generated docs, and contradiction triage
- Path 13: Add diagrams, SVGs, screenshots, or screenshot requests
- Path 14: Launch or preview the docs site
- Stop conditions and escape hatches

## How to use this router

Start with the situation that matches yours. Each path names the references to load and gives branch points for common variations. Take the branch that fits; jump to another path when a condition changes. Load only the references you need, but always load the form guide before writing a form.

Shared defaults:

- **Scratch workspace:** resolve `<scratch-root>` first—use the temp/scratch directory specified by the harness or project instructions; if none is specified, use `./tmp`. The run workspace is `<scratch-root>/diataxis/<run-id>/`. Never assume `./tmp` when a harness provides a temp directory. See [scratch-workspace.md](scratch-workspace.md).
- **Subagents:** strongly use them for discovery, modeling, drafting, and independent review. Route **all actual prose** (form writers, gateway/docs-home copy, prose edits) to `general` subagents on `opencode-go/glm-5.3-flash`; keep research, source verification, code/tests, structural analysis, and review on the session model (`deepseek-v4.1-flash` unless the user set another). See [subagent-playbook.md](subagent-playbook.md) and [selecting-models](../../selecting-models/SKILL.md).
- **Persona sub-sites:** `<docs-root>/<persona-slug>/index.md` (gateway/home) plus `tutorials/`, `how-to/`, `reference/`, and `explanation/` inside that persona's directory. The docs home `<docs-root>/index.md` routes to the sub-sites.
- **Preferred greenfield framework:** Astro Starlight (docs root `src/content/docs/`). See [starlight-and-preview.md](starlight-and-preview.md).
- **Docs home:** product-first portal at `<docs-root>/index.md`: hero/tagline describes the product; a plain-language "What is `<product>`?" section, compact core-ideas table, and simple flow diagram where useful come before role cards and need orientation; each role header/card title links to that persona's overview gateway. Never a role-only directory or tech-stack/marketing page.
- **Persona gateways:** one per persona at `<docs-root>/<persona-slug>/index.md`, opening with a high-level `Overview` from the persona's perspective, then framing that persona's pages under Learn / Do / Reference / Understand (no use-case table, no low-level fact dump, no evidence/status metadata). Shared pages live in one owning sub-site and are linked from other gateways.
- **Topics and coverage:** build a topic inventory from planning docs, OpenSpec, code/tests, tickets, and existing docs. Default to all four forms for every substantive topic; every major topic needs an Understand page. See [topic-inventory.md](topic-inventory.md).
- **Primary sources:** planning docs/wireframes, OpenSpec specs/change proposals, and the underlying code and tests; reconcile planned vs shipped vs retired behavior.
- **One primary form per content page.**
- **Page authoring prerequisites:** before editing any page, load its form guide, the dedicated `voice-<form>.md` (or [voice-gateway.md](voice-gateway.md) for gateways/docs home), [voice-and-style.md](voice-and-style.md), [formatting-and-structure.md](formatting-and-structure.md), [templates.md](templates.md), [cross-linking.md](cross-linking.md), and [visuals-and-diagrams.md](visuals-and-diagrams.md) when visuals are involved. Use separate writer subagents per form.
- **Formatting:** match format to content—tables for parallel facts, diagrams for flow/state/relationships, callouts for warnings, code for examples—and keep human prose concise. Do not copy the skill's agent-facing density into docs.
- **Cross-linking:** a required, parent-owned pass before review. See [cross-linking.md](cross-linking.md).
- **External links:** named technologies, frameworks, libraries, databases, platforms, protocols, standards, APIs, and external services must link to verified official docs/specs/repos—inline, in a Docs-column table, or an External references section. Build `findings/external-links.md` during discovery and track coverage in `07-link-plan.md`. See [cross-linking.md](cross-linking.md).
- **Visuals:** use Mermaid/SVG where they clarify structure, flow, state, or relationships—most substantive explanations and complex how-tos should have useful structured/visual elements; use screenshots only for real UI needs, tracked in `findings/screenshot-requests.md`. See [visuals-and-diagrams.md](visuals-and-diagrams.md).

## Path 1: Create a documentation set from scratch

1. Load [generate-from-scratch.md](generate-from-scratch.md), [documentation-architecture.md](documentation-architecture.md), [personas-and-use-cases.md](personas-and-use-cases.md), and [topic-inventory.md](topic-inventory.md).
2. Frame the project, docs root, framework, commands, resolved scratch root, and constraints in `00-brief.md`.
3. Fan out discovery: **planning docs** (architecture, concepts, frontend designs, wireframes, walkthroughs, research notes, roadmaps), OpenSpec specs/change proposals/designs, code/tests and surfaces, docs inventory (if any), the project's ticket tracker—review both open and closed tickets, inferring the tracker from the repo (commonly GitHub Issues via `gh`)—and an **external-link map** of named technologies/standards to official docs/specs (`findings/external-links.md`) in parallel.
4. Identify front-end and system-level personas, build the **topic inventory**, then write use cases and the content matrix. Default to all four forms per substantive topic; every major topic needs an Understand page. Add external `external` rows for named technologies/standards to the link plan.
5. Choose one primary persona and its top topic as a **vertical slice across all four forms**: draft Learn, Do, Reference, and Understand pages in that persona's sub-site (`docs/<persona>/...`), its `index.md` gateway (with a high-level Overview), cross-links, and navigation.
6. Validate the slice, formatting richness, and build/link checks before fanning out the remaining pages by topic, persona, or form. Complete a dedicated cross-linking pass before review.
7. Run independent review (including topic/understanding coverage and formatting/richness), integrate, verify, and write `09-report.md` with form counts and remaining gaps.

**Branch:** If the docs will live in an existing repository, inspect its nav and framework first; adapt the target tree instead of forcing the greenfield layout.
**Branch:** If the project has an existing `README.md` only, treat it as a gateway/overview first. See Path 12.
**Branch:** If there is no code and no product yet, go to Path 2.

## Path 2: A blank project with no code yet

1. Load [generate-from-scratch.md](generate-from-scratch.md), [personas-and-use-cases.md](personas-and-use-cases.md), [topic-inventory.md](topic-inventory.md), [formatting-and-structure.md](formatting-and-structure.md), and [documentation-architecture.md](documentation-architecture.md).
2. Interview the user or read the project plan/OpenSpec drafts for intended users, system-level operators, deployment model, first workflows, and conceptual topics. Mine design/planning docs and wireframes for topics and explanations, not just features.
3. Produce personas, topic inventory, use cases, content matrix, and persona sub-site IA with **assumed** status recorded in the workspace, not published in gateways.
4. Ask the user whether to:
   - **A. Draft proposed pages now** — write clearly labeled drafts in scratch, covering all four forms per substantive topic where design sources support them. Only if the user approves publication, promote them with a prominent "Proposed — not yet implemented" notice and no invented specifics.
   - **B. Create the skeleton and personas only** — publish verified orientation and persona gateway homes with high-level Overviews; omit planned pages that do not exist. Keep assumed status in the workspace, not in published text.
   - **C. Wait for implementation** — keep the matrix, gateways, and plan as planning artifacts in scratch.
5. Do not invent commands, APIs, defaults, or behavior to fill pages. Record planned gaps in the matrix and decisions in `06-decisions.md`.

**Branch:** If a design or architecture doc exists, use it as a rich source for topics and explanation pages, but separate planned/future design from shipped behavior and verify any statement presented as current product behavior.

## Path 3: Document a new feature in existing docs

1. Load [update-existing-docs.md](update-existing-docs.md), [content-matrix.md](content-matrix.md), [cross-linking.md](cross-linking.md), and [quality-review.md](quality-review.md).
2. Read `01-inventory.md` and the existing persona/topic/use-case records; create a run workspace if none exists.
3. Inspect the feature in planning docs, the OpenSpec change/spec/design, and the underlying code, UI, CLI, API, and config; identify which personas, topics, external technologies/standards, and use cases it affects or adds. Reconcile spec intent with shipped behavior and add official docs links for any new named technology to `findings/external-links.md`.
4. Update the topic inventory and content matrix:
   - New topic or use case? Add it to the persona's sub-site and plan **all four forms by default**; mark a form `not-needed` only with a real reason. Every major topic gets an Understand page.
   - Existing topic extended? Update every affected form page and gateway, including shared cross-persona pages and same-topic cross-form links.
   - New persona? Create/validate the persona sub-site and gateway at `docs/<persona-slug>/index.md` before linking pages to it.
5. **Branch — new capability:** draft the forms the matrix needs—Learn, Do, Reference, and Understand unless a written reason says a form has no distinct job. Short pages in each form are preferable to skipping explanation.
6. **Branch — changed existing behavior:** use the impact map in `update-existing-docs.md`; check tutorials, how-tos, reference, explanation, examples, screenshots, and version notes.
7. **Branch — deprecation/removal:** update reference and migration/upgrade guidance; mark version scope; preserve old version docs if the project versions docs.
8. Link new pages from the correct gateways and adjacent forms; update navigation if needed.
9. Run technical verification and independent review; check build/links.

## Path 4: Update docs after a behavior, API, UI, or config change

1. Load [update-existing-docs.md](update-existing-docs.md), [content-matrix.md](content-matrix.md), [verifying-technical-claims.md](verifying-technical-claims.md), and [quality-review.md](quality-review.md).
2. State the change trigger (PR, OpenSpec change, issue, config diff, UI change, user report) in `00-brief.md`.
3. Search the content matrix, persona gateways, and docs for every page describing the old behavior. Use a subagent for a broad sweep if the change crosses features.
4. Classify each affected page by form. If new information does not fit the current form, split or create the correct form page inside the owning persona sub-site and link it; do not grow a mixed page.
5. Update code samples, commands, defaults, constraints, examples, screenshots, diagrams, and version notes. Verify against OpenSpec intent and the current code/tests or running product. For stale or missing UI screenshots, update `findings/screenshot-requests.md` and use a commented request or labeled temporary visual until provided per [visuals-and-diagrams.md](visuals-and-diagrams.md).
6. If paths/slugs move, preserve URLs with redirects or update all inbound links; ask before breaking URLs. On redirectless platforms, keep the URL and rewrite in place instead of moving; use a minimal link-only stub only with explicit approval.
7. Run a dedicated cross-link update (gateways, footers, prerequisites, cross-persona links, external refs) before review, then re-run the affected form review, link audit, and docs build.
8. Record whether the content matrix changed and whether a persona gateway needs updating.

**Branch:** If the change invalidates a tutorial's whole sequence, rewrite that tutorial end to end and test it; do not patch only one step and leave a broken learning path.
**Branch:** If the docs are generated from an API schema, regenerate the reference and update hand-written how-tos/explanations separately. See Path 12.

## Path 5: Migrate or reorganize legacy docs

Follow the 10 phases in [generate-from-scratch.md](generate-from-scratch.md); the existing docs tree is the extra source and [migrate-existing-docs.md](migrate-existing-docs.md) is its supplement, not a separate workflow.

1. Load [generate-from-scratch.md](generate-from-scratch.md), [migrate-existing-docs.md](migrate-existing-docs.md), [audit-documentation.md](audit-documentation.md), [diataxis-model.md](diataxis-model.md), and [documentation-architecture.md](documentation-architecture.md).
2. Baseline before editing: git status, docs build, link check, URL/nav inventory, analytics/issues if available, and backups/working branch.
3. Audit and classify content with the compass; record mixed pages and content worth preserving.
4. Establish or validate personas and a **topic inventory** from planning docs, OpenSpec, code/tickets, and legacy docs; legacy docs are the floor, not the ceiling for explanation coverage. Do not assume existing docs imply all real personas or topics.
5. Write the migration map at `findings/migration-map.md` and the decision log. Include operation, target persona sub-site/path, redirect, risk, and approval needs. Add missing Understand pages/topics as `create` operations where legacy docs under-select explanations.
6. **Branch — redirects supported:** plan one redirect per changed URL and verify after each wave.
   **Branch — redirects unsupported:** keep the existing URL and rewrite the page in place; do not physically move it. Only with explicit user approval may a retired URL become a minimal link-only stub with canonical metadata and noindex where supported. Never duplicate full content at two URLs.
   **Branch — docs are high-traffic or externally linked:** pilot the highest-risk pages first and verify inbound links/search results.
   **Branch — docs contain duplicated/conflicting pages:** choose a canonical page in the owning persona's sub-site, preserve unique facts, merge deliberately, redirect old URLs.
7. Migrate one pilot slice fully (persona sub-site gateway `docs/<persona>/index.md` + one topic across all four forms where source material supports them + cross-links + redirects). Validate formatting richness and explanation depth before fan-out; ask the user if scope is large.
8. Execute migration waves; after each, run build/link/redirect checks and update the migration map.
9. Do not delete legacy pages until replacements exist and approvals are recorded. Use `git mv` for tracked moves where possible.
10. Finish with a coverage comparison and migration report.

**Branch:** If a full migration is not justified, stop at Path 6 (audit) and do targeted updates; Diátaxis is a guide, not a mandate to rewrite everything.

## Path 6: Audit without editing

1. Load [audit-documentation.md](audit-documentation.md), [quality-review.md](quality-review.md), and [verifying-technical-claims.md](verifying-technical-claims.md).
2. Treat the task as read-only. Create the run workspace for inventory/findings.
3. Inventory docs and URLs, classify content with the compass, check build/links, inspect planning docs, OpenSpec specs/changes/designs, underlying code/tests, and product surfaces, review open and closed tickets in the inferred tracker, and test claims. Build a topic inventory and compare it against published explanations. Build an external-link map of named technologies/standards and compare it with pages that discuss them.
4. Evaluate persona/topic/understanding coverage, gateway and docs-home quality, formatting richness and concision, external link coverage for named technologies/standards, form purity, voice, cross-links, IA, accessibility, freshness, and safety.
5. Produce prioritized findings with evidence, severity, and recommended actions. Use `reviews/` and `08-review.md`.
6. Stop and present the audit plan. Only move into update or migrate when the user selects that path.

**Branch:** If the user asks "audit and fix," run the audit first, agree scope/priority, then switch to Path 4 or 5.

## Path 7: Write or refactor one page

1. Load [diataxis-model.md](diataxis-model.md) and ask the compass questions: directs action or describes what is; skill development or application of skill?
2. Choose the form and load its guide: [tutorials.md](tutorials.md), [how-to-guides.md](how-to-guides.md), [reference.md](reference.md), or [explanation.md](explanation.md). Check the topic inventory to see whether the topic needs sibling pages in the other forms.
3. Load [voice-and-style.md](voice-and-style.md), the dedicated `voice-<form>.md` for the page's form, [formatting-and-structure.md](formatting-and-structure.md), and [cross-linking.md](cross-linking.md). Link every named external technology, framework, standard, protocol, or service to verified official docs/specs/repo using the external-link map. Keep explanations conceptual (no reference creep/spec-like density) and visuals useful in both directions.
4. **Branch — page is mixed:** identify each distinct need, propose split targets, keep one form on the current page, and link the new pages. Do not rewrite into a single blended page or delete coverage from another form. If splitting creates additional pages or needs a missing persona sub-site/gateway, create the full run workspace and route through Path 8 and the relevant generation/update path.
   **Branch — existing page needs an update:** follow Path 4 and preserve unaffected content.
   **Branch — page is a persona gateway/sub-site home:** keep it wayfinding; open with a high-level `Overview` of the system from that persona's perspective; move teaching/procedure/low-level facts to form pages; link each topic across forms.
   **Branch — page is the docs home/portal:** make it product-first. Explain what the product is in plain user-facing terms, add a compact core-ideas table (and one simple flow diagram where useful), then role cards and need orientation. Do not leave a role-only directory, tech-stack intro, or marketing copy.
   **Branch — page is a README/landing page:** keep it as an orientation/navigation artifact; extract long-form content into form pages; do not force it to be a tutorial or explanation if its job is routing.
5. Gather verified facts/source notes on the session model (`deepseek-v4.1-flash` unless the user set another), then have a `general` subagent on `opencode-go/glm-5.3-flash` draft or rewrite the actual prose for the page in its owning persona sub-site (`docs/<persona-slug>/<form>/<slug>.md`) using the form template in [templates.md](templates.md). Do not write final prose on DeepSeek. Verify facts per [verifying-technical-claims.md](verifying-technical-claims.md).
6. Add Who this is for (`../index.md`, plus `../../<other-persona>/index.md` if shared), Prerequisites, and Related links; update the persona gateway's need section and the link plan.
7. Review against the page checklist in [quality-review.md](quality-review.md). A substantive single-page edit uses `00-brief.md` and `08-review.md`; a typo fix may skip the workspace.

## Path 8: Build or refresh personas and use cases

1. Load [personas-and-use-cases.md](personas-and-use-cases.md), [topic-inventory.md](topic-inventory.md), [content-matrix.md](content-matrix.md), [templates.md](templates.md), and [voice-gateway.md](voice-gateway.md) for gateways/docs home.
2. **Branch — greenfield:** derive candidates from the brief/design/planning sources and ask the user; mark `assumed` in workspace records, not published docs.
   **Branch — existing code:** launch separate front-end and system-level persona mappers and a planning/concept explorer; inspect planning docs, OpenSpec specs/change proposals/designs, the underlying code/tests, open and closed tickets in the inferred tracker (commonly GitHub Issues via `gh`), and user or support evidence.
   **Branch — `./planning/personas/` exists:** read those docs as internal research; do not duplicate or contradict them. Summarize the docs-facing parts in gateways and flag drift between planned personas and shipped behavior.
3. Cover front-end end users AND system-level users (developers, deployers, operators, maintainers, admins/security/compliance, automation consumers). Mark categories not applicable with reasons.
4. Build the topic inventory from planning, OpenSpec, code/tests, tickets, and existing docs. Every major topic needs an Understand page; plan all four forms by default.
5. For each persona, write outcome-oriented use cases with triggers, frequency/criticality, success tests, related topics, and required forms.
6. Create/update each persona sub-site at `docs/<persona-slug>/` with its `index.md` gateway, only the form directories that contain real pages, and gateway sections Learn / Do / Reference / Understand listing those pages. Open the gateway with a high-level `Overview` from the persona's perspective; link Understand pages. Link shared pages in other sub-sites; omit sections and pages that do not exist rather than showing a use-case table.
7. Update the content matrix, decide the owning sub-site for shared pages, and check for orphan personas/topics/use cases.
8. Complete a cross-link pass over all gateways and pages before review.
9. Review gateway voice against [voice-gateway.md](voice-gateway.md): wayfinding plus high-level orientation, not teaching, a low-level fact dump, or a different form's voice.
10. Ask the user only where evidence cannot resolve priority, naming, or whether a persona is real.

## Path 9: Add or repair cross-links

1. Load [cross-linking.md](cross-linking.md), [content-matrix.md](content-matrix.md), and [quality-review.md](quality-review.md).
2. **Branch — content matrix exists:** verify gateway, adjacent-form, and cross-persona links against it, using the relative-path table in [cross-linking.md](cross-linking.md).
   **Branch — no matrix:** do a lightweight mapping of pages to personas/use cases before adding links. Do not invent persona assignments from page titles alone.
3. Run a link check if available; otherwise use a subagent to enumerate changed links and anchors.
4. For each content page, confirm **Who this is for** (`../index.md`, plus `../../<other-persona>/index.md` when shared), **Prerequisites**, and **Related** blocks. Add reciprocal links from gateways and update `07-link-plan.md`.
5. For each persona gateway, confirm it opens with a high-level `Overview` and its Learn/Do/Reference/Understand sections list every applicable page, including shared pages in other sub-sites, and omit empty sections instead of showing placeholders; do not publish a use-case table, a separate `Start here` list, low-level fact dumps, or evidence/status metadata.
6. Update nav/index pages for orphan pages.
7. Verify external URLs, generated-reference hubs, and remove scratch-only links. Compare `findings/external-links.md` against pages that name technologies/standards; add missing official docs links or record why no public source exists.
8. Re-run the link, external-link, and persona coverage check; record unresolved gaps in the matrix instead of adding fake links.

## Path 10: Review and hand off

1. Load [quality-review.md](quality-review.md), [verifying-technical-claims.md](verifying-technical-claims.md), [formatting-and-structure.md](formatting-and-structure.md), and the relevant form guides + dedicated `voice-<form>.md` guides.
2. Ensure the reviewer is independent of the author. For large changes, split topic/understanding coverage, form, **per-form voice separation**, formatting/richness (including explanation reference creep/spec-like density and diagram usefulness both directions), external-link coverage, technical, link/persona, and migration reviews across subagents.
3. Run project build/lint/link checks and inspect results, not just exit codes.
4. Consolidate findings in `08-review.md`; fix blockers/highs and re-check them. Record waived findings and user acceptance.
5. Write `09-report.md` with changes, topic/form coverage, explanation counts, formatting/richness review, external-link coverage for named technologies/standards, verification, cross-link coverage, gaps, approvals, and the absolute scratch root/workspace path.
6. Do not commit or push unless the user explicitly approves. Staging needed for review or caused by `git mv` is allowed; never stage scratch files. Do not mark done with unverified core claims or leaked scratch content.

## Path 11: Huge repository or multi-product docs

1. Load [documentation-architecture.md](documentation-architecture.md), [scratch-workspace.md](scratch-workspace.md), [subagent-playbook.md](subagent-playbook.md), and [generate-from-scratch.md](generate-from-scratch.md). For migration/restructuring, also load the [migrate-existing-docs.md](migrate-existing-docs.md) supplement.
2. Define the scope boundary: one product, one persona group, or one docs root per wave. Name the authoritative docs root in `00-brief.md`.
3. **Branch — one docs root:** use one normal run workspace and persona sub-sites under `<docs-root>/<persona-slug>/`.
   **Branch — multiple docs roots:** create one run workspace per docs root with run IDs `<run-id>-<root-slug>` (for example `20261228-1530-platform-docs`), record the parent run ID and authoritative root in each `00-brief.md`, and cross-reference the workspaces in each `06-decisions.md`. Do not mix drafts from different roots in one directory.
4. **Branch — single docs site for multiple products:** group persona sub-sites under a product prefix (`docs/<product>/<persona-slug>/`) or use separate product docs sites when audiences or release cycles clearly differ. Keep the persona sub-site shape inside each product.
   **Branch — monorepo with package docs:** keep package README/reference close to code if the ecosystem expects it; choose one authoritative user-facing docs home with persona sub-sites that route across packages, and link secondary sites from gateways.
   **Branch — docs generated from multiple sources:** inventory generator inputs/outputs and owning persona sub-sites before editing; never hand-edit generated files.
5. Start with a pilot product/persona/topic across all four forms. Apply the four-concurrency ceiling per agent workflow (two in flight ideal) across a manageable wave, not the entire repo at once.
6. Track cross-product topics in the matrix; link shared same-form explanations/reference across sub-sites rather than duplicating them. Do plan each form separately for each topic.

## Path 12: Small fixes, generated docs, and contradiction triage

**Typo, broken link, or formatting only:** make the direct edit, verify the target, run the nearest lint/link check. No run workspace or subagents needed. If a link change affects navigation, export, or redirects, note it.

**Generated API reference:** regenerate from the source schema instead of editing generated files by hand. Prefer the owning persona sub-site's `reference/` directory. If physical leaf pages cannot render footer links, link them from a hand-written reference hub or persona gateway, record the exemption in `06-decisions.md` and `07-link-plan.md`, and never hand-edit generated output. Add hand-written tutorials/how-tos/explanations around it; generated pages must not contradict them. See [documentation-architecture.md](documentation-architecture.md).

**README-only docs:** keep the README as a concise orientation/gateway; move substantial tutorials, procedures, reference, or essays into persona sub-site form pages; link them from the README. Do not turn the README into a dumping ground for all forms.

**Docs contradict each other, OpenSpec, or the code:** load [verifying-technical-claims.md](verifying-technical-claims.md). Treat OpenSpec as intended behavior and the underlying code/tests as current behavior; collect evidence, reconcile the difference, correct all affected pages and links, and record the resolution. Do not guess or split the difference.

**One existing page is just a link list:** classify it as a landing/index/gateway page; link lists are not a Diátaxis form. Route readers by persona/need rather than adding unreviewed summaries.

## Path 13: Add diagrams, SVGs, screenshots, or screenshot requests

1. Load [visuals-and-diagrams.md](visuals-and-diagrams.md), [formatting-and-structure.md](formatting-and-structure.md), [templates.md](templates.md), and [quality-review.md](quality-review.md). For page placement, load the relevant form guide and [cross-linking.md](cross-linking.md).
2. **Branch — understanding structure, flow, sequence, state, or relationships:** add a Mermaid diagram when it genuinely clarifies relationships, state, sequence, or boundaries (not when steps/prose/table already make it clear), split it if too large, and use a natural caption plus accessible description in surrounding prose/markup—never a visible "Text equivalent" label. Do not miss a diagram where one would materially help, and do not duplicate steps/table with a redundant diagram.
3. **Branch — precise layout, annotated geometry, or design:** create a custom SVG with accessible title/description, source kept beside it, and theme/contrast checks.
4. **Branch — the real UI must be shown:** create or update `findings/screenshot-requests.md` with exact route, role/data, viewport/theme, redactions, target filename, alt-text intent, priority, and status.
5. **Branch — external technology/standard references are missing:** add verified official docs/spec/repo links for named technologies/standards using [cross-linking.md](cross-linking.md); update `findings/external-links.md` and `07-link-plan.md`.
6. If the screenshot is not available yet, use a hidden `<!-- SCREENSHOT REQUEST SR-... -->` comment by default. If the page truly needs a visual, publish a clearly labeled useful temporary diagram/wireframe/placeholder (`Temporary — screenshot pending (SR-...)`); never fabricate a screenshot that looks real.
7. Place visuals in the docs assets path, not scratch; avoid duplicating a shared visual across persona sub-sites.
8. Verify diagrams against OpenSpec/code/tests, screenshots against the current UI, and run the docs render/build. For screenshot capture, the developer supplies the file; verify, place it, replace the temporary visual, and update request status to `placed`.
9. Update `08-review.md`/`09-report.md` with visual and external-link checks and outstanding screenshot requests. If no developer can supply screenshots, mark requests `declined` and keep the text/comment/temp fallback accurate.

## Path 14: Launch or preview the docs site

1. Load [starlight-and-preview.md](starlight-and-preview.md). If the project uses Starlight, confirm the site root has `astro.config.mjs`, `src/content/docs/`, and installed dependencies; if not, do not install packages or scaffold without approval.
2. Run the bundled launcher from the docs site project root (or pass `--project`):
   ```bash
   python3 <skill-dir>/scripts/preview_docs.py --project <site-root> --open
   ```
   Omit `--port` so the script picks a free loopback port; multiple projects can run at once. Use `--json` for a parseable result or `--command` for an unsupported framework.
3. Verify the printed URL responds. If startup fails, read the log path printed by the script; do not kill by port.
4. Report the URL, PID, log path, and stop command to the user. At handoff, do not leave a running preview unmentioned; stop it with `--stop <pid>` only when appropriate, using the tracked PID.
5. **Branch — no docs framework exists:** for a new site, prefer Astro Starlight and get approval before installing or scaffolding. For a quick view of plain Markdown without a site, use a static server or `--command` explicitly; do not present it as a Starlight site.
6. **Branch — browser does not open:** open the printed URL manually; headless/remote environments may lack a browser.

## Stop conditions and escape hatches

Ask the user before proceeding when:

- scope, target audience, product ownership, or which docs root is authoritative is unclear;
- deleting, archiving, renaming, or breaking URLs is required;
- two sources contradict each other and cannot be resolved from code/tests;
- a migration map would require a big-bang rewrite or unreviewed product decisions;
- required credentials/environments prevent verifying a procedure;
- the requested structure conflicts with project conventions in a way that changes behavior or URLs.

Do not ask the user for facts the repository can provide. Do not invent personas, use cases, behavior, or URLs to keep moving. Record assumptions and open questions in `06-decisions.md`, and keep them out of published docs until resolved.
