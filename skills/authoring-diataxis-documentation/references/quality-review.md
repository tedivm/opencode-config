# Quality Review

## Contents

- Review gates
- Independence and subagent roles
- Severity and verdicts
- Page checklist
- Form-specific checks
- System-level checks
- Migration checks
- Review workflow
- Acceptance criteria
- Final review report

## Review gates

Run review after each authoring or migration wave and again before handoff. A page is not done because it exists; it is done when it passes the relevant gates.

| Gate                                  | Question                                                                                                                                                               | Evidence                                                                                                                                                         |
| ------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Topic and understanding coverage      | Does the topic inventory cover planning/OpenSpec/code/tickets, and does every substantive topic have a real Understand page?                                           | Topic inventory, matrix Understand cells, explanation count, written reasons for omissions                                                                       |
| Form and compass                      | Does the page serve one primary Diátaxis need and use the right form?                                                                                                  | Page structure, titles, content moves, form guide checklist                                                                                                      |
| Voice and style                       | Does it sound and behave like that form for these personas, and are form voices kept distinct?                                                                         | `voice-and-style.md`, dedicated `voice-<form>.md`, form guide, edited excerpts                                                                                   |
| Formatting and richness               | Does the page use the right structure—tables, useful diagrams, callouts, code, comparisons—and stay concise, with explanations conceptual rather than spec-like?       | Format audit against `formatting-and-structure.md`, explanation reference-creep checks, sample pages revised by an independent editor                            |
| Technical accuracy                    | Are commands, APIs, UI labels, defaults, constraints, and versions true?                                                                                               | Repo paths, tests, command output, authoritative external docs                                                                                                   |
| External links and named technologies | Are named technologies, standards, protocols, frameworks, libraries, platforms, and services linked to verified official docs/specs/repos—not just described in prose? | External-link map, page samples, URL checks, `cross-linking.md` external-reference rules                                                                         |
| Persona and use-case coverage         | Does the content cover the matrix's high-priority needs?                                                                                                               | Gateway links, matrix rows, content review                                                                                                                       |
| Cross-links and navigation            | Can each persona find the page and move to adjacent forms?                                                                                                             | Link checker or audit, gateway reciprocal links, no orphans                                                                                                      |
| Accessibility and plain language      | Is it usable by people with different abilities, devices, and language backgrounds?                                                                                    | Headings, link text, tables, alt text, reading level, terminology                                                                                                |
| Visuals                               | Do diagrams, SVGs, and screenshots clarify accurately and accessibly—and are they useful rather than redundant (with no missing useful diagram)?                       | Natural captions and accessible descriptions (prose/semantic markup, no "Text equivalent" labels), verified render, current screenshots, screenshot request list |
| Migration and URL safety              | Were content, URLs, redirects, and history preserved?                                                                                                                  | Migration map, redirect checks, build output, diff review                                                                                                        |
| Project conventions                   | Does it follow the repository's framework, style, and lint rules?                                                                                                      | Build/lint output, project style guide                                                                                                                           |

Project conventions take precedence for formatting, navigation, and component syntax. Diátaxis principles and factual accuracy are not superseded by convention; if a convention conflicts, record the deviation and rationale in `06-decisions.md`.

## Independence and subagent roles

For multi-page work and all migrations:

- Use at least one reviewer who did not write the pages.
- Split heavy reviews across focused subagents: topic/understanding coverage, form/compass, voice, **formatting and richness**, technical verification, **external-link coverage**, link/persona coverage, and migration/URL safety.
- Give reviewers the relevant scratch plan, topic inventory, form guide, **dedicated `voice-<form>.md` guides**, universal voice guide, formatting guide, cross-linking guide, and source evidence. When reviewing multiple forms, assign voice review per form (or have the voice editor review each form against its own guide) so overlap is visible.
- Reviewers write findings to `reviews/<scope>.md`; the parent consolidates them into `08-review.md` and fixes or assigns fixes.
- Re-review every blocker and every high-severity fix.

Reviewers are read-only except for their review file. They do not silently rewrite the work.

## Severity and verdicts

