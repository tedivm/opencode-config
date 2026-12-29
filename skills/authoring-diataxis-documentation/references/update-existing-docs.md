# Updating Existing Documentation

Playbook for changing an existing documentation set in response to a product or documentation change. Use it when the Diátaxis structure is already acceptable and work is targeted. For structural cleanup or replacement, follow [generate-from-scratch.md](generate-from-scratch.md) with the [migrate-existing-docs.md](migrate-existing-docs.md) supplement; use [audit-documentation.md](audit-documentation.md) for read-only assessment, and the base playbook alone when no usable docs exist.

## Contents

- [Principles](#principles)
- [Triggers](#triggers)
- [Impact Analysis](#impact-analysis)
- [Impact-Map Template](#impact-map-template)
- [Choose the Right Edit](#choose-the-right-edit)
- [Paths, URLs, and Redirects](#paths-urls-and-redirects)
- [Preserving Style and Conventions](#preserving-style-and-conventions)
- [Verification](#verification)
- [Versioned Documentation](#versioned-documentation)
- [Rolling Out in Small Waves](#rolling-out-in-small-waves)
- [Update Checklist](#update-checklist)
- [Special Cases](#special-cases)

## Principles

- Edit the need, not the whole docs set. Make the smallest complete change that keeps forms pure and links valid.
- Every content page keeps exactly one primary form: tutorial, how-to guide, reference, or explanation. Do not append explanation to a how-to guide or grow a tutorial to absorb a new task. Do not delete or skip explanation coverage because another form mentions the facts.
- Treat each persona as a sub-site at `<docs-root>/<persona-slug>/`: `index.md` is the persona gateway and wayfinding page, not a fifth Diátaxis form. Gateways open with a high-level `Overview` and stay wayfinding; low-level facts live on Reference/Understand pages. Use cases are a persona's desired outcomes, not features.
- Preserve the existing voice, structure, frontmatter, and conventions unless the user approves a restyle. Follow [voice-and-style.md](voice-and-style.md), the dedicated `voice-<form>.md` for each changed form, and [formatting-and-structure.md](formatting-and-structure.md). When an update touches multiple forms, keep their voices distinct (use separate writers or form-specific passes).
- Use the topic inventory and content matrix (persona × topic/use case × form coverage) when present. Reconstruct affected rows and any missing conceptual topics when absent. New substantive topics default to all four forms; every major topic needs an Understand page. Follow [topic-inventory.md](topic-inventory.md) and [content-matrix.md](content-matrix.md).
- Verify claims against OpenSpec specs/change proposals and the underlying code/tests plus current authoritative sources. Follow [verifying-technical-claims.md](verifying-technical-claims.md).
- Land changes in small, buildable waves. Do not bundle unrelated refreshes.
- Never delete existing content, replace a docs set wholesale, move paths, or break URLs without explicit user approval. Use `git mv` for tracked moves and preserve history.

## Triggers

| Trigger                                                      | Usually affected                                                                                                                         | Required response                                                                                                                                                        |
| ------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| New feature or concept                                       | Topic inventory and matrix rows; new or extended tutorial, how-to guide, reference, and explanation by default                           | Add topic row and matrix cells, write all four forms unless a form has a real reason to be `not-needed`, link same-topic pages across forms and from gateways/navigation |
| Product behavior, configuration, API, or UI change           | Every page mentioning old behavior; reference first, then how-to guide, tutorial, explanation; diagrams/screenshots showing old behavior | Sweep exact old and new strings; update examples, outputs, defaults, errors, diagrams, and screenshots; create/update `findings/screenshot-requests.md` for UI captures  |
| Planning/design change (future direction)                    | Planning docs, topic inventory, planned explanation sections                                                                             | Do not present planned design as shipped; keep status explicit and separate from current behavior                                                                        |
| Bug fix                                                      | Docs describing buggy behavior, wrong commands or examples, or the reported page                                                         | Verify the fix, update affected text, note changed behavior where it affects users                                                                                       |
| Deprecated feature                                           | Reference deprecation notice; migration how-to guide or explanation; tutorials using it                                                  | Mark deprecation and version, provide migration path, remove from tutorial happy path through an edit, not silent deletion                                               |
| Removed feature                                              | Pages, nav entries, code samples, and links that depend on it                                                                            | Update or archive with approval, redirect removed pages, sweep links, update navigation                                                                                  |
| New or changed persona                                       | `03-personas.md`, `04-use-cases.md`, persona sub-site/gateway, matrix rows                                                               | Create or update `docs/<persona-slug>/index.md`, add use cases and coverage, decide shared-page ownership, audit existing pages for audience assumptions                 |
| Stale documentation                                          | Page or section failing verification                                                                                                     | Update to current truth or label version-specific; schedule missing verification                                                                                         |
| Missing / thin explanation coverage                          | Topic inventory vs published explanations                                                                                                | Add bounded Understand pages for major topics; mine planning/OpenSpec/wireframes/tickets instead of relying only on code surface                                         |
| Formatting / richness feedback (prose blob, mega-bullet)     | Page named and same-form siblings                                                                                                        | Reshape content into tables/diagrams/callouts/steps as appropriate; cut restated prose; check gateway overviews                                                          |
| Missing external references for named technologies/standards | Page named and same-topic siblings; `findings/external-links.md`                                                                         | Add verified official docs/specs/repo links inline, in a Docs-column table, or an External references section; update link plan                                          |
| Documentation feedback (issue, ticket, review comment, PR)   | Page named in the report and pages linked to it                                                                                          | Locate the form, verify the report, fix in the same form or split if the root cause is a form mismatch                                                                   |

## Impact Analysis

- Start from the trigger. List concrete changed surfaces from the diff, planning docs, OpenSpec change/proposal/design, release notes, issue, or user report: commands, flags, endpoints, fields, config keys, environment variables, UI labels, errors, defaults, limits, dependencies, and versions. Compare planned intent with the underlying code/tests and note any mismatch; do not document planned/future design as shipped.
- If no topic inventory/content matrix exists, build a lightweight one for the affected personas, topics, and use cases and save it in the resolved run workspace (`<scratch-root>/diataxis/<run-id>/`). Check whether affected topics have explanations and sibling forms; missing major explanations are an impact, not optional. Follow [topic-inventory.md](topic-inventory.md) and [scratch-workspace.md](scratch-workspace.md).
- Search docs and source for exact old and new strings: commands, flags, headings, anchors, config keys, error text, URLs, and UI labels. Include README files, docs, snippets, navigation, and generated sources.
- If the change introduces or renames an external technology, framework, library, platform, protocol, standard, or service, add its verified official docs/spec/repo URL to `findings/external-links.md` and plan where pages should link it.
- Trace inbound and outbound links for every candidate page, including anchors, persona gateways, page footers (**Who this is for**, **Prerequisites**, **Related**), and external links for named technologies/standards. Record pages that link to a changed heading or file.
- Check assets tied to pages: Mermaid/SVG diagrams and their sources, screenshots, videos, and downloadable samples. Follow [visuals-and-diagrams.md](visuals-and-diagrams.md).
- For large or cross-cutting changes, launch up to two impact-sweep subagents in parallel with distinct scopes. Use `general` agents for file-writing work, run impact analysis on the session model (`deepseek-v4.1-flash` unless the user set another), and keep concurrency at 2 ideally and 4 max. If the update requires new or rewritten user-facing prose, delegate it to a `general` subagent on `opencode-go/glm-5.3-flash`. The parent agent merges results and technical changes. Follow [subagent-playbook.md](subagent-playbook.md).
- Separate confirmed impacts from speculative or follow-up pages.
- Search the project's ticket tracker, including **both open and closed issues/tickets**, for reports about the changed behavior, same symptoms, or previous fixes; infer the tracker from the repo (commonly GitHub Issues via `gh`). Treat tickets as leads to verify against code/tests, not as final truth, and record relevant issue links and limits.
- Record affected pages, forms, gateways, navigation, redirects, and risk in `06-decisions.md` or `findings/impact-map.md`.

## Impact-Map Template

One row per affected page or asset. Group shared actions only when verification is identical.

| Changed surface               | Evidence                          | Affected path                   | Current form | Persona / gateway       | Action                          | Risk   | Status  |
| ----------------------------- | --------------------------------- | ------------------------------- | ------------ | ----------------------- | ------------------------------- | ------ | ------- |
| e.g., `--output` flag renamed | OpenSpec change + `src/cli.ts:88` | `docs/analyst/how-to/export.md` | how-to guide | `docs/analyst/index.md` | Edit command and output; verify | Medium | Pending |

- Actions: edit, split, new page (including missing forms/explanations for a topic), reshape formatting, move plus redirect, archive, delete (approval required), or no change.
- Risk: low, medium, or high based on URL exposure, user impact, and verification difficulty.
- Status: pending, drafted, reviewed, done, or blocked.

## Choose the Right Edit

| Situation                                                                          | Action                                                                                                                                                         |
| ---------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| The change fits the page's single form and purpose                                 | Same-form edit                                                                                                                                                 |
| New information serves a different need, such as rationale, a task, or exact facts | Split into a page of the correct form inside the owning persona sub-site and link; keep the original page pure                                                 |
| No existing page owns the need                                                     | Create a page in the owning persona sub-site's form directory, add its matrix cell, gateway, and navigation links                                              |
| The page broadly mixes forms around the changed section                            | Fix the changed section if feasible; otherwise plan a split and route to migration when widespread                                                             |
| The same outcome serves several personas                                           | Keep one canonical content page in its owning sub-site and link from each persona gateway; do not duplicate content unless a persona variant genuinely differs |
| A shared page changes                                                              | Update the owning sub-site page, then update secondary gateways and cross-persona links                                                                        |
| A tutorial gains optional branches or alternative setups                           | Extract a how-to guide; keep one tutorial path                                                                                                                 |
| A how-to guide accumulates background or trade-offs                                | Move rationale to explanation and link from the procedure                                                                                                      |
| A reference page grows conceptual prose                                            | Move prose to explanation; keep reference factual                                                                                                              |
| The change invalidates most of a page                                              | Rewrite in place and preserve the URL where possible                                                                                                           |

- Do not grow a tutorial to cover a new advanced workflow. Create a how-to guide.
- Do not append a "Why this works" section to a how-to guide. Link an explanation.
- When splitting, update the content matrix, persona gateways, and navigation in the same wave.
- When a page is added or its audience changes, update the gateway's Learn/Do/Reference/Understand sections and the page footer (**Who this is for**, **Prerequisites**, **Related**) per the project convention or [cross-linking.md](cross-linking.md).

## Paths, URLs, and Redirects

- Keep the existing URL when possible.
- If a move is required, move tracked files with `git mv`, update navigation, links, and gateways, and add a redirect from the old URL to the new URL in the same change.
- If the platform has no redirect mechanism, keep the existing URL and rewrite the page in place; do not physically move it. Only with explicit user approval may a retired URL become a minimal link-only stub with canonical metadata and noindex where supported. Never duplicate full content at two URLs.
- Preserve referenced anchors. Keep headings or add explicit anchors when inbound links target them.
- Redirect syntax depends on the docs platform, such as frontmatter aliases, a redirects file, server rules, or a plugin. Verify current platform syntax before editing.
- Never leave a redirect to a missing page, and avoid chains or loops. Point old URLs directly at the final target.
- Record every path and redirect change in `06-decisions.md` or `07-link-plan.md`, and obtain approval for breaking any existing URL.

## Preserving Style and Conventions

- Read the target page and the nearest sibling page before editing. Match frontmatter, heading depth, code fence languages, callout syntax, link style, terminology, spelling, and list punctuation.
- Reuse existing snippets, includes, components, and variables.
- Avoid reformatting untouched lines, reordering headings, or renaming unrelated anchors. This keeps diffs reviewable and history useful.
- Run the repository's formatter or linter on changed files.
- Prefer repository conventions over personal preference. When a convention conflicts with Diátaxis, fix the changed section minimally and propose a broader restyle separately with approval.

## Verification

- Run every changed command or verify it against code and tests. Confirm flags, defaults, paths, output, exit codes, permissions, and limitations. Follow [verifying-technical-claims.md](verifying-technical-claims.md).
- Validate API examples, schemas, config snippets, payloads, and error messages against source or tests.
- Recapture or update screenshots and diagrams; keep alt text/captions and avoid stale UI. For screenshots you cannot capture, update `findings/screenshot-requests.md` with exact instructions and use a commented request or clearly labeled temporary visual until provided. Never publish a fake screenshot. Removing assets requires approval.
- Run the docs build, link checker, anchor check, and redirect test.
- Confirm links to changed headings resolve and update inbound links. Verify external links for named technologies/standards are present and resolve; compare against `findings/external-links.md`.
- Check version applicability and labels.
- Review the diff for scope creep.
- Use independent subagent review for medium, large, or cross-cutting changes; self-check small edits. Record findings in `reviews/` and `08-review.md`.

## Versioned Documentation

- Identify which versions the change affects: latest, supported older versions, and unreleased or next versions.
- Apply repository policy: update latest and backport where required. Do not rewrite historical snapshots unless policy says so.
- Label version-specific behavior. Add deprecation and migration notes to the correct version.
- Update version selectors and navigation when pages are added or moved in one version.
- Keep links and redirects version-correct; they must not leak across versions.

## Rolling Out in Small Waves

- Split larger updates into waves that each leave docs buildable, links valid, and scope coherent. For example: wave 1 covers reference and how-to guide for the primary task; wave 2 covers tutorial and explanation; wave 3 covers persona gateways, navigation, and redirects.
- Draft new or substantially rewritten pages in `<run-workspace>/drafts/<form>/` and have the parent agent promote them to `docs/<persona-slug>/<form>/`. Draft gateways in `drafts/personas/<persona-slug>/index.md`. Small same-form edits may be applied directly. Never stage or commit the scratch workspace.
- Do not publish links to pages that do not exist yet. Keep navigation updates with page promotion.
- Complete a dedicated cross-link pass over gateways, footers, prerequisites, adjacent forms, cross-persona links, and `07-link-plan.md` before independent review.
- Stop and ask the user when impact analysis reveals path moves, deletions, version policy conflicts, or a need to rewrite many unrelated pages.
- Leave docs changes staged or unstaged according to project workflow; never stage scratch files. Do not commit or push without user approval.

## Update Checklist

- [ ] Trigger identified and changed surfaces listed with evidence.
- [ ] All affected pages, forms, gateways, links, assets, and navigation entries found.
- [ ] Each page keeps exactly one primary form; splits and new pages recorded.
- [ ] Topic inventory and content matrix updated for affected topics; new substantive topics consider all four forms; major topics have Understand pages.
- [ ] Changed pages use content-appropriate formatting (tables/diagrams/callouts/code) and concise prose; no new mega-bullets or prose walls; gateway Overviews stay high-level.
- [ ] New or named external technologies/standards link to verified official docs/specs/repos; `findings/external-links.md` and `07-link-plan.md` updated.
- [ ] Commands, examples, outputs, screenshots, diagrams, and interfaces verified or tracked in `findings/screenshot-requests.md`.
- [ ] Style and conventions match the page and repository.
- [ ] Moves use `git mv`; redirects added and tested, or redirectless pages rewritten in place; URL changes approved.
- [ ] Navigation, persona sub-site gateway Learn/Do/Reference/Understand sections, page footers, cross-persona links, and anchors updated.
- [ ] Dedicated cross-link pass completed against `07-link-plan.md`.
- [ ] Versioned docs updated per policy.
- [ ] Docs build and link checks pass; if no framework/checks exist, plain Markdown + independent link review used and unavailability recorded.
- [ ] Independent review completed or self-check recorded.
- [ ] Change summary and verification recorded in the run workspace.

## Special Cases

- **No content matrix:** create a lightweight topic inventory and matrix for impacted personas and topics/use cases; do not invent broad coverage, but do flag missing explanations as a gap.
- **No docs framework or checks:** do not install dependencies or scaffold a site without approval. Publish plain Markdown with relative links, use an independent reviewer for link and anchor checks, and record build/link checks as "not available — reason" in the brief and report.
- **Generated docs:** edit source comments, schemas, or generator templates, not generated output. Regenerate and verify. Place output under the owning persona's sub-site when configurable; if generated leaf pages cannot render footer links, link them from a hand-written hub and record the exemption in `06-decisions.md` and `07-link-plan.md`.
- **Renamed product, term, or UI label:** sweep all occurrences including anchors, search metadata, diagram labels, screenshots, and code samples. Add redirects only for URL changes and a glossary note when useful.
- **UI visual change or missing screenshot:** follow [visuals-and-diagrams.md](visuals-and-diagrams.md); add exact requests to `findings/screenshot-requests.md`, use comments or labeled temporary visuals until supplied, and do not publish fake screenshots.
- **API or behavior deprecation:** reference marks deprecation and version; a how-to guide or explanation carries the migration path; tutorials use the current path; link the pages.
- **Translations:** update the source locale first and sync translated pages per repository workflow. Do not break locale URLs.
- **Contradictory sources:** OpenSpec shows intended behavior; the underlying code and tests show current behavior. Reconcile the difference. If intent is unclear, ask the owner and record the resolution.
- **Docs feedback with no code change:** verify against OpenSpec and current code/tests before editing. A stale report may need only a note or link fix.
- **Large structural cleanup:** stop incremental edits and switch to [generate-from-scratch.md](generate-from-scratch.md) with the [migrate-existing-docs.md](migrate-existing-docs.md) supplement.
- **Major restructure or new docs site:** route to [generate-from-scratch.md](generate-from-scratch.md) or migration after user confirmation.
