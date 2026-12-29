# Generating Documentation from Scratch

This is the base 10-phase playbook for creating and replacing a Diátaxis documentation set. It covers a codebase with no docs, a new project with code, and a brand-new project with no code yet. **Migration uses this playbook too:** load [migrate-existing-docs.md](migrate-existing-docs.md) as a supplement; it adds only the existing-docs source, content classification/replacement, preservation, migration map, and URL/redirect differences. Diátaxis is a guide, not a plan: build one validated slice, then expand from evidence. Do not scaffold empty form directories—and do plan all four forms for substantive topics; they are different framings, not duplicates.

Related references: [topic-inventory.md](topic-inventory.md), [formatting-and-structure.md](formatting-and-structure.md), [router.md](router.md), [diataxis-model.md](diataxis-model.md), [personas-and-use-cases.md](personas-and-use-cases.md), [content-matrix.md](content-matrix.md), [documentation-architecture.md](documentation-architecture.md), [scratch-workspace.md](scratch-workspace.md), [subagent-playbook.md](subagent-playbook.md), [quality-review.md](quality-review.md).

## Contents

- [Principles](#principles)
- [Scope Confirmation](#scope-confirmation)
- [Phase 1: Route and Frame](#phase-1-route-and-frame)
- [Phase 2: Create the Run Workspace](#phase-2-create-the-run-workspace)
- [Phase 3: Discovery with Parallel Subagents](#phase-3-discovery-with-parallel-subagents)
- [Phase 4: Personas, Topics, and Use Cases](#phase-4-personas-topics-and-use-cases)
- [Phase 5: Content Matrix and Information Architecture](#phase-5-content-matrix-and-information-architecture)
- [Phase 6: Select and Validate a Vertical Slice](#phase-6-select-and-validate-a-vertical-slice)
- [Phase 7: Fan Out Authoring](#phase-7-fan-out-authoring)
- [Phase 8: Persona Gateways, Cross-Links, and Navigation](#phase-8-persona-gateways-cross-links-and-navigation)
- [Phase 9: Independent Quality Review](#phase-9-independent-quality-review)
- [Phase 10: Parent Integration and Final Report](#phase-10-parent-integration-and-final-report)
- [Scope Guidance](#scope-guidance)
- [Done Criteria](#done-criteria)
- [Final Report Headings](#final-report-headings)

## Principles

- Give every content page exactly one primary form: tutorial, how-to guide, reference, or explanation.
- Make each persona a sub-site at `<docs-root>/<persona-slug>/` with `index.md` as the persona gateway and sub-site home.
- Treat a persona gateway as a wayfinding page, not a fifth Diátaxis form. Give it a high-level `Overview`, not a low-level fact dump.
- **Default to all four forms for every substantive topic.** Cross-form coverage is expected; never drop an explanation because a reference/how-to mentions the same facts.
- Build a topic inventory from planning docs, OpenSpec, code/tests, tickets, wireframes, and existing docs before the matrix. Every major topic gets a real Understand page. See [topic-inventory.md](topic-inventory.md).
- Do not scaffold empty directories. Create form directories only under a persona sub-site when promoting their first page.
- Keep one canonical copy of shared same-form pages in an owning persona sub-site; link other gateways across. Do not duplicate the same form page; do duplicate topics across the four forms.
- Make formatting rich where the material calls for it: tables for sets of facts, diagrams for flows/relationships/state, callouts for warnings, code blocks for examples. No mega-bullets or walls of prose. See [formatting-and-structure.md](formatting-and-structure.md).
- Write concise human prose; the skill's agent-facing reference style is not a model for product docs.
- Use diagrams, SVGs, and screenshots deliberately per [visuals-and-diagrams.md](visuals-and-diagrams.md): add a diagram when it genuinely clarifies non-obvious relationships/state/flow, skip redundant diagrams that repeat steps/table/prose, and include structured elements where useful. Create screenshot requests for UI captures the developer must provide.
- Use a dedicated form voice guide for each page and separate writer subagents per form so the voices stay distinct. See [voice-and-style.md](voice-and-style.md).
- Route all actual prose through `opencode-go/glm-5.3-flash` subagents; keep research, source verification, code/tests, structural analysis, and review on the session model (`deepseek-v4.1-flash` unless the user set another). See [selecting-models](../../selecting-models/SKILL.md).
- Prove a vertical slice containing one topic across all four forms before fan-out.
- Keep drafts in the run workspace. The parent agent owns final docs integration; subagents never edit final docs.
- Never delete existing content, replace a docs set wholesale, or break URLs, without explicit user approval.

## Scope Confirmation

Confirm scope with the user before discovery when any condition holds:

- The repository has no code and personas, use cases, or interfaces are hypotheses.
- Existing docs may be replaced, restructured, or moved.
- Multiple audiences, products, versions, locales, or documentation sites are in scope.
- The request conflicts with Diátaxis form boundaries, such as one page covering everything for everyone.
- The docs build, URL scheme, versioning policy, or style guide is unknown.
- Planned work needs more than one vertical slice or more than four pages of fan-out.

Record confirmed scope, non-goals, constraints, and approvals in `00-brief.md`. For a no-code project, also confirm whether provisional content may be published and how it must be labeled. Proposed pages stay in scratch until the user approves publication; if approved, promote them with a prominent "Proposed — not yet implemented" notice and no invented specifics. If the user requires verified-only published content, keep assumed gateways and proposals in scratch and publish only a skeleton.

| Situation                           | Discovery emphasis                                                                                                                 | Slice validation                                                                        |
| ----------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- |
| Existing codebase, no docs          | Planning docs/wireframes, OpenSpec specs/changes, tickets (open and closed), interfaces, behavior, tests, config, errors, examples | Run commands and verify claims against code/tests; separate planned/future from shipped |
| New project with code, partial docs | Planning/OpenSpec/code signals plus existing docs inventory                                                                        | Verify against OpenSpec, code, planning status, and existing pages                      |
| Brand-new project, no code          | Intent, domain, planned workflows, constraints, design/planning sources                                                            | Validate with design sources and explicit user confirmation                             |

## Phase 1: Route and Frame

- Classify the request: generate from scratch, update, migrate, or audit. For targeted changes to sound docs, route to [update-existing-docs.md](update-existing-docs.md); for read-only assessment, route to [audit-documentation.md](audit-documentation.md). For migration or major restructuring, follow this playbook's phases with [migrate-existing-docs.md](migrate-existing-docs.md) as a supplement. See [router.md](router.md).
- Inspect the repository for README, **planning docs** (architecture, concepts, frontend design, wireframes, walkthroughs, research notes, roadmaps), OpenSpec specs/change proposals/designs (for example under `openspec/`), build config, docs tooling, source layout, existing `docs/`, URL conventions, versioning, license, and contribution rules. Infer the ticket tracker from the repo (git remote, `CONTRIBUTING`, issue templates, links; commonly GitHub Issues via `gh`). If no docs site framework exists and the user approves creating one, prefer Astro Starlight (`src/content/docs/` docs root) per [starlight-and-preview.md](starlight-and-preview.md); do not install dependencies or scaffold a site without approval.
- Resolve the scratch root: use the temp/scratch directory specified by the harness or project instructions; if none is specified, use `./tmp`. Record the resolved root, run ID, and absolute run workspace path.
- Write `00-brief.md` with goal, scope, non-goals, audience assumptions, docs build commands, target layout, constraints, success criteria, and open questions.
- For a no-code project, record the product concept, planned surfaces, constraints, and unknowns as hypotheses with confidence and an owner for validation. Use any OpenSpec drafts/design docs as intent sources, not proof of current behavior. Do not fabricate commands, flags, schemas, outputs, defaults, or limits.
- Note the repository's diagram tooling (Mermaid support/version, SVG/static asset paths) and existing screenshot conventions.

## Phase 2: Create the Run Workspace

- Create `<scratch-root>/diataxis/<run-id>/` with `findings/`, `drafts/<form>/`, and `reviews/`. Follow [scratch-workspace.md](scratch-workspace.md).
- Initialize prescribed files as phases complete: `00-brief.md`, `01-inventory.md`, `02-code-signals.md`, `03-personas.md`, `04-use-cases.md`, `05-content-matrix.md`, `06-decisions.md`, `07-link-plan.md`, `08-review.md`, and `09-report.md`.
- Create the link plan as `07-link-plan.md` in Phase 5 and refine it in Phase 8; do not add another link-plan filename.
- The parent agent owns all numbered files. Subagents write only assigned files under `findings/`, `drafts/<form>/`, or `reviews/`, then return summaries. Subagents never edit final docs.
- Name content drafts in `drafts/<form>/` with `<form>` set to `tutorials`, `how-to`, `reference`, or `explanation`. Draft persona gateways in `drafts/personas/<persona-slug>/index.md`.
- Never stage or commit scratch files. If the scratch root is inside the repo and unignored, follow the ignore/user-approval process in [scratch-workspace.md](scratch-workspace.md).

## Phase 3: Discovery with Parallel Subagents

- Launch two or three discovery subagents in parallel using `general` agents (they write files; `explore` cannot). Discovery is research/analysis, so run it on the session model (`deepseek-v4.1-flash` unless the user set another); do not route discovery to the prose model. Keep concurrency at 2 ideally and 4 hard maximum. Give each subagent a self-contained prompt, an absolute output path, and an evidence requirement. Follow [subagent-playbook.md](subagent-playbook.md).
- For a codebase, assign:
  - Surface sweep: CLI commands and flags, API endpoints and schemas, config keys and environment variables, UI flows and labels, errors, exit codes, file formats, defaults, limits, and permissions. Output `<run-workspace>/findings/interfaces.md` with file-and-line evidence.
  - Spec and entry-point sweep: OpenSpec specs/change proposals, quick starts, examples, tests, fixtures, scripts, deployment, integrations, screenshots, and existing docs or README claims. Explicitly compare intended behavior in OpenSpec with current behavior in code/tests and record drift. Output `<run-workspace>/findings/entrypoints.md` with source evidence.
  - Concept/planning sweep (dedicated when planning is substantial): planning docs, architecture/concept docs, frontend design, wireframes, walkthroughs, research notes, and OpenSpec design docs. Extract topics, mental models, boundaries, state machines, tradeoffs, and user-facing concepts; mark each as shipped, planned/future, or retired. Output `<run-workspace>/findings/concepts.md`. Do not reduce this sweep to a feature list.
- For a no-code project, assign:
  - Intent sweep: problem statement, domain vocabulary, target users, workflows, entities, constraints, success measures, design/OpenSpec documents, and conversations. Output `<run-workspace>/findings/intent.md` and mark every assumption.
  - Interaction sweep: planned interfaces, data, permissions, failure modes, and unknowns that block documentation. Output `<run-workspace>/findings/planned-surfaces.md` with unresolved questions.
  - Concept sweep: topics, concepts, boundaries, and tradeoffs from design/planning sources; output `<run-workspace>/findings/concepts.md`.
- Require the sweeps to record contradictions, gaps, and source locations. The parent agent deduplicates findings, spot-checks citations, and writes `01-inventory.md` (existing docs, assets, URLs, navigation), `02-code-signals.md` (OpenSpec intent, current behavioral truth, or planned surfaces), and the topic inventory in `04-use-cases.md` (see Phase 4).
- Review the ticket tracker during discovery, not only open work: inspect **both open and closed tickets/issues** for recurring questions, workarounds, pain points, historical fixes, deprecations, and terminology. On GitHub, for example, list all states (`gh issue list --state all`) and sample representative issues; record tracker, query/coverage, issue links/numbers, themes, and privacy limits in `findings/tickets.md` or `02-code-signals.md`. Infer the tracker from repo metadata first; use the project's actual tracker if it is not GitHub.
- Identify visual opportunities and UI screenshot needs during discovery: flows, state, relationships, architecture, and screens that need real UI captures. Start `<run-workspace>/findings/screenshot-requests.md` with exact requests for any screenshot you cannot capture.
- Build an **external-link map** during discovery: enumerate named external technologies, frameworks, libraries, databases, platforms, protocols, standards, APIs, and services from dependency manifests, imports, config, code, planning, and docs. Verify official docs/spec/repo URLs and record them with scope/version in `findings/external-links.md` (or `findings/external-<topic>.md`). Add `external` rows to `07-link-plan.md` in Phase 5. External links are expected coverage for named technologies, not optional garnish.
- Discovery subagents do not write documentation pages.

## Phase 4: Personas, Topics, and Use Cases

- Derive personas from planning docs, OpenSpec specs/changes, code/tests, tickets, interfaces, and user evidence. Cover front-end personas (people who directly use the product) and system-level personas (operators, administrators, integrators, developers extending or embedding the system, maintainers, and support). Follow [personas-and-use-cases.md](personas-and-use-cases.md).
- Record each persona with goals, context, constraints, prior knowledge, documentation needs, entry points, and evidence or assumption status.
- Build the **topic inventory** before use cases alone: every major subsystem, domain, workflow, lifecycle/state machine, boundary, design decision, and tradeoff from planning/OpenSpec/code/tickets, with shipped/planned/retired status and candidate Learn/Do/Reference/Understand pages. Every major topic needs an Understand page. Follow [topic-inventory.md](topic-inventory.md).
- Define use cases as a persona's desired outcome, not a product feature. State the persona, outcome, trigger, supporting evidence, and related topic(s). Never write use cases as "use feature X".
- Write `03-personas.md` and `04-use-cases.md` (including `## Topic inventory` and use cases). For a large project, keep detailed topic extraction in `findings/concepts.md` or `findings/topics.md` and merge it into `04-use-cases.md`.
- Before fan-out, record parent acceptance of evidence-backed personas, topics, and use cases in `06-decisions.md`; explicit user confirmation is required for assumed personas. For no-code projects, treat user validation as required.

## Phase 5: Content Matrix and Information Architecture

- Build `05-content-matrix.md`: persona × topic/use case × form coverage. For each cell, record the target path in the owning persona sub-site, priority, owner, status, and any `not-needed` reason. Follow [content-matrix.md](content-matrix.md).
- **Default all four forms to `needed` for every substantive topic**: Learn for guided first success, Do for real tasks/recovery, Reference for exact facts, Understand for mental models, relationships, and tradeoffs. Mark a form `not-needed` only when it has no distinct job—not because another form covers the same facts. Every major topic needs an Understand page.
- Define the target layout in `06-decisions.md`, with rationale, URL design, naming rules, deferred work, shared-page ownership, and open questions. Use persona sub-sites: `<docs-root>/<persona-slug>/index.md` plus `tutorials/`, `how-to/`, `reference/`, and `explanation/` inside that persona's directory, with `<docs-root>/index.md` routing to the sub-sites. Follow [documentation-architecture.md](documentation-architecture.md).
- Create `07-link-plan.md` now from the matrix: gateway pages and their Learn/Do/Reference/Understand sections, page-to-gateway links, same-topic cross-form links, prerequisite links, cross-persona links, generated-reference hubs, and **external links for the named technologies/standards from the discovery external-link map**.
- Plan formatting and visuals per page/topic: which pages need tables, diagrams, callouts, or comparisons; which UI screens need screenshots. Record pending captures in `findings/screenshot-requests.md` and visual asset paths in `06-decisions.md`.
- Do not create directories or navigation entries for empty personas or forms. Record future paths in the matrix as planned.
- If an existing docs tree is present, define how new pages fit without breaking current URLs.

## Phase 6: Select and Validate a Vertical Slice

- Choose one primary persona and one priority **topic**, then build the vertical slice across **all four forms** for that topic (Learn, Do, Reference, Understand). Prefer high user value, strong evidence, rich source material, and a scope reviewable in one pass.
- Draft the slice: all four content pages in `drafts/<form>/` (targeting `docs/<persona-slug>/<form>/...`), the persona gateway in `drafts/personas/<persona-slug>/index.md` (targeting `docs/<persona-slug>/index.md`), its cross-links, and useful diagrams/tables per [formatting-and-structure.md](formatting-and-structure.md) and [visuals-and-diagrams.md](visuals-and-diagrams.md). Draft each form in its own dedicated voice via a separate `glm-5.3-flash` writer subagent (the gateway/docs-home prose is also `glm-5.3-flash`); the parent/session model provides verified source notes and structure. The explanation page should demonstrate conceptual depth—not spec-like density—and reference boundaries, with useful visuals rather than redundant ones.
- For a no-code project, build a design-level slice from confirmed intent, such as a first-run tutorial, planned reference, architecture explanation, and task guide for one topic. Proposed content stays in scratch unless the user approves publication; if approved, label it "Proposed — not yet implemented" and exclude unverified specifics.
- Validate the slice: technical accuracy against OpenSpec, code, tests, and interfaces, or against design sources plus user confirmation for a no-code project; form purity; executable steps; accurate examples; **formatting richness and concision** (tables/diagrams where they fit, no prose blobs); working links; and a clean docs build.
- Record slice selection, validation results, form counts, and waivers in `06-decisions.md` and `08-review.md`.
- Do not fan out until the slice passes review or the user explicitly waives an issue.

## Phase 7: Fan Out Authoring

- Split remaining work by **form first**, then by persona/topic batch within that form, so no two subagents edit the same file and no writer handles more than one documentation type. Assign **separate subagents** to tutorials, how-to guides, reference, explanations, and persona gateways/docs home. A single writer covering multiple forms tends to flatten their voices into one generic docs voice. **Run every form writer, the gateway/docs-home writer, and any prose editor on `opencode-go/glm-5.3-flash` via `general` subagents; research/technical/structure workers stay on the session model.** Launch two drafting subagents ideally, never more than four.
- Give each subagent the brief, personas, topic inventory, use cases, content matrix rows, relevant findings, planning/OpenSpec links, approved slice pages as exemplars, style rules, verified source notes, and target paths. Reference [voice-and-style.md](voice-and-style.md), its dedicated `voice-<form>.md` guide, [formatting-and-structure.md](formatting-and-structure.md), [cross-linking.md](cross-linking.md), [visuals-and-diagrams.md](visuals-and-diagrams.md), and the form reference for every assigned page. Explicitly tell the writer to load only its assigned form's voice guide, stay in that form, preserve all facts/code/commands/links from the source notes, and flag cross-form links for other writers. Also say: human docs are concise and scannable; do not copy the skill's agent-facing prose style. The parent/session model prepares the verified source brief; prose subagents do not invent facts.
- Require one primary form per page, no fabricated behavior, tables/diagrams/callouts where the material fits (not prose walls or mega-bullets), **diagrams only where they add understanding (not redundant restatements), with natural captions/prose accessibility and no visible "Text equivalent" labels**, **external links to official docs/specs for every named technology/standard in appropriate places (toolchain/reference table, first mention, or External references section)**, source evidence in the subagent summary, and planned links to same-topic pages in all four forms.
- Subagents write to `<run-workspace>/drafts/<form>/<slug>.md` (or `drafts/personas/<persona-slug>/index.md`) and return a summary of pages, claims, structured/visual elements used, open questions, and suggested links.
- The parent agent reviews each draft, resolves conflicts, and promotes accepted pages into `docs/...`. Do not promote unreviewed drafts. If a draft needs substantive prose rewriting, send it back to a `glm-5.3-flash` subagent; the parent may apply mechanical/structural/link changes itself.
- Record rejected or deferred pages and the rationale in `06-decisions.md`.

## Phase 8: Persona Gateways, Cross-Links, and Navigation

- Create `docs/<persona-slug>/index.md` for each in-scope persona. Start with a concise `## Overview` giving the high-level system mental model from that persona's perspective and linking core Understand pages—not a low-level fact dump. Then frame the gateway by need—`Learn`, `Do`, `Reference`, `Understand`—with short link lines to pages serving that persona, including shared pages owned by other persona sub-sites. Omit sections with no pages; do not publish a use-case table, evidence/status metadata, or a separate `Start here` list. Include related personas. Follow [cross-linking.md](cross-linking.md) and [formatting-and-structure.md](formatting-and-structure.md).
- Add the page footer required by the project or [cross-linking.md](cross-linking.md): **Who this is for** (`../index.md`, plus secondary `../../<other-persona>/index.md`), **Prerequisites**, and **Related** links grouped by form (`Learn`, `Do`, `Reference`, `Understand`).
- Complete a dedicated cross-linking pass before review. Update `07-link-plan.md` with gateway-to-page links, page-to-gateway links, cross-form links, cross-persona links, generated hubs, inbound links, anchor requirements, and navigation entries. Resolve missing links or record them as matrix gaps.
- Place validated diagrams, SVGs, and screenshots in docs assets per [visuals-and-diagrams.md](visuals-and-diagrams.md). Use commented requests or clearly labeled useful temporary visuals for pending screenshots; update `findings/screenshot-requests.md` statuses.
- Update `docs/index.md`, each persona sub-site, sidebar/navigation config, and search metadata. Ensure every content page is reachable from at least one persona gateway and no navigation entry targets a missing page.
- Verify internal links, anchors, relative paths, visual assets, and external URLs with the repository's build or link checker. For a browsable local check, use [preview_docs.py](../scripts/preview_docs.py) as described in [starlight-and-preview.md](starlight-and-preview.md); it picks a free port automatically. If no docs framework/checks exist, publish plain Markdown with relative links, use an independent reviewer for link/anchor checks, and do not install dependencies or scaffold a site without approval; record checks as "not available — reason".

## Phase 9: Independent Quality Review

- Launch two to four review subagents that did not author the pages, using the session model (`deepseek-v4.1-flash` unless the user set another); review is analysis/verification, not final prose drafting. Keep concurrency at 2 ideally and 4 maximum. Include a **formatting/richness editor** and a **topic/understanding coverage** reviewer, not only form-purity checks. Any substantive prose fixes from review go to a `glm-5.3-flash` subagent.
- Review against the content matrix and [quality-review.md](quality-review.md): topic inventory and explanation coverage (every major topic has Understand; explanations are not a token handful), form purity, **cross-form voice separation**, persona coverage, technical accuracy, voice, **formatting richness and concision** (tables/diagrams/callouts where they fit, no mega-bullets/prose walls, gateway overviews not fact dumps), **explanation reference creep and spec-like density**, **diagram usefulness in both directions** (missing useful diagrams and redundant diagrams), **natural accessible descriptions without "Text equivalent" labels**, same-topic cross-form links, navigation, accessibility, freshness, and safety. For large sets, use the rubric in [audit-documentation.md](audit-documentation.md).
- Reviewers write `<run-workspace>/reviews/<area>-review.md` with findings, severity, evidence, and required fixes.
- The parent agent fixes blocking findings, re-checks them, and records the verdict, waivers, and deferred items in `08-review.md`.

## Phase 10: Parent Integration and Final Report

- Promote accepted drafts into each persona sub-site at the agreed paths. Create persona or form directories only when promoting their first real page. Write `docs/index.md` or update the framework home as a product-first portal: explain what the product is in plain user-facing terms, add a compact core-ideas table (and one simple flow diagram where useful), then role cards and need orientation linking the persona sub-sites. Do not ship a role-only directory. Gateway and docs-home prose is produced by `glm-5.3-flash` subagents; if integration requires substantive prose edits, delegate them rather than editing prose on the DeepSeek parent.
- Complete and verify the dedicated cross-linking pass; update `07-link-plan.md`, navigation, and redirects if any path moved. On redirectless platforms, keep URLs and rewrite in place. Verify visual assets and update every screenshot request status; mark completed requests `placed`, `declined`, or `not-needed`, and list any still `requested` or `provided` as outstanding in `09-report.md`. Run formatting, docs build, link checks, and example validation.
- Record final coverage by form in `09-report.md`, including topic count, explanation count, topics without Understand pages, structured/visual element coverage, and any deferred gaps. A docs set with very few explanations for its topic count should not be presented as complete.
- Confirm the diff contains only intended docs, assets, and configuration changes.
- If a local preview was launched, report its URL, PID, and stop command; stop only tracked PIDs and do not leave the server unmentioned.
- Write `09-report.md` and return a concise summary to the user.
- Leave the run workspace in place for inspection unless the user asks for cleanup. Never treat scratch files as published docs or stage them for commit.

## Scope Guidance

- Do not scaffold empty form directories or placeholder pages with no content.
- **Do write all four forms for every substantive topic.** They are different framings, not redundant copies. Mark a form `not-needed` only with a real reason; never because another form covers the topic.
- Keep tutorials single-path and move optional branches to how-to guides. Keep explanation out of procedures, but do not delete explanation coverage because a procedure or reference mentions the same concepts. Follow [tutorials.md](tutorials.md), [how-to-guides.md](how-to-guides.md), [reference.md](reference.md), and [explanation.md](explanation.md), plus each form's dedicated `voice-<form>.md` guide.
- Prefer **complete, accurate, well-structured coverage** over minimal page counts; avoid filler and unverified claims. Explanation pages, diagrams, and tables are part of completeness, not optional polish.
- Use [topic-inventory.md](topic-inventory.md) and [formatting-and-structure.md](formatting-and-structure.md) as authoring references, not just checklists to satisfy.
- When no docs framework or checks exist, do not install dependencies or scaffold a site without approval. Publish plain Markdown with relative links, use an independent reviewer for link and anchor checks, and record build/link checks as "not available — reason" in the brief and report.
- Ask the user before changing scope, adding forms not in the matrix, moving existing pages, deleting content, or publishing provisional no-code content as stable.
- Use [templates.md](templates.md) for page skeletons and [worked-example.md](worked-example.md) for a full example.

## Done Criteria

- [ ] Brief, inventory, code signals, personas, topic inventory, use cases, matrix, decisions, link plan, review, and report exist in the resolved run workspace.
- [ ] Every in-scope planned page is promoted into its owning persona sub-site, has exactly one primary form, follows its dedicated form voice guide, and matches its matrix cell. Multi-form authoring used separate writers per form.
- [ ] All user-facing prose (pages, gateway/docs-home copy, prose edits) was produced or rewritten by `glm-5.3-flash` subagents; research, source verification, code/tests, structural work, and review remained on the session model (DeepSeek V4.1 Flash unless the user set another).
- [ ] The topic inventory covers planning, OpenSpec, code/tests, tickets, and existing docs; every substantive topic has all four forms planned and a real Understand page (or a written reason otherwise). Explanations are not a token handful.
- [ ] Pages are formatted richly where the material calls for it: tables for toolchains/options/limits/comparisons, diagrams for flows/relationships/state, callouts for warnings, code blocks for examples, concise prose—no mega-bullets or prose walls.
- [ ] Every in-scope persona has a sub-site and `index.md` gateway with a high-level `Overview` (not low-level fact dumps or authoring metadata) and working links; shared same-form pages are linked, not duplicated.
- [ ] The docs home explains what the product is in user-facing terms, orients the main concepts (and a simple flow diagram where useful), and then routes by role/need; it is not a role-only directory or a tech-stack/marketing page.
- [ ] A dedicated cross-linking pass was completed before review: gateways, footers, prerequisites, same-topic cross-form links, cross-persona links, external refs, and generated hubs.
- [ ] Named technologies, frameworks, standards, protocols, libraries, platforms, and services have verified external links (inline, table Docs column, or External references section); external-link map items are covered or justified.
- [ ] Useful diagrams/SVGs are accurate, naturally captioned, accessibly described without visible "Text equivalent" labels, and used where they genuinely help (neither missing useful diagrams nor adding redundant ones); screenshots are current or tracked; `findings/screenshot-requests.md` is up to date.
- [ ] Explanation pages stay conceptual and bounded: exhaustive fields/rules are in reference, paragraphs are readable, and no spec-like density or reference creep remains.
- [ ] Every content page is reachable from navigation or a gateway, with no orphan pages or broken links.
- [ ] Commands, outputs, screenshots, and interfaces are verified against OpenSpec, code/tests, or external docs, or explicitly marked provisional with user approval.
- [ ] Docs build and link checks pass, or unavailable/pre-existing checks are documented with the plain-Markdown fallback.
- [ ] If a preview was launched, the URL, PID, and stop command are recorded; any still-running server is reported to the user.
- [ ] Required review findings are fixed or waived with rationale in `08-review.md`.
- [ ] No empty persona/form directories exist, and deferred matrix cells are recorded.
- [ ] `09-report.md` is complete and the user has a concise handoff with the absolute scratch root/workspace path.

## Final Report Headings

Use these headings in `09-report.md`:

1. Summary
2. Scope, Inputs, and Confirmations
3. Personas, Topic Inventory, and Use Cases
4. Content Matrix Outcomes and Explanation Coverage
5. Pages Created or Changed, by Form (counts per form)
6. Formatting, Visuals, and Screenshot Requests
7. Navigation, Gateways, and Cross-Links
8. Provisional Content and Assumptions
9. Review Results, Waivers, and Deferred Items
10. Verification Performed
11. Open Questions and Recommended Next Slices