| Severity | Meaning                                               | Examples                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| -------- | ----------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Blocker  | Must fix before handoff                               | Factually dangerous command, invented API, broken setup step, deleted content, broken URL without redirect, wrong form that misleads users                                                                                                                                                                                                                                                                                                                                                                                                      |
| High     | Fix before handoff or record explicit user acceptance | Missing persona gateway for a primary persona, major use case uncovered, **major topic with no Understand page**, **persona gateway reduced to a low-level fact dump with no high-level overview**, **systematic omission of external links for core technologies/standards across stack/architecture/reference pages**, **major explanation turned into a dense spec-like reference dump**, **form voices collapsed/indistinguishable across forms**, broken cross-links, tutorial without prerequisites, reference missing required parameter |
| Medium   | Fix in this wave when feasible                        | Mixed form section, voice drift, vague link text, isolated missing external link for a named technology/standard, weak decision point, **sets of parallel facts left as mega-bullets instead of tables**, **missing useful diagram where relationships/state/flow would be clearer visually**, **redundant diagram repeating steps/table**, **reference creep/spec-like density in an explanation**, **visible "Text equivalent" or similar compliance labels**, overly long/restated prose                                                     |
| Low      | Track or fix opportunistically                        | Minor wording, heading consistency, optional example improvement                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |

Verdict per page or scope:

- **Pass** — no blockers or high findings.
- **Pass with fixes** — only medium/low findings, or high findings already fixed and re-checked.
- **Fail** — one or more open blockers/high findings or an unverified core claim.

Do not mark a page pass solely because the build succeeds.

## Page checklist

Apply to every content page and persona gateway:

- [ ] The page has one obvious primary purpose and form; mixed material has been split or linked out.
- [ ] The page serves a topic from the inventory; a major topic has its own Understand page, not only a mention in another form.
- [ ] The title matches the form and the user need.
- [ ] The opening sentence tells the reader what the page does, for whom, and what they get.
- [ ] The voice matches the chosen form's dedicated `voice-<form>.md`, the personas' vocabulary and prerequisites; it does not blend tutorial/how-to/reference/explanation voices.
- [ ] Prose is plain and direct: uses `is`/`are`/`has` instead of inflated copulatives; no significance/legacy puffery, inflated vocabulary clusters, vague attribution or association, rhetorical negative parallelisms, forced triads, boilerplate "challenges/future outlook" endings, or empty source hedging.
- [ ] Formatting is restrained: sentence-case headings, no emoji in headings/prose, no bold-as-heading abuse, and em dashes used sparingly.
- [ ] The page matches the content's shape: tables for parallel facts/options/toolchains, steps for procedures, diagrams for flow/state/relationships/boundaries, callouts for warnings, fenced code for examples. See [formatting-and-structure.md](formatting-and-structure.md).
- [ ] The page is scannable and concise: short paragraphs (mostly 1–3 sentences), meaningful headings, no mega-bullets or unbroken prose walls, no restated intro/summary, no copied skill-instruction density.
- [ ] Explanations stay conceptual: no reference creep (exhaustive fields/defaults/validation tables/error catalogs) and no spec-like density; exact details are linked in reference.
- [ ] Prerequisites and scope limits are explicit.
- [ ] All internal links point to real pages or anchors; all external links are relevant and verified.
- [ ] Named technologies, frameworks, libraries, databases, platforms, protocols, standards, APIs, and external services are linked to official docs/specs/repos—on first useful mention, in a toolchain/reference table with a Docs column, or in an External references section. No named stack element is left as unlinked prose or a bare name when a stable official source exists.
- [ ] **Who this is for** uses `../index.md` for the owning persona gateway and `../../<other-persona>/index.md` for secondary gateways, and the page has a Related block for existing adjacent forms.
- [ ] **Prerequisites** are linked in the footer when they are not already linked in a prerequisite section, and scope limits are explicit.
- [ ] It is reachable from its persona sub-site gateway and navigation; shared pages are linked from every serving gateway.
- [ ] Every technical claim, command, value, label, and example is verified from OpenSpec/code/tests or current authoritative docs, or clearly labeled as illustrative.
- [ ] No placeholders, TODOs, scratch paths, local absolute paths, secrets, or unreviewed assumptions remain.
- [ ] Reader-facing prose does not leak internal documentation machinery (`index.md`, `docs/` paths, "sub-site", "use-case matrix", link-plan files) unless the reader needs the path to operate the product.
- [ ] Headings form a logical hierarchy; tables and code blocks render correctly.
- [ ] Link text is descriptive; images have alt text; instructions do not rely on color, shape, or position alone.
- [ ] Visuals follow [visuals-and-diagrams.md](visuals-and-diagrams.md): useful medium, accurate labels, natural caption and accessible description (prose or semantic markup—no visible "Text equivalent" label), accessible SVG, light/dark legibility (transparent background or paired variants with contrast), and no fabricated screenshots. Diagrams pass the usefulness test in both directions: no missing useful visual, no redundant restatement of steps/table.
- [ ] Screenshots are current, redacted, legible, and matched to the documented UI; pending captures are in `findings/screenshot-requests.md` with accurate status, and temporary visuals are visibly labeled.
- [ ] Terminology is consistent with the project glossary and the rest of the changed docs.
- [ ] Project checks (build, lint, link check, tests) were run or a reason is recorded.

