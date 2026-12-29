# Migrating Existing Documentation: Supplement

This file is a **supplement** to [generate-from-scratch.md](generate-from-scratch.md), not a separate workflow. Follow the 10 phases in that playbook in order. This file adds only what changes when the documentation tree already exists: the existing docs are an additional source, and their content and URLs must be replaced deliberately rather than written new.

Load this supplement after loading [generate-from-scratch.md](generate-from-scratch.md). Where both files address the same phase, follow the base phase and apply only the additions below.

## Contents

- [What differs from generation](#what-differs-from-generation)
- [Phase 1 addition: baseline and safety audit](#phase-1-addition-baseline-and-safety-audit)
- [Phase 2 addition: migration artifacts](#phase-2-addition-migration-artifacts)
- [Phase 3 addition: existing docs as a source](#phase-3-addition-existing-docs-as-a-source)
- [Phase 4 addition: audiences and ownership](#phase-4-addition-audiences-and-ownership)
- [Phase 5 addition: migration map and URL strategy](#phase-5-addition-migration-map-and-url-strategy)
- [Phase 6 addition: pilot replacement](#phase-6-addition-pilot-replacement)
- [Phase 7 addition: replacement waves](#phase-7-addition-replacement-waves)
- [Replacement rules](#replacement-rules)
- [Split and merge rules](#split-and-merge-rules)
- [URL and redirect preservation](#url-and-redirect-preservation)
- [Rollback and safety](#rollback-and-safety)
- [Phase 8 addition: gateways, links, visuals, navigation](#phase-8-addition-gateways-links-visuals-navigation)
- [Phase 9 addition: review](#phase-9-addition-review)
- [Phase 10 addition: integration and report](#phase-10-addition-integration-and-report)
- [Migration completion checks](#migration-completion-checks)
- [Report additions](#report-additions)

## What differs from generation

| Base phase in `generate-from-scratch.md`         | What this supplement adds                                                         |
| ------------------------------------------------ | --------------------------------------------------------------------------------- |
| 1. Route and Frame                               | Baseline build/URL inventory, git state, existing-docs constraints, safety rules  |
| 2. Create the Run Workspace                      | Migration map, URL inventory; same run-workspace rules                            |
| 3. Discovery with Parallel Subagents             | Existing docs as an additional source; content-atom classification; usage signals |
| 4. Personas and Use Cases                        | Reconciliation with existing docs and audiences; owning persona for shared pages  |
| 5. Content Matrix and Information Architecture   | Source-to-target migration map, operations, risk, URL strategy                    |
| 6. Select and Validate a Vertical Slice          | Pilot a real replacement: move/rewrite, preserve or redirect URL, verify          |
| 7. Fan Out Authoring                             | Replacement waves; duplicates/contradictions, split/merge, redirects, rollback    |
| 8. Persona Gateways, Cross-Links, and Navigation | Migrating gateways/assets, temporary visuals, screenshot requests                 |
| 9. Independent Quality Review                    | Information-loss review and old-URL/coverage comparison                           |
| 10. Parent Integration and Final Report          | Migration report additions and old-URL closure checks                             |

## Phase 1 addition: baseline and safety audit

- Check repository state with `git status --short`, current branch, recent history, and uncommitted changes. Do not overwrite user work; pause and ask if the tree is dirty.
- Run the docs build, link check, anchor check, and lint if available before editing. Save outputs under `findings/baseline-*.md` and separate pre-existing failures from migration regressions.
- Build the baseline URL inventory: every published URL, source file, route mapping, canonical link, and existing redirect. Save it as `findings/url-inventory.md` or `.tsv`. Treat external URLs as contracts.
- Identify versioned docs, translations, legal/security pages, generated content, high-traffic pages, and external backlinks; record which URLs must not break.
- Reconfirm safety rules: no deletion or archive without approval; `git mv` for moves where redirects exist; preserved history; old URLs redirected or redirectless pages rewritten in place; each wave reviewable and reversible.
- If an audit has not run, perform the read-only assessment in [audit-documentation.md](audit-documentation.md) and carry its findings forward.

## Phase 2 addition: migration artifacts

- In addition to the base workspace files, create `findings/url-inventory.md` and `findings/migration-map.md`.
- Record in `00-brief.md`: existing docs root(s), authoritative root, URLs that must not break, versioning/translation constraints, and pre-existing build failures.
- For multiple docs roots, use one workspace per root with run IDs `<run-id>-<root-slug>` and record the parent run ID in each `00-brief.md`, as described in [router.md](router.md) Path 11.

## Phase 3 addition: existing docs as a source

- Inventory every doc page, heading, asset, navigation entry, duplicate candidate, TODO marker, generated versus hand-written file, and last-touch history where useful. Write `01-inventory.md`.
- Break pages into atoms: a paragraph, procedure step sequence, table, example, conceptual passage, or FAQ item that serves one need. Classify each atom with the compass (tutorial, how-to guide, reference, explanation) per [diataxis-model.md](diataxis-model.md).
- For each atom record: source location, current apparent form, intended form, need served, candidate persona, quality problems (mixed forms, stale, duplicate, contradiction, incomplete, unsafe), and proposed disposition. Keep conflicting statements until resolved; never silently pick one.
- Include common legacy patterns: "Introduction" pages mixing every form, README bloat, FAQ dumps, release notes inside guides, tutorials with exhaustive option lists, reference pages with embedded tutorials, form-first directories shared by every persona, and duplicate pages across areas.
- Collect usage and feedback signals (analytics, search terms, support tickets, docs feedback). Review **both open and closed tickets/issues** in the project's tracker (infer it from the repo; commonly GitHub Issues via `gh`) for historical pain points, workarounds, terminology, and repeated questions. Record sources, query coverage, and limitations; do not publish sensitive ticket content.
- Mine planning docs, OpenSpec designs, architecture notes, frontend designs, wireframes, walkthroughs, and research notes for **topics and explanation candidates**; legacy docs are the floor, not the ceiling. Record topics missing from legacy docs and plan `create` operations for substantive explanations.
- Audit formatting richness as well as correctness: flag mega-bullets, prose walls, low-level gateway fact dumps, and missing tables/diagrams where content shape calls for them. Follow [formatting-and-structure.md](formatting-and-structure.md).
- Audit external references: enumerate named technologies, frameworks, libraries, platforms, protocols, standards, APIs, and services in the product and legacy docs; build `findings/external-links.md` with verified official docs/spec/repo URLs; flag pages that mention stack elements without linking them. Add missing external links as `rewrite`/`create` work in the migration map.
- Build refresh external-link coverage during migration; legacy docs without external links are a gap to fix, not a pattern to preserve.
- Inventory existing visuals: Mermaid/SVG diagrams and sources, screenshots, stale or missing captures; seed `findings/screenshot-requests.md` for needed replacements. Follow [visuals-and-diagrams.md](visuals-and-diagrams.md).
- Write consolidated technical signals to `02-code-signals.md` as the base playbook requires, adding OpenSpec-vs-code drift found in the existing docs.

## Phase 4 addition: audiences and ownership

- Infer current audiences from existing docs as well as OpenSpec, code roles, permissions, UI, issues, analytics, and support data. Existing docs may reveal implicit personas or assumptions that need correction.
- Map legacy pages and atoms to candidate personas, topics, and use cases. Build/refresh the topic inventory from planning/OpenSpec/code/tickets as well as legacy docs. Decide the owning persona sub-site for shared content before moving pages. Gateways should gain a high-level `Overview` and lose low-level fact dumps/evidence metadata.
- Validate assumptions with the user before committing to target IA or waves: who matters most, missing audiences, which current URLs matter, whether old content is authoritative, and what may be archived. Record approvals and unresolved assumptions in `06-decisions.md`.

## Phase 5 addition: migration map and URL strategy

Complete the base Phase 5 persona sub-site layout, content matrix, and link-plan work, then add:

- An explicit URL strategy: preserve existing paths where possible, choose canonical URLs, plan redirects where the platform supports them, plan anchor preservation for referenced headings, and use in-place rewrites where it does not.
- `findings/migration-map.md` with one row per atom or coherent group sharing a destination and verification plan, and a `07-link-plan.md` derived from both the matrix and the map before drafting.

### Migration map

| Column              | Meaning                                                                     |
| ------------------- | --------------------------------------------------------------------------- |
| Source path / URL   | Current file and published URL                                              |
| Atom or section     | Heading, anchor, or line range                                              |
| Current form        | Observed form or `mixed`                                                    |
| Intended form       | tutorial, how-to guide, reference, explanation, gateway, visual, or archive |
| Persona / use case  | Target audience and outcome                                                 |
| Owner sub-site      | Target `docs/<persona-slug>/`                                               |
| Operation           | One of the operations below                                                 |
| Target path / URL   | Destination file and URL                                                    |
| Links and redirects | Inbound links, anchors, and redirect source to target                       |
| Risk                | low, medium, or high with reason                                            |
| Approval            | required, obtained, or decision reference                                   |
| Status              | pending, drafted, reviewed, done, or blocked                                |
| Provenance          | Source commit or path, unique facts preserved, and reason for change        |

| Operation | Meaning                                                                                                                | Requirements                                                                                                                           |
| --------- | ---------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| keep      | Retain content and URL                                                                                                 | Form is confirmed correct; only minor edits if needed                                                                                  |
| move      | Relocate same-form content to a new path                                                                               | Use `git mv`; add redirect; update navigation and links. On redirectless platforms use `rewrite` in place instead                      |
| split     | Divide page or atom into multiple pages or forms                                                                       | Choose one primary redirect target; preserve unique details; on redirectless platforms keep the main URL and link the new pages        |
| merge     | Combine duplicates or fragments into one canonical page                                                                | Keep the canonical URL where possible; redirect retired URLs; preserve anchors                                                         |
| rewrite   | Improve accuracy, voice, or form at the same location                                                                  | Preserve URL and intent; verify facts                                                                                                  |
| archive   | Retain content out of active navigation because it is no longer current                                                | Requires user approval; set archive location and notice; decide redirect                                                               |
| delete    | Remove content                                                                                                         | Requires explicit user approval; prove no unique information remains; define URL handling                                              |
| create    | Add a missing page for a topic, use case, or form (including a missing Understand page) in its owning persona sub-site | Add topic/matrix row and gateway or navigation links; links resolve in the same wave; default to all four forms for substantive topics |
| redirect  | Preserve an old URL to a new target                                                                                    | Same wave as the path change; verify status code and target; only on platforms with redirects                                          |

- Flag high-risk rows: high-traffic pages, external backlinks, versioned copies, translations, legal or security content, and pages with many inbound links. Mark whether user approval is required before acting.

## Phase 6 addition: pilot replacement

- Choose one primary persona and one high-value topic with pages across **all four forms** (create missing forms, especially Understand, where source material supports them) plus the persona sub-site gateway (`docs/<persona-slug>/index.md`).
- Run the base slice through the additional migration operations: classify atoms, draft replacements in the run workspace, move/rewrite, redirect or preserve the URL, update navigation and links, review, verify, and update map statuses.
- Validate with the user where assumptions matter, especially URL changes, audience priority, and content removal.
- Do not start wide migration until the pilot passes build, link, redirect (or in-place URL), accuracy, formatting/richness, visual, and review checks.

## Phase 7 addition: replacement waves

Run the base Phase 7 authoring, cross-link, review, and check loop for each migration wave, with these migration-specific rules:

- Group work into small waves by topic, persona, or form area; sequence by value and risk: high-traffic or high-risk broken pages first, then complete coverage (including Understand pages) for core topics, then gateways/navigation cleanup. Do not indefinitely defer explanations behind how-tos/reference; cross-form coverage for a topic should land within the same wave when practical.
- Apply map operations without losing unique content; draft replacements in `<run-workspace>/drafts/<form>/` and gateways in `drafts/personas/<persona-slug>/index.md`. Use the dedicated `voice-<form>.md` for each form and separate form writers so migrated pages do not collapse into one generic voice; keep explanations conceptual instead of importing legacy spec density. When rewriting a page that names external technologies/standards, add verified official docs/spec/repo links from `findings/external-links.md` (inline, Docs-column table, or External references section).
- Move tracked files with `git mv` only when redirects are available; otherwise rewrite in place. Add/update redirects in the same wave as path changes; on redirectless platforms keep URLs and use approved link-only stubs only as a last resort.
- Verify old URLs in every wave, not only at the end, and update map statuses and wave results in `09-report.md` or a wave note.
- Pause and ask the user before deleting or archiving pages, changing high-traffic URLs, altering versioned or translated docs, or removing unused-looking content with external backlinks.

## Replacement rules

- For duplicates, compare facts, version applicability, audience, and freshness. Choose the canonical destination by authority and URL, merge unique details, redirect retired URLs, and record provenance.
- For contradictions, verify against OpenSpec (intended), code/tests (current), config, official external docs, or the product owner. If unresolved, ask the user. Never publish both versions unmarked.
- Before archive or delete, enumerate unique facts, examples, warnings, screenshots, diagrams, edge cases, and links in the source. Confirm each is preserved or intentionally obsolete and record this in the map. Missing proof blocks deletion.
- Keep editorial decisions and provenance in the migration map or commit message, not in published pages. Add a short deprecation or migration note to published docs only when it helps users.
- Preserve docs history: move tracked files with `git mv`, prefer separate commits for pure moves and content edits when practical, and avoid delete-and-create. Commits require user approval.

## Split and merge rules

- Split by need, not page length alone. Send each atom to the form that serves its need and give every resulting page one primary form.
- Choose the old URL's redirect target as the most relevant entry page, commonly the tutorial, how-to guide, or overview supported by evidence. Link other split targets from the gateway or a related section.
- Merge only content serving the same need and form. Never merge an explanation into a how-to guide or a tutorial into reference. If both forms are needed, split instead.
- Choose the canonical URL by authority, inbound links, and traffic evidence. Move unique content into it and redirect retired URLs directly to it.
- Preserve anchors: inventory inbound `#fragment` links before merging or renaming headings, keep headings or add explicit anchors, and record fragment redirects where the platform supports them.
- Keep redirect chains to one hop. Point every old URL directly at its final destination.

## URL and redirect preservation

- Prefer preserving existing URLs. Move only when the new path materially improves findability, form ownership, or IA coherence, or when the user requires it.
- Implement redirects with the docs platform's mechanism, such as frontmatter aliases, a redirects file, server rules, or a plugin. Verify current platform syntax before use.
- Add redirects in the same change as the move. On platforms with redirects, never publish a moved page without its redirect.
- If the platform has no redirect mechanism, do not physically move the page. Keep the URL and rewrite it in place. Only with explicit user approval may a retired URL become a minimal link-only stub containing a link to the canonical page, canonical metadata, `noindex` where supported, and exclusion from navigation. Never duplicate full content at two URLs.
- Verify old URLs redirect to a 200 target, anchors resolve, and loops/chains are absent. Update sitemap, search indexing, and canonical links where applicable.
- Update internal links to final URLs instead of relying on redirects internally. Do not change URLs in historical versioned docs or translations unless policy requires it.
- Never delete a URL without a redirect, an approved redirectless in-place rewrite/stub, or explicit user approval.

## Rollback and safety

- Keep each wave small and commit-ready. Do not mix unrelated changes. Commits, pushes, and merges require user approval.
- Separate file moves from content rewrites when practical so failures can be isolated.
- Before each wave, confirm the baseline and record current file paths, URLs, and redirect mappings. A failed wave can then be reverted or fixed without guessing.
- Do not rewrite shared branches or force-push. If a wave cannot pass checks, stop, restore the last good state using user-approved git operations, and re-plan.
- Never leave docs with redirects to missing pages or links to unpublished content.

## Phase 8 addition: gateways, links, visuals, navigation

- Create or update `docs/<persona-slug>/index.md` for each in-scope persona, including migrated and shared pages in other sub-sites. Follow the base gateway and footer rules.
- Place validated diagrams, SVGs, and screenshots in docs assets per [visuals-and-diagrams.md](visuals-and-diagrams.md); replace stale or temporary visuals and update `findings/screenshot-requests.md`.
- Update `docs/index.md`, navigation, search metadata, and redirects; ensure old URLs reach a valid page and no navigation entry targets a missing page.

## Phase 9 addition: review

- In addition to the base review, check information preservation: every old page and atom has a disposition in the migration map, and nothing disappears unexplained.
- Check visual assets and screenshot request statuses, and confirm old URLs resolve (redirect, in-place rewrite, or approved stub).
- Compare the old and new URL sets and record the result in `08-review.md`.

## Phase 10 addition: integration and report

Apply the base Phase 10 integration, verification, and handoff rules, then add:

- Compare coverage: every old page and atom has a disposition, and every old URL resolves to a 200 target, remains at an in-place rewrite, or uses an approved minimal stub.
- Compare the old URL set with the new URL set plus redirects and confirm there are no chains, loops, or unexplained losses.
- Confirm no scratch files, scratch paths, placeholders, or unreviewed assumptions leaked into docs.
- Write `09-report.md` using the base headings plus the additions below.

## Migration completion checks

In addition to the base Done Criteria:

- [ ] Baseline audit, URL inventory, and content classification are recorded.
- [ ] Every old page and atom has a disposition with no unexplained loss of unique information.
- [ ] Migration map, target content matrix, and link plan are current.
- [ ] Tracked moves use `git mv` where redirects exist; redirects verified or redirectless URLs rewritten in place; stubs approved and link-only.
- [ ] Old URLs resolve to the new location, remain in place, or use an approved minimal stub.
- [ ] Screenshot requests and temporary visuals are current; diagrams/screenshots are accurate and accessible.
- [ ] Deletions and archives have explicit user approval and recorded rationale.

## Report additions

Add these to the base report:

1. Scope and Baseline
2. Before and After Structure
3. Operations Summary, Counts by Operation
4. URL Changes and Redirect Map
5. Content Coverage and Preserved Information
6. Approvals and Destructive Actions
7. Remaining Risks, Deferred Items, and Recommended Next Waves
