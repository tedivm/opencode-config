# Auditing Documentation

Playbook for assessing an existing docs set against Diátaxis, persona needs, and technical truth. An audit is read-only by default and produces evidence-backed findings and prioritized actions. Use it before an update or migration, or as a standalone review. Hand edits to [update-existing-docs.md](update-existing-docs.md); for migration or structural replacement use [generate-from-scratch.md](generate-from-scratch.md) with the [migrate-existing-docs.md](migrate-existing-docs.md) supplement; use the base playbook alone when no useful docs exist.

Related references: [topic-inventory.md](topic-inventory.md), [formatting-and-structure.md](formatting-and-structure.md), [diataxis-model.md](diataxis-model.md), [personas-and-use-cases.md](personas-and-use-cases.md), [content-matrix.md](content-matrix.md), [quality-review.md](quality-review.md), [verifying-technical-claims.md](verifying-technical-claims.md), [scratch-workspace.md](scratch-workspace.md), [subagent-playbook.md](subagent-playbook.md).

## Contents

- [Principles](#principles)
- [Setup and Scope](#setup-and-scope)
- [Evidence Gathering](#evidence-gathering)
- [Rubric](#rubric)
- [Findings](#findings)
- [Per-Form Audit Checklist](#per-form-audit-checklist)
- [System-Level Audit Checklist](#system-level-audit-checklist)
- [Audit Report](#audit-report)
- [Boundary and Handoff](#boundary-and-handoff)

## Principles

- Keep the audit read-only: do not edit, move, delete, or rewrite docs during assessment.
- Base findings on evidence: file paths, line numbers, commands, URLs, and source references.
- Evaluate against real personas, topics, and use cases, not abstract completeness. Do not penalize empty directories or manufactured pages, but do flag missing substantive coverage.
- Treat Diátaxis as a guide, not a rigid template: check whether each page serves one form, and whether substantive topics have all four framings—especially a real Understand page. Missing forms are only acceptable with a real reason, not because another form mentions the facts.
- Treat each persona as a sub-site at `<docs-root>/<persona-slug>/` whose `index.md` is the persona gateway and wayfinding home, not a fifth Diátaxis form. Use cases are desired outcomes, not features. Flag legacy top-level form directories or duplicate shared pages as architecture findings.
- Separate pre-existing build or tooling failures from content problems.
- Prioritize findings by risk and user impact, and keep recommendations specific and actionable.
- Use independent subagent reviewers for large audits. Parent agents own synthesis and the final report.

## Setup and Scope

- Resolve the scratch root (harness-specified temp dir or fallback `./tmp`) and write `00-brief.md`: docs roots, scratch root, absolute run workspace, products, versions, locales in scope, requested depth (quick scan or full), constraints, audiences or URLs of concern, and the explicit read-only boundary.
- Confirm scope with the user when multiple docs sites, versioned trees, generated docs, or public APIs are involved.
- Note docs build and validation commands, versioning model, contribution policy, and whether build output writes to safe directories.
- Create `<scratch-root>/diataxis/<run-id>/` with `findings/` and `reviews/`; the parent agent owns numbered files. Follow [scratch-workspace.md](scratch-workspace.md).
- For large audits, split evidence gathering across two to four `general` subagents with non-overlapping scopes on the session model (`deepseek-v4.1-flash` unless the user set another); audits are research/verification, not prose drafting. Keep concurrency at 2 ideally and 4 hard maximum. Follow [subagent-playbook.md](subagent-playbook.md).
- For large audits, use independent subagent reviewers that did not gather the reviewed area's evidence. Have them spot-check classifications, form calls, scorecard ratings, and citations before parent synthesis.

## Evidence Gathering

1. **Inventory.** List docs pages, headings and anchors, the docs home/entry page content, Mermaid/SVG diagrams and source files, screenshots, navigation config, generated versus hand-written files, orphan candidates, duplicate titles, TODO or FIXME markers, and git history signals such as age and churn. Write `01-inventory.md`.
2. **OpenSpec, code, and interfaces.** Read OpenSpec specs/change proposals for intended behavior, roles, requirements, and acceptance criteria. Compare current documented behavior with the underlying CLI, API, config, UI, errors, defaults, limits, schemas, and tests. Record file-and-line evidence and flag OpenSpec/code drift. Delegate large surface sweeps to subagents. Write `02-code-signals.md` and supporting files under `findings/`. Follow [verifying-technical-claims.md](verifying-technical-claims.md).
3. **Personas, topics, and use cases.** Infer audiences and desired outcomes (use cases, not features) from planning docs, OpenSpec, docs, code roles, onboarding paths, issues, analytics, and support data. Cover front-end and system-level personas: operators, administrators, integrators, and contributors. Mine planning docs, OpenSpec design/spec material, architecture notes, wireframes, and tickets for a **topic inventory**—subsystems, domains, boundaries, workflows, state machines, decisions, and tradeoffs—and compare it with published explanations to find under-selection. Write `03-personas.md` and `04-use-cases.md`, or a lightweight summary for a small audit. Follow [personas-and-use-cases.md](personas-and-use-cases.md) and [topic-inventory.md](topic-inventory.md).
4. **Build, links, and navigation.** Run the docs build, link checker, anchor check, and redirect check if present. Test key routes and version selectors. Inspect search and navigation for dead entries. Save commands and results in `findings/build-and-links.md` and distinguish baseline tooling failures from content issues. If no framework/checks exist, note them as unavailable and use an independent link/anchor review.
5. **Usage, ticket, and feedback signals.** When available, review analytics (top pages, entrances and exits, search terms, zero-result queries), support tickets, issue tracker activity, docs feedback, and PR review comments. For the project's ticket tracker—infer it from the repo (commonly GitHub Issues; use `gh` where available)—review **both open and closed tickets/issues**, since closed tickets reveal historical pain points, fixed bugs, workarounds, and past terminology. Save sources, queries/coverage, issues, themes, and limitations (for example in `findings/tickets.md` or `02-code-signals.md`). Do not treat silence as satisfaction or publish sensitive ticket details.
6. **Compass classification.** Classify content atoms into tutorial, how-to guide, reference, and explanation; flag mixed pages, missing context, and wrong-form content. For large sets, sample stratifications by section and traffic, state coverage, and have the parent agent spot-check. Save in `findings/classification.md`.
7. **Coverage matrix.** Build `05-content-matrix.md` when the audit is full or precedes migration: map personas × topics/use cases to existing coverage, missing forms (especially Understand), gaps, and wrong-form content. Compare explanation count and spread against the topic inventory; a token handful of explanations is a coverage finding. Follow [content-matrix.md](content-matrix.md).
8. **Formatting and richness audit.** Sample pages across forms and personas, including every persona gateway and substantive explanation. Check whether content shape matches format: tables for toolchains/options/comparisons, steps for procedures, diagrams when flow/state/relationships/boundaries are genuinely clearer visually, callouts for warnings, code blocks for examples. Flag mega-bullets, prose walls, low-level fact dumps in gateways, **redundant diagrams that repeat steps/table**, **missing useful diagrams**, **reference creep or spec-like density in explanations**, and visible "Text equivalent"/compliance labels. Follow [formatting-and-structure.md](formatting-and-structure.md) and [visuals-and-diagrams.md](visuals-and-diagrams.md).
9. **External references and source verification.** Build an external-link map of named technologies, frameworks, standards, protocols, and services from dependencies/config/code/planning. Check whether pages that discuss them link to official docs/specs/repos; flag missing links, dead links, deprecated APIs, version mismatches, and unsupported claims. Resolve links and check referenced versions against current official sources or project code. Follow [cross-linking.md](cross-linking.md) and [verifying-technical-claims.md](verifying-technical-claims.md).
10. **Visual assets and screenshot gaps.** Check diagrams against OpenSpec/code and render them where possible; check SVG accessibility, natural captions/accessible descriptions (not visible "Text equivalent" labels), screenshot freshness, redactions, and missing UI captures. Assess diagram usefulness in both directions: flag missing useful diagrams and redundant diagrams that duplicate steps/table. Record missing or stale screenshots as actionable findings and add candidates for `findings/screenshot-requests.md` when the audit moves into authoring. Follow [visuals-and-diagrams.md](visuals-and-diagrams.md).
11. **Safety scan.** Check examples for secrets and tokens, risky or destructive commands without warnings, insecure defaults, images with accidentally exposed data, and licensing or attribution issues. Record findings with severity.

## Rubric

Rate each dimension Pass, Partial, or Fail with evidence, and record confidence as high, medium, or low based on coverage.

| Dimension                             | Pass                                                                                                                                                                                                                                                                                                                                       | Partial                                                                                                                               | Fail                                                                                                          |
| ------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- |
| Form purity                           | Most pages serve one form; mixed content is limited and non-blocking                                                                                                                                                                                                                                                                       | Some pages mix forms or misclassify content, such as procedures in reference or rationale in a how-to guide                           | Widespread mixing; pages serve several conflicting needs                                                      |
| Persona coverage                      | Major front-end and system-level personas have persona sub-sites with clear gateways and paths                                                                                                                                                                                                                                             | Some personas are implicit or lack a gateway/sub-site; audience is unclear                                                            | Key users have no path; docs assume one audience                                                              |
| Entry page orientation                | Docs home explains what the product is in user-facing terms, orients core concepts (and a simple flow where useful), then routes by role/need                                                                                                                                                                                              | Docs home has role links but weak product introduction, or mixes tech detail/marketing into the intro                                 | Docs home is only a link list or role directory; a stranger cannot tell what the product is                   |
| Persona gateway orientation           | Gateways open with a high-level Overview of the system from that persona's perspective and link Understand pages                                                                                                                                                                                                                           | Some gateways are link lists or contain low-level facts without orientation                                                           | Gateways are fact dumps/checklists, or personas lack usable gateways                                          |
| Topic and understanding coverage      | Topic inventory from planning/OpenSpec/code/tickets is covered; every major topic has a real explanation; explanations span domains                                                                                                                                                                                                        | Several major topics lack explanations or concepts are folded into reference/how-tos; explanations are a token handful                | Most substantive topics have no conceptual coverage; docs are only instructions and lookups                   |
| Use-case coverage                     | High-priority outcomes have content in appropriate forms                                                                                                                                                                                                                                                                                   | Important gaps or coverage in the wrong form                                                                                          | Core outcomes are undocumented or unusable                                                                    |
| Formatting and richness               | Pages match format to content with tables, useful diagrams, callouts, code, and comparisons; explanations stay conceptual and concise, without reference creep or spec-like density                                                                                                                                                        | Some pages rely on prose/mega-bullets where tables/diagrams are needed, or contain reference creep/spec-like density; uneven richness | Nearly all content is prose blobs/bullet stacks or spec dumps; key flows/toolchains unstructured              |
| Technical accuracy                    | Commands, APIs, configs, examples, and screenshots match code and current versions                                                                                                                                                                                                                                                         | Isolated stale or incorrect details                                                                                                   | Misleading or dangerous inaccuracies; examples fail                                                           |
| Voice and style                       | Each form uses its own distinct voice and conventions; terminology, tone, and structure are consistent within the form; plain language and direct verbs; no inflated significance/vocabulary clusters, vague attribution/association, rhetorical negative parallelism, forced triads, or boilerplate outlook endings; style guide followed | Some form voices overlap or drift; occasional inflated phrasing or generic rhetorical tics; inconsistent terms or structure           | Forms are indistinguishable/generic; pervasive puffery or rhetorical tics; confusing or inaccessible jargon   |
| Cross-links                           | Gateway, page, and form links resolve; paths connect learning, tasks, reference, and understanding                                                                                                                                                                                                                                         | Missing links, orphan pages, or awkward paths                                                                                         | Broken links, dead ends, or disconnected pages                                                                |
| IA and navigation                     | Navigation mirrors user needs; content is findable and logical; no dead entries                                                                                                                                                                                                                                                            | Structural friction, deep nesting, or ambiguous labels                                                                                | Users cannot find content; navigation is misleading                                                           |
| Accessibility and plain language      | Valid heading hierarchy, alt text, descriptive links, readable sentences, scannable tables and lists                                                                                                                                                                                                                                       | Local barriers or gaps                                                                                                                | Systematic barriers; content unreadable or unscannable                                                        |
| Visuals and assets                    | Diagrams earn their place (no missing useful visuals and no redundant ones), are accurate, naturally captioned, and accessibly described (not visible "Text equivalent" labels); screenshots current, redacted, alt text; pending captures tracked                                                                                         | Some redundant/missing diagrams, stale visuals, missing accessible description, or unrequested screenshots                            | Misleading/fake visuals, exposed data, or essential instructions trapped in inaccessible images               |
| Freshness and versioning              | Docs match supported versions; version and deprecation labels are accurate; old versions handled intentionally                                                                                                                                                                                                                             | Patchy updates or missing labels                                                                                                      | Version confusion; instructions for unsupported versions                                                      |
| External references and link coverage | Named technologies, standards, protocols, frameworks, and services link to official docs/specs/repos where discussed; links are live, stable, relevant, and claims verifiable                                                                                                                                                              | Some named technologies left unlinked or partial external coverage; some dead/mismatched links or unverified claims                   | Systematic lack of external links for core stack/standards; many broken, deprecated, or contradictory sources |
| Operational safety                    | No secrets; destructive commands are warned and guarded; examples are safe; attribution is present                                                                                                                                                                                                                                         | Minor gaps or missing warnings                                                                                                        | Unsafe instructions, leaked secrets, or legal or attribution risk                                             |

- **Pass:** Meets the bar; remaining work is optional polish.
- **Partial:** Real gap with limited scope; schedule it.
- **Fail:** Blocking or widespread gap; fix before relying on the docs.

Readiness summary: **Ready** when core dimensions pass or have minor partials; **Ready with fixes** when specific high or blocker findings have a scheduled fix and no unresolved blockers; **Not ready** when blocker or high findings are unresolved or failures are widespread.

## Findings

| Severity | Definition                                                                                                                                                                                                                  |
| -------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Blocker  | Unsafe guidance, leaked secrets, destructive commands without warning, unusable build or navigation, or content that contradicts code in a way that risks data loss or security. Fix immediately.                           |
| High     | Core use case missing or wrong, primary persona lacks a path, wrong API, config, or command, widespread broken links, systematic omission of external links for core technologies/standards, or significant misinformation. |
| Medium   | Mixed forms, stale non-critical detail, missing gateway or cross-links, isolated missing external link for a named technology/standard, style inconsistency, or a minor accessibility barrier.                              |
| Low      | Wording polish, optional links, or minor formatting.                                                                                                                                                                        |

Use this format and group identical issues across locations into one finding:

```text
### F-001: <Short title>
- Severity: High
- Dimension: Technical accuracy
- Location: docs/deployer/how-to/deploy.md:42-58 (URL if known)
- Evidence: src/deploy.ts:120 expects --prod; the page shows --production.
- Impact: Copying the command fails for every user following the guide.
- Recommendation: Update the flag and example output; verify against tests.
- Effort: S
- Related: F-004
```

- Keep distinct problems separate. Record findings in `findings/findings.md` or one file per area; the parent agent deduplicates and assigns IDs.

## Per-Form Audit Checklist

### Tutorial

- [ ] Single learning outcome with one path to a working result; prerequisites and audience stated.
- [ ] Steps execute from a clean environment; expected outputs appear and are verified.
- [ ] No optional branches, exhaustive options, or unexplained jargon.
- [ ] Does not substitute for how-to guide or reference; links to related explanation and reference.
- [ ] Environment and version assumptions are explicit and current.

### How-to Guide

- [ ] Goal-oriented title and scope covering one coherent task.
- [ ] Assumes competence and does not teach basics.
- [ ] Steps are accurate and current; risky or irreversible actions carry warnings.
- [ ] Covers realistic variation without tutorial exposition or exhaustive reference.
- [ ] Rationale is limited; links to explanation; no padded background.

### Reference

- [ ] Matches actual interfaces: commands, flags, defaults, types, limits, errors, and permissions.
- [ ] Neutral and factual with consistent layout; no tutorial steps or opinionated prose.
- [ ] Sets of parallel facts—toolchains, versions, options, limits, errors—are tables or structured entries, not prose/mega-bullets.
- [ ] States version or applicability; examples are verified; generated where appropriate.
- [ ] Complete for its declared scope and searchable or navigable.
- [ ] Deprecations and replacements are labeled.

### Explanation

- [ ] Answers why and how things fit together; explains design, context, and trade-offs; title is natural/topical rather than a default "About…" formula.
- [ ] Corresponds to a substantive topic; major topics are not collapsed into a single architecture essay or omitted.
- [ ] Contains no procedural steps or exhaustive lookup tables; stays conceptual, not spec-like: exhaustive fields/defaults/validation rules/schemas/error catalogs live in reference and are linked (no reference creep or spec-like density).
- [ ] Uses structure where content calls for it: short paragraphs, headings, useful diagrams when flows/state/boundaries/relationships are clearer visually, tables for comparisons/terms, callouts for key invariants—not a dense prose wall and not forced/redundant diagrams.
- [ ] Diagrams have natural captions and accessible descriptions (prose or semantic markup), not visible "Text equivalent" labels.
- [ ] Connects to tasks through accurate links to tutorials, how-to guides, reference, and same-topic pages in other forms.
- [ ] Current, accurate, and explicitly scoped; distinguishes shipped vs planned/future/retired and fact from opinion.
- [ ] Does not duplicate reference or masquerade as a tutorial.

## System-Level Audit Checklist

- [ ] The docs home explains what the product is in plain user-facing terms, gives a compact core-ideas orientation (and one simple flow diagram where useful), then routes by role and need; it is not a role-only directory, tech-stack explanation, or marketing copy.
- [ ] Every in-scope persona has a sub-site at `docs/<persona-slug>/` with an `index.md` gateway or clear entry point; gateways state audience and frame real pages under Learn / Do / Reference / Understand without a literal use-case table or `Start here` list, and avoid duplicating content.
- [ ] Gateways open with a high-level orientation/overview of the system from that persona's perspective and link core Understand pages; low-level toolchain/config/endpoint details are not dumped there, and no authoring/evidence metadata is published.
- [ ] Shared pages have one canonical owning sub-site; other gateways link across rather than duplicating full content.
- [ ] Page footers and gateways use sub-site-relative links correctly; cross-persona links resolve.
- [ ] Every content page includes the project's **Who this is for**, **Prerequisites**, and **Related** convention, or an equivalent footer that links its persona and same-topic/adjacent forms.
- [ ] A topic inventory exists or is recommended; high-priority topics have coverage in all four forms by default and every major topic has an Understand page (or a written reason). Explanations are not a token handful.
- [ ] High-priority use cases have coverage in appropriate forms; gaps reflect user needs, not missing empty directories.
- [ ] No content page has multiple primary forms; mixed pages carry a split recommendation.
- [ ] Formatting matches content shape across forms and personas: tables for parallel facts, diagrams where useful for non-obvious flows/states/relationships (missing useful and redundant diagrams both flagged), callouts for warnings, code for examples; no mega-bullets or prose walls dominate.
- [ ] Form voices are distinct across tutorials, how-to guides, reference, explanations, and gateways; they do not collapse into one generic documentation voice. Voice review checks each form against its dedicated profile.
- [ ] Explanations are reviewed for reference creep and spec-like density; exhaustive rules and tables live in reference and explanations stay conceptual and readable.
- [ ] Cross-links connect learning, tasks, reference, and understanding across forms and topics; inbound links and anchors resolve; no orphan pages.
- [ ] Navigation is checked for dead entries, hidden pages, inconsistent labels, and search gaps.
- [ ] Build and link checks pass or baseline exceptions are documented; CI checks exist or are recommended.
- [ ] Style, terminology, and accessibility are consistent; heading hierarchy is valid; assets have alt text and natural captions/accessible descriptions (no visible "Text equivalent" labels).
- [ ] Prose uses plain copulatives (`is`/`are`/`has`) and direct claims; no significance/legacy puffery, inflated vocabulary clusters, vague attribution/association, rhetorical negative parallelism, forced triads, generic challenges/future-outlook endings, empty hedging, emoji headings, or bold-as-heading abuse.
- [ ] Diagrams match current behavior and render; SVGs have accessible titles/descriptions; complex diagrams have natural captions/prose/semantic descriptions without visible "Text equivalent" labels; screenshots are current, redacted, and accessible; missing captures are listed for the screenshot request list.
- [ ] Supported versions are accurate; deprecations and migrations are labeled; stale pages are identified.
- [ ] External references are verified, with dead or deprecated links and version mismatches recorded.
- [ ] Named technologies, frameworks, libraries, databases, platforms, protocols, standards, APIs, and services are linked to official docs/specs/repos where the docs discuss them; toolchain/technology tables include docs links or linked names. Missing external links for named stack elements are recorded.
- [ ] External link coverage is compared against an external-link map from dependencies/config/code/planning; systematically unlinked core technologies are a High finding.
- [ ] Safety review covers secrets, risky commands, and attribution.
- [ ] Coverage comparison maps docs to personas, topics, and use cases; a topic inventory and content matrix exist or are recommended.
- [ ] A feedback loop exists or is recommended: docs issue process, analytics and search review, and ownership.

## Audit Report

Write `08-review.md` for parent quality assurance covering evidence spot-checks, coverage and limitations, and reviewer disagreements. Write `09-report.md` as the final audit report with these headings:

1. Executive Summary and Readiness
2. Scope, Method, and Limitations
3. Scorecard
4. Top Actions
5. Findings by Severity
6. Persona, Topic, and Use-Case Coverage
7. Per-Form Observations, Formatting Richness, and External Link Coverage
8. Visual Assets and Screenshot Requests
9. Verification Evidence
10. Recommended Next Path
11. Appendix: Sources and Inventory

- **Scorecard table:** Dimension, Rating (Pass, Partial, Fail), Evidence (finding IDs), Confidence.
- **Readiness summary:** Overall rating, blocker and high finding counts, top three to five actions, largest coverage gaps, and confidence limits.
- **Top actions:** Rank by severity and impact. State the action, related findings, expected outcome, suggested path (quick edit or migration), and effort. Prefer a few concrete actions over a long list.

## Boundary and Handoff

- Audit first; do not mix assessment with editing. Move into editing only when the user's selected path changes from audit to update or migration.
- Choose the handoff per finding or group, not necessarily one route for the whole audit:
  - Targeted fixes with sound structure: [update-existing-docs.md](update-existing-docs.md).
  - Legacy or structural problems, mixed forms, or form-first IA needing persona sub-sites: follow [generate-from-scratch.md](generate-from-scratch.md) with the [migrate-existing-docs.md](migrate-existing-docs.md) supplement.
  - No useful docs exist: [generate-from-scratch.md](generate-from-scratch.md).
  - A mixed audit can route some findings through update and others through migration; record the routing decision.
- Reuse audit artifacts as inputs for the next run: inventory, OpenSpec/code signals, personas and use cases, findings, and report IDs. Confirm with the user whether to continue in the same workspace or start a new run; reuse the resolved scratch root.
- If the user asks for fixes during an audit, finish and deliver the findings first, then confirm scope for edits.