## Form-specific checks

Load the form guide for the detailed checklist. At minimum:

**Tutorial**

- [ ] It is a complete, reliable learning experience with a visible result early and often.
- [ ] It states what the learner will build and what prerequisites they need.
- [ ] Steps are concrete, ordered, and use the tutorial voice ("we…").
- [ ] Each step has an expected result or verification cue.
- [ ] Options, alternatives, and extended explanations are omitted or linked.
- [ ] It has been tested end to end in the supported environment, or untested status is reported.

**How-to guide**

- [ ] The title and opening name a real user goal ("How to…").
- [ ] It assumes a competent user and states only necessary prerequisites.
- [ ] Steps are action-oriented and include decision points, verification, and cleanup where relevant.
- [ ] It does not teach concepts or list every option; it links to reference and explanation.
- [ ] Safety warnings and irreversible actions are clear.
- [ ] Commands and UI paths were verified against the current product.

**Reference**

- [ ] It describes the machinery neutrally and completely for its scope.
- [ ] Structure mirrors the product's actual structure and naming.
- [ ] Sets of parallel facts—toolchains, versions, capabilities, options, limits, errors, commands—are tables or structured entries, not prose bullets or narrative.
- [ ] Signatures, parameters, types, defaults, constraints, errors, and version notes are accurate.
- [ ] Descriptions are factual; procedures and conceptual discussion are linked, not embedded.
- [ ] Examples are short, accurate, and clearly separate from normative description.
- [ ] Generated vs hand-written content boundaries are clear if both exist.
- [ ] If generated leaf pages cannot render a footer, they are reached through a hand-written reference hub or gateway and the exemption is recorded in `06-decisions.md` and `07-link-plan.md`.

**Explanation**

- [ ] The page answers a bounded "why" or "tell me about" question and corresponds to a topic in the inventory; title is natural, not a default "About…" formula.
- [ ] It provides context, design rationale, tradeoffs, alternatives, and implications.
- [ ] It is discursive and reflective, not a disguised procedure or API/spec dump.
- [ ] It stays conceptual: exhaustive fields, defaults, validation rules, schemas, and error catalogs are in reference and linked—not reproduced; paragraphs are readable, not spec-like density.
- [ ] It is structurally rich where the material calls for it: short paragraphs plus at least one useful diagram, table, comparison, annotated flow, or callout on a substantial page; no prose wall.
- [ ] Non-obvious flows, state machines, boundaries, and relationships have a useful diagram plus short explanation; simple linear steps or relationships already clear from text/table are not forced into a redundant diagram.
- [ ] It distinguishes shipped behavior from planned/future or retired design; rationale and history are verified.
- [ ] Opinions and uncertainty are framed as such; claims are supported.
- [ ] Links lead to tutorials/how-to/reference for practice and exact facts, including same-topic cross-form links.
- [ ] The scope ends deliberately rather than absorbing adjacent topics.

**Persona gateway**

- [ ] It is the sub-site home at `docs/<persona-slug>/index.md` and describes a real role/context and what documentation helps them do.
- [ ] It opens with a high-level `Overview` that gives this persona a system mental model: responsibilities, main parts they touch, key boundary/concept, and links to core Understand pages.
- [ ] The overview is orientation, not a low-level fact dump: no toolchain versions, config/endpoint tables, migration mechanics, or long constraint lists. Those live in Reference/Understand pages.
- [ ] It omits authoring metadata and evidence/status notes (`Status: assumed`, source research, matrix/workspace paths) from reader-facing content.
- [ ] Its main sections are `Learn`, `Do`, `Reference`, and `Understand`, with only sections that have real pages; no empty headings, placeholder links, or use-case table.
- [ ] Each section lists every page of that form serving the persona, including shared pages in another persona sub-site, with outcome-oriented link text or a short description.
- [ ] It does not add a separate `Start here` list or a published use-case matrix; use cases stay in planning records and the content matrix.
- [ ] Every linked page exists and links back to the owning gateway (`../index.md` from a form page).
- [ ] It is wayfinding, not a duplicate tutorial, reference, or explanation.
- [ ] Related/handoff personas link with correct cross-persona paths (`../<other-persona>/index.md`).

## System-level checks

- [ ] Every front-end and system-level persona category was considered; non-applicable categories have reasons.
- [ ] Each primary persona has at least one current need section linking to a live page.
- [ ] The topic inventory covers planning docs, OpenSpec, code/tests, open and closed tickets, and existing docs; planned/future and retired topics are separated from shipped coverage.
- [ ] Every substantive topic has all four forms represented or a written reason one has no distinct job; every major topic has a real Understand page. Explanations are spread across topics/personas, not a token handful.
- [ ] The content matrix covers priority topics and use cases; gaps are explicit and prioritized.
- [ ] No page exists without a persona/topic/use case or explicit artifact classification.
- [ ] Formatting richness is reviewed across the set: useful diagrams/tables appear where material requires them and redundant diagrams are removed; sets of facts are tables; no mega-bullets/prose walls dominate.
- [ ] Form voices are distinct across the set; separate form-specialized writers were used, and a voice review against each dedicated `voice-<form>.md` found no collapsed generic voice.
- [ ] Explanations were reviewed for reference creep and spec-like density; exhaustive rules/tables live in reference and explanations remain conceptual and readable.
- [ ] Persona gateways were all checked for high-level overviews, no fact dumps, and no leaked authoring metadata.
- [ ] Every persona sub-site at `docs/<persona-slug>/` has an `index.md` gateway; form directories exist only under personas with real pages; no empty directories were scaffolded.
- [ ] Shared pages have one canonical owner; other gateways link across rather than duplicating full content.
- [ ] A dedicated cross-linking pass was completed before review: gateways, footers, prerequisites, adjacent forms, cross-persona links, external references, and generated hubs.
- [ ] Navigation exposes the docs home, persona sub-sites/gateways, and form sections without dead ends.
- [ ] The docs home is a product-first portal entry: its hero/tagline describes the product; a plain-language "What is `<product>`?" section explains what it is, who it is for, and what people do with it; a compact core-ideas table (and simple flow diagram where useful) orients newcomers; then persona cards/sections, need orientation, and concrete example article links route readers. Each role heading/card title links to that persona's overview gateway. It is not a role-only directory, a tech-stack page, marketing copy, or a flat link list.
- [ ] New pages use the persona sub-site structure; legacy URLs are redirected, rewritten in place, or preserved by an approved link-only stub.
- [ ] Generated API reference and hand-written reference do not contradict each other; generated leaf pages are reachable from a hub/gateway and exemptions are recorded.
- [ ] Version badges or applicability statements are accurate where the docs are versioned.
- [ ] External references are authoritative, current enough, and not solely responsible for essential operating instructions. Named technologies/standards from the discovery external-link map are linked on the pages that discuss them; systematic omission is a review finding.
- [ ] Toolchain/technology tables include an official Docs/reference link column or linked names; architecture/explanation pages link the technologies they rely on rather than mentioning them bare.
- [ ] Visual assets are stored in docs paths, not scratch; diagrams render in the docs build; screenshots/requests are current; shared visuals are not duplicated across persona sub-sites.
- [ ] Diagrams pass the usefulness test in both directions: no missing useful diagram for non-obvious flow/state/relationships, and no redundant diagram repeating steps/table/prose. Visible "Text equivalent" labels are removed; captions/prose/accessible markup carry meaning naturally.

## Migration checks

In addition to the system-level checks:

- [ ] Every migration-map row is completed or explicitly deferred with a reason.
- [ ] Unique content from legacy pages survives in the correct form; no silent loss.
- [ ] Splits and merges have a source-to-target trace; contradictions were resolved with evidence.
- [ ] Old URLs resolve through redirects, remain at an in-place rewrite, or resolve via an approved minimal link-only stub; no full content is duplicated at two URLs.
- [ ] Internal links, persona sub-site gateways, nav, search entries, and external inbound links were updated.
- [ ] Moved tracked files used `git mv` where redirects exist; history remains traceable.
- [ ] No files were deleted or renamed without required approval.
- [ ] The pilot slice was validated before the remaining waves.
- [ ] Build, link checks, and redirect checks pass after the final wave.

## Review workflow

1. Parent creates or uses the resolved run workspace and completes the dedicated cross-linking pass before review.
2. Independent reviewers load the relevant guides and evidence, then write their files under `reviews/`. Review is analysis/verification, so run reviewers on the session model (`deepseek-v4.1-flash` unless the user set another). If fixing a finding requires substantive prose rewriting, delegate it to a `glm-5.3-flash` subagent; reviewers do not rewrite pages.
3. Parent consolidates findings into `08-review.md` with severity, owner, and resolution. Deduplicate repeated findings.
4. Parent or assigned writers fix blockers and highs first, then mediums. Low findings may be deferred with a recorded reason. Technical/link/structural fixes may be done by the parent; any substantive prose rewrite goes to a `glm-5.3-flash` subagent.
5. Reviewer re-checks the specific fixes; parent marks each resolved finding with evidence.
6. Parent runs all project checks and records the commands and outcomes in `09-report.md`.
7. Any unresolved blocker/high finding requires user acceptance before handoff. State it plainly in the final report.

Suggested project checks (use what the repository provides; do not install tooling unasked):

```bash
# examples only; replace with the project's actual commands
npm run docs:build
npm run docs:lint
npm run test:docs
# search changed docs for leaked scratch paths/placeholders
grep -RInE 'diataxis/|drafts/|findings/|TODO|TBD|PLACEHOLDER' docs/
```

If no link checker exists, use an independent subagent to enumerate and verify every changed internal link and anchor. Record that manual check. If no docs framework or build commands exist, do not install dependencies or scaffold a site without approval: publish plain Markdown with relative links, verify links/anchors independently, and record build/link checks as "not available — reason" in the brief and report.

## Acceptance criteria

Handoff requires:

- No open blocker or high finding without explicit user acceptance.
- All required personas have sub-sites/gateways and topic/use-case coverage for the agreed scope.
- The topic inventory covers planning, OpenSpec, code/tests, tickets, and existing docs; every major topic has a real Understand page or a recorded, accepted reason otherwise.
- Every changed page has one primary form, follows its dedicated form voice guide, passes the form checklist, and uses appropriate structured formatting where the material calls for it. Form voices remain distinct, with separate writers per form on multi-form work.
- All new or rewritten user-facing prose was produced by `glm-5.3-flash` subagents; research/verification/review stayed on the session model, and post-review prose edits were delegated to the prose model rather than written on DeepSeek.
- Explanations remain conceptual and readable with no reference creep or spec-like density; exhaustive rules live in reference.
- Persona gateways have high-level overviews and contain no low-level fact dumps or authoring metadata.
- The docs home explains what the product is in user-facing terms and orients core concepts before routing by role/need; it is neither a role-only directory nor a tech-stack/marketing page.
- All internal links and anchors resolve; no orphan changed pages; gateways and pages link reciprocally; same-topic cross-form links, cross-persona links, and shared-page ownership are correct; generated hubs/exemptions are recorded.
- Every changed technical claim has evidence from OpenSpec/code/tests or current authoritative docs, or is marked as unverified and excluded from published text.
- Visuals are accurate, useful (neither missing where needed nor redundant), naturally captioned, accessibly described without visible "Text equivalent" labels, and verified; screenshots are current or tracked; no fake screenshots or unlabeled temporary images remain.
- External links are verified and relevant, and named technologies/standards are linked to official docs/specs/repos rather than left unlinked in prose or tables.
- Docs build/lint/link checks pass, or unavailable/skipped checks and reasons are recorded with the plain-Markdown fallback.
- Scratch workspace is outside docs, unlinked, and not staged/committed; its resolved path is recorded in the report.
- `09-report.md` lists what changed, what was verified, gaps, assumptions, and approvals still needed.

## Final review report

Use this structure in `reviews/` and summarize it in `08-review.md` / `09-report.md`:

```markdown
# Review — <scope>

- Reviewer:
- Date:
- Inputs reviewed:
- Verdict: pass | pass with fixes | fail

## Findings

| ID  | Severity | Location | Issue | Evidence | Required fix | Status |
| --- | -------- | -------- | ----- | -------- | ------------ | ------ |

## Coverage and richness

- Topic inventory reviewed against published pages:
- Topics without an Understand page:
- Form counts (Learn / Do / Reference / Understand):
- Formatting/richness findings:

## Checks run

| Check | Command or method | Result |
| ----- | ----------------- | ------ |

## Gaps and assumptions

- ...

## Re-check

- ...
```
