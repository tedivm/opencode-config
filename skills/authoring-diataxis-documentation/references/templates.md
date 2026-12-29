# Templates

Copy these into the run workspace or use them as the skeleton for published pages. Adapt headings to the project's docs framework and style guide, but do not merge Diátaxis forms. Replace every angle-bracket placeholder before publishing.

**Templates are structural scaffolds, not content formulas.** Delete sections that do not serve the page, vary the format with the material (tables for toolchains/options/comparisons, diagrams only where they genuinely clarify, callouts for warnings, code blocks for examples), and keep human prose concise. A page that fills every template slot with bullet paragraphs will read like a checklist. Load the form guide and dedicated `voice-<form>.md` guide before writing. See [formatting-and-structure.md](formatting-and-structure.md) and [voice-and-style.md](voice-and-style.md).

**Astro Starlight adaptation:** add a frontmatter `title:` to every page and omit the duplicate body H1 that Starlight renders automatically; convert prose/footer links from relative `.md` paths to Starlight doc routes (`/deployer/how-to/<slug>/`). Keep the same sections, footer fields, and relationship structure. See [starlight-and-preview.md](starlight-and-preview.md).

## Contents

- Scratch templates
- Docs home / persona directory
- Persona gateway
- Tutorial
- How-to guide
- Reference
- Explanation
- Related links block
- Review finding
- Final report

## Scratch templates

### `00-brief.md`

```markdown
# Documentation Brief — <task name>

- Date:
- Mode: generate | update | migrate | audit | single page
- Goal:
- In scope:
- Out of scope:
- Repo root:
- Docs root (or authoritative root; secondary roots):
- Docs framework / build command:
- Lint / link / test commands:
- Existing conventions:
- Existing personas or planning inputs:
- Planning docs / architecture / wireframes / design sources:
- OpenSpec paths and other sources:
- Ticket tracker and coverage:
- User approvals and constraints:
- Known sources:
- Resolved scratch root (harness/project-specified, else `./tmp`):
- Run workspace (absolute):
- Scratch root inside repo? yes | no
- If inside repo, ignored? yes | no — action:
- Subagent models: prose = `opencode-go/glm-5.3-flash`; research/verification/review = session model (`deepseek-v4.1-flash` unless user set another)
```

### `01-inventory.md`

```markdown
# Documentation Inventory

| Path / URL | Title   | Current form guess                                                       | Summary    | Apparent personas | Apparent use cases | Issues                                 | Proposed action                                                 |
| ---------- | ------- | ------------------------------------------------------------------------ | ---------- | ----------------- | ------------------ | -------------------------------------- | --------------------------------------------------------------- |
| <path>     | <title> | tutorial / how-to / reference / explanation / mixed / artifact / unknown | <one line> | <slug or ?>       | <outcome or ?>     | <mixed, stale, broken link, duplicate> | keep / update / split / merge / move / archive (needs approval) |

## Navigation and URL notes

- Nav structure:
- URL patterns:
- Redirect mechanism:
- Build/link check results:
- Orphans or duplicates:
```

### `02-code-signals.md`

```markdown
# Product Signals

## Planning and concept sources

- Planning docs, architecture/concept notes, frontend designs, wireframes, walkthroughs inspected:
- Extracted topics, mental models, boundaries, state machines, tradeoffs:
- Planned vs shipped vs retired cautions:

## OpenSpec and code sources

- OpenSpec specs/change proposals/designs inspected:
- Code, tests, schemas, and manifests inspected:
- Spec/code disagreements or gaps:

## External technologies and standards

| Technology / standard | Version / scope | Official docs / spec / repo URL       | Verified? | Pages to link |
| --------------------- | --------------- | ------------------------------------- | --------- | ------------- |
| <PostgreSQL>          | <17>            | <https://www.postgresql.org/docs/17/> | yes/no    | <path>        |

## Ticket tracker signals (open and closed)

- Tracker and inference source (git remote, CONTRIBUTING, issue templates, links):
- Query/method and coverage (states, labels, date range, sample limits):
- Open issues/themes:
- Closed issues/themes (historical pain points, workarounds, fixes, terminology):
- Relevant issue links/numbers:
- Privacy notes (what not to publish):

## Visual opportunities

- UI screens/states needing screenshots:
- Flows, structures, or states needing Mermaid/SVG diagrams:
- Existing visual assets and their staleness:

## Surfaces

| Surface | Entry point / path | Capability   | Evidence                  | Likely personas / use cases |
| ------- | ------------------ | ------------ | ------------------------- | --------------------------- |
| UI      | <path>             | <capability> | <test, component, schema> | <candidate>                 |

## Roles and permissions

- ...

## Configuration and defaults

- ...

## Install / deploy / upgrade / operations

- ...

## Known limitations, failure paths, and constraints

- ...

## Evidence gaps

- ...
```

### `03-personas.md`

```markdown
# Personas

## Coverage decisions

| Category                                       | Applicable? | Reason / evidence |
| ---------------------------------------------- | ----------- | ----------------- |
| Front-end end users                            | yes/no      | ...               |
| Front-end admins/editors/analysts              | yes/no      | ...               |
| Application developers / integrators           | yes/no      | ...               |
| Deployers / platform / SRE / operators         | yes/no      | ...               |
| Maintainers / contributors / release engineers | yes/no      | ...               |
| Security / compliance / support / evaluators   | yes/no      | ...               |
| Automation / CI / machine consumers            | yes/no      | ...               |

## Personas

### <Name> (`<slug>`)

- Group: front-end | system-level
- Priority: primary | secondary | out-of-scope
- Status: assumed | partially-verified | verified
- Evidence:
- Context and environment:
- Goals:
- Constraints and pain points:
- Existing knowledge and vocabulary:
- Accessibility / localization / device constraints:
- Triggers:
- Success looks like:
- What they need from docs:
- What they do not need:
- Related personas / handoffs:
- Open questions:
```

### `04-use-cases.md`

```markdown
# Topics and Use Cases

## Topic inventory

| Topic | Status | Sources | Reader question | Personas | Learn | Do | Reference | Understand | Priority | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| <Topic> | shipped / planned / retired / future | <planning, OpenSpec, code, tickets> | <reader question> | <persona slugs> | <candidate> | <candidates> | <candidates> | <candidates> | P0/P1/P2 | <gaps> |

## <Persona name> (`<slug>`)

| ID   | Topic   | Use case (outcome)                    | Trigger | Frequency / criticality                  | Evidence | Success test           | Forms needed (all four by default)             | Priority |
| ---- | ------- | ------------------------------------- | ------- | ---------------------------------------- | -------- | ---------------------- | ---------------------------------------------- | -------- |
| UC-1 | <topic> | <As a ..., I need to ... so that ...> | <when>  | <high/med/low · critical/important/nice> | <source> | <what proves it works> | T / H / R / E (reason if a form is not-needed) | P0/P1/P2 |

## Gaps and conflicts

- ...
```

### `05-content-matrix.md`

```markdown
# Content Matrix

Legend: `needed`, `planned`, `drafted`, `exists`, `needs-update`, `not-needed`, `not-applicable`.
Cell format: `<status> <persona-subsite>/<form>/<slug>.md` in backticks (for example needed `deployer/tutorials/deploy.md`, or `not-needed` with a reason in Notes).

## <Persona name> (`<slug>`)

| ID  | Topic   | Use case / reader question | Learn (Tutorial)                | Do (How-to)                  | Reference                        | Understand (Explanation)           | Priority | Notes                       |
| --- | ------- | -------------------------- | ------------------------------- | ---------------------------- | -------------------------------- | ---------------------------------- | -------- | --------------------------- |
| T-1 | <topic> | <outcome/question>         | needed `deployer/tutorials/...` | needed `deployer/how-to/...` | planned `deployer/reference/...` | planned `deployer/explanation/...` | P0       | Owning sub-site: `deployer` |

## Coverage review

- Topics from inventory not covered:
- Topics with no Understand page:
- P0/P1 gaps:
- Orphan pages / personas:
- Same-form duplicates (not cross-form coverage):
- Shared pages and owning persona sub-sites:
- Formatting/richness plan:
- Wave order:
```

### `06-decisions.md`

```markdown
# Decisions and Open Questions

## Decisions

| ID  | Date   | Decision   | Rationale  | Alternatives rejected | Owner        | Revisit if  |
| --- | ------ | ---------- | ---------- | --------------------- | ------------ | ----------- |
| D-1 | <date> | <decision> | <evidence> | <alternative>         | <agent/user> | <condition> |

## Assumptions

- A-1: <assumption> — status, impact if wrong.

## Open questions for the user

- Q-1: <question> — blocking? yes/no.

## Approvals

- <date>: <who approved what, e.g. delete, URL break, scope change>.
```

### `07-link-plan.md`

```markdown
# Link Plan

| ID  | Source                       | Target / relation                  | Type          | Required | Bidirectional? | Owner  | Status  |
| --- | ---------------------------- | ---------------------------------- | ------------- | -------- | -------------- | ------ | ------- |
| L-1 | `<persona>/index.md`         | `<persona>/how-to/<slug>.md`       | persona       | yes      | yes            | parent | planned |
| L-2 | `<persona>/how-to/<slug>.md` | `<persona>/reference/<slug>.md`    | adjacent      | yes      | no             | parent | planned |
| L-3 | `<persona>/how-to/<slug>.md` | `https://...`                      | external      | optional | no             | parent | verify  |
| L-4 | `<other-persona>/index.md`   | `<owner-persona>/how-to/<slug>.md` | cross-persona | yes      | yes            | parent | planned |

## Redirects for moved URLs

| Old URL | New URL | Redirect mechanism | Verified? |
| ------- | ------- | ------------------ | --------- |
| ...     | ...     | ...                | ...       |
```

### `findings/screenshot-requests.md`

```markdown
# Screenshot Requests — <task> — <run-id>

| ID     | Target page and location                  | Screen / route | Role and account state | Data / state to show | Viewport, theme, locale | Crop / annotations | Redaction / privacy | Target filename                      | Alt-text intent                   | Priority | Status    | Notes            |
| ------ | ----------------------------------------- | -------------- | ---------------------- | -------------------- | ----------------------- | ------------------ | ------------------- | ------------------------------------ | --------------------------------- | -------- | --------- | ---------------- |
| SR-001 | `docs/<persona>/how-to/<page>.md`, step 3 | `/route`       | <role/account/fixture> | <state>              | <width/theme/locale>    | <crop/arrows>      | <redactions>        | `docs/assets/screenshots/<name>.png` | <what the screenshot must convey> | P0       | requested | <blocking notes> |
```

Statuses: `requested`, `provided`, `placed`, `declined`, `not-needed`. See [visuals-and-diagrams.md](visuals-and-diagrams.md).

### `08-review.md`

```markdown
# Consolidated Review

- Scope:
- Reviewers / files:
- Verdict: pass | pass with fixes | fail

| ID  | Severity | Location   | Issue | Source review | Owner  | Fix | Status | Re-checked |
| --- | -------- | ---------- | ----- | ------------- | ------ | --- | ------ | ---------- |
| R-1 | Blocker  | `docs/...` | ...   | `reviews/...` | parent | ... | open   | no         |

## Waived findings (user accepted)

- ...

## Coverage and richness

- Topics without Understand pages:
- Form counts (Learn / Do / Reference / Understand):
- Formatting/richness findings:
- Gateway overview findings:

## Checks run

| Check | Command / method | Result |
| ----- | ---------------- | ------ |
| ...   | ...              | ...    |
```

### `09-report.md`

```markdown
# Documentation Report — <task>

## Outcome

- Mode:
- Summary:
- Docs root(s):
- Scratch root:
- Run workspace:
- Subagent models: prose = `opencode-go/glm-5.3-flash`; research/verification/review = session model (`deepseek-v4.1-flash` unless user set another)

## Changes

### Created

- `path` — form, personas, use cases

### Updated

- `path` — what changed and why

### Moved / split / merged / archived

- `old` → `new` — reason, redirect status, approval

## Coverage

- Personas considered / added / changed:
- Topics in inventory / covered / missing:
- Use cases covered:
- Form counts (Tutorial / How-to / Reference / Explanation):
- Topics without an Understand page (and reasons):
- Matrix gaps left open (priority and reason):
- Shared pages and owning persona sub-sites:
- Personas/forms not applicable:

## Formatting and richness review

- Pages with tables/diagrams/callouts/comparisons:
- Pages still prose/bullet-heavy:
- Gateway overviews checked (no fact dumps/authoring metadata):
- Docs home checked (product-first intro, core ideas, role/need routing; no role-only/tech-stack/marketing):
- External links checked (named technologies/standards linked to verified official docs/specs/repos; unlinked stack elements):
- Human-prose concision findings:

## Cross-link coverage

- Gateways and their Learn/Do/Reference/Understand sections updated:
- Page footers / prerequisites / adjacent-form links:
- Cross-persona links:
- External links added/verified (named technologies/standards covered from external-link map):
- Generated-reference exemptions:
- Link check result:

## Visuals and screenshot requests

- Mermaid/SVG visuals added or updated:
- Screenshots added, replaced, or removed:
- Temporary visuals and request IDs:
- Requests `provided` / `declined` / `not-needed` / outstanding:
- Visual verification performed:

## Verification

| Check                                                         | Result                            |
| ------------------------------------------------------------- | --------------------------------- |
| Build                                                         | pass/fail/not available — details |
| Link check                                                    | ...                               |
| Lint/tests                                                    | ...                               |
| Manual review                                                 | ...                               |
| Technical source checks (OpenSpec, code/tests, external docs) | ...                               |

## Assumptions, gaps, and approvals still needed

- ...

## Suggested next steps

- ...
```

## Docs home / persona directory

Use this for the portal entry at `<docs-root>/index.md`. In Starlight, `index.mdx` with `template: splash` and cards is a strong option. The hero/tagline should describe the product, and the page should explain what the product is before presenting role cards. Each role card includes who the persona is plus example articles.

```markdown
# <Product> Documentation

<Hero or lead: what the product is and what this documentation helps readers do.>

## What is <Product>?

<Two or three short paragraphs in plain user-facing terms: what the product is,
who it is for, what people do with it, and why it exists. No tech-stack list or
marketing copy.>

## Core ideas

| Concept       | What it means                                                                       |
| ------------- | ----------------------------------------------------------------------------------- |
| **<Concept>** | <One-sentence definition a newcomer understands.> See [<Explanation title>](route). |

<Optional: one simple diagram of how the product works, with a natural caption and accessible description in surrounding prose or semantic markup—no visible "Text equivalent" label.>

## Start by role

### [<Persona name>](<persona gateway route>)

<Who this persona is: role, environment, goal, or constraint in one or two sentences.>

**Start with:** [<Example tutorial>](route) · [<Common task guide>](route) · [<Reference or explanation>](route)

### [<Next persona name>](<persona gateway route>)

<Who this persona is.>

**Start with:** [<Example article>](route) · [<Example article>](route)

## Find the right kind of help

- **Learn** — [<Representative tutorial>](route) for a guided first success.
- **Do** — [<Representative how-to>](route) for a real task.
- **Reference** — [<Representative reference>](route) for exact facts.
- **Understand** — [<Representative explanation>](route) for concepts and tradeoffs.
```

Do not open with a role directory and never explain what the product is. Do not describe a persona only as a list of product features, link pages that do not exist, or expose internal authoring terms and file names in the portal text. Keep the product introduction and role cards short and make the example links real, reader-facing article titles.

In Astro Starlight, `template: splash` plus `CardGrid`/`Card` or `LinkCard` from `@astrojs/starlight/components` gives each role a richer card with its description and example links. **Each role's header/title must link to its persona overview (gateway home)**, e.g. `<Card title='<a href="/contributor/">Contributor</a>'>` for Starlight or `### [Contributor](/contributor/)` in plain Markdown. The body can then link to specific starter articles; the header is the primary path to that persona's overview. See [starlight-and-preview.md](starlight-and-preview.md). Omit the "Find the right kind of help" block if it would duplicate the role cards without adding a useful cross-role path.

## Persona gateway

File default: `docs/<persona-slug>/index.md` (the persona sub-site home).

```markdown
# <Persona name>

<One or two sentences: who this is for, the context they work in, and what documentation helps them do. No marketing copy.>

## Overview

<2–4 short paragraphs or high-level points giving this persona a mental model of the system: what they are responsible for, the main parts they touch, the key boundary or concept to understand, and links to core Understand pages. Do not put toolchain lists, config tables, endpoint rules, or evidence/status metadata here.>

## Learn

- [<Tutorial title>](tutorials/<slug>.md) — <What the reader will build or learn.>

## Do

- [<How-to title>](how-to/<slug>.md) — <Task the guide completes.>

## Reference

- [<Reference title>](reference/<slug>.md) — <Facts the reference covers.>

## Understand

- [<Explanation title>](explanation/<slug>.md) — <Concept or tradeoff discussed.>

## Related personas

- [<Persona>](../<other-persona>/index.md) — <why they hand off to or overlap with this persona>.

## Scope

- <Optional one-line scope limit if readers need it; never include evidence/status metadata.>
```

The gateway is a wayfinding page and sub-site home. Put tutorials, procedures, exact descriptions, and conceptual essays on their own form pages and link to them here. The `Overview` is a high-level mental model for the persona; detailed facts belong in Reference/Understand. Use Learn / Do / Reference / Understand as the framing and omit any section without real pages. Do not publish a use-case matrix, evidence status, or a separate `Start here` list; use cases remain in the content matrix.

## Tutorial

```markdown
# <Outcome-oriented title, e.g. Build your first ...>

<Short opening: what we will build, what the learner will have at the end, and what they need before starting. Use "we" and direct instructions.>

## Before you start

- <Required account, tool, version, permissions, and prior tutorial>
- <Link prerequisites>

## Step 1 — <Concrete action>

<Direct instruction.>

<Expected result or verification cue.>

## Step 2 — <Concrete action>

<Direct instruction.>

<Expected result.>

## What you built

<Short confirmation of the completed result and the skills practiced.>

**Who this is for:** [<Persona>](../index.md)

**Prerequisites:** [<Setup page>](../tutorials/<setup-slug>.md)

**Related**

- **Do:** [<Real task how-to>](../how-to/<slug>.md)
- **Reference:** [<Reference>](../reference/<slug>.md)
- **Understand:** [<Concept explanation>](../explanation/<slug>.md)
```

Keep explanation minimal; link out. Remove all options and side paths that are not required to finish the lesson. If the page also serves another persona, add `· [<Other persona>](../../<other-persona>/index.md)` to **Who this is for**.

## How-to guide

```markdown
# How to <specific real-world goal>

<One or two sentences stating the goal this guide accomplishes, for whom, and when to use it.>

## Before you start

- <Prerequisites and required state>
- <Required permissions, versions, or access>
- <Required knowledge or prerequisite page>

## <Task-oriented step or section>

1. <Action.>
2. <Action.>

<Verification that the step worked.>

## <Decision point / variation heading, if needed>

- If <condition>, <action>.
- If <other condition>, <action> and see [<explanation/reference>](...).

## Verify the result

<How the reader knows the goal was achieved safely and completely.>

## Clean up / roll back (if applicable)

<Only when needed; link to a separate rollback guide if the procedure is substantial.>

**Who this is for:** [<Persona>](../index.md)

**Prerequisites:** [<Required setup or state>](../how-to/<prereq>.md)

**Related**

- **Learn:** [<Tutorial>](../tutorials/<slug>.md)
- **Reference:** [<Reference>](../reference/<slug>.md)
- **Understand:** [<Explanation>](../explanation/<slug>.md)
```

Do not add teaching sections or complete option tables. Link to reference and explanation. Add secondary persona gateways with `../../<other-persona>/index.md` when the page is shared.

## Reference

```markdown
# <Component, command, API, configuration, or concept name>

<One-sentence factual description of what this reference covers and its scope/version.>

## <Section mirroring the machinery: fields / options / endpoints / commands>

| Name     | Type / value | Default     | Required | Description / constraints     |
| -------- | ------------ | ----------- | -------- | ----------------------------- |
| `<name>` | `<type>`     | `<default>` | yes/no   | <neutral factual description> |

## Behavior

- <Factual behavior, precedence, constraints, errors, limits.>

## Example

<Short, accurate example; no step-by-step procedure.>

## Errors and warnings (if applicable)

| Condition / code | Meaning | Required handling or constraint |
| ---------------- | ------- | ------------------------------- |

## Version and compatibility

- <Applicable versions, deprecation, replacement, or none.>

**Who this is for:** [<Persona>](../index.md)

**Prerequisites:** [<Dependent page or setup>](../how-to/<prereq>.md) (only when the reference assumes setup or prior reading)

**Related**

- **Do:** [<How-to>](../how-to/<slug>.md)
- **Learn:** [<Tutorial>](../tutorials/<slug>.md) (only when directly relevant)
- **Understand:** [<Explanation>](../explanation/<slug>.md)
```

Describe only. Move procedures to how-to guides and rationale to explanation. Use the product's exact names and established patterns.

## Explanation

```markdown
# <Topic title or why question>

<Opening paragraph that frames the question or tension this page explores.>

## Context and background

<Why this exists, historical/design context, constraints.>

## How it works

<Mental model and relationships. Use a diagram or analogy only when it clarifies.>

## Choices and tradeoffs

- <Approach chosen and why.>
- <Alternative or competing approach, and when it might be preferred.>
- <Implication for readers.>

## Limits and open questions

<Where the model stops being useful, what is unsettled, what changes over time.>

**Who this is for:** [<Persona>](../index.md)

**Prerequisites:** [<Background page>](../explanation/<prereq>.md) (only when the explanation assumes prior reading)

**Related**

- **Learn:** [<Tutorial>](../tutorials/<slug>.md)
- **Do:** [<How-to>](../how-to/<slug>.md)
- **Reference:** [<Reference>](../reference/<slug>.md)
```

Keep the scope bounded. Link to exact facts and procedures instead of absorbing them.

## Related links block

Use after the page's main content, before any source/citation appendix:

Use the relative paths for a page at `docs/<persona>/<form>/<page>.md`:

```markdown
**Who this is for:** [<Own persona>](../index.md) · [<Secondary persona>](../../<other-persona>/index.md)

**Prerequisites:** [<Prerequisite page>](../tutorials/<slug>.md)

**Related**

- **Learn:** [<Tutorial title>](../tutorials/<slug>.md)
- **Do:** [<How-to title>](../how-to/<slug>.md)
- **Reference:** [<Reference title>](../reference/<slug>.md)
- **Understand:** [<Explanation title>](../explanation/<slug>.md)
```

Omit empty categories, the current page's own form when there is no peer page, and **Prerequisites** when the page assumes no prior setup. Every link must resolve and be reflected in the gateway. Use `../../<other-persona>/<form>/<slug>.md` for a page owned by another persona.

## Review finding

```markdown
| ID  | Severity | Location                         | Issue                                 | Evidence           | Required fix                        | Status |
| --- | -------- | -------------------------------- | ------------------------------------- | ------------------ | ----------------------------------- | ------ |
| R-1 | Blocker  | `docs/deployer/how-to/deploy.md` | Flag `--wait` is described as default | `cmd/deploy.go:42` | Correct default and expected output | open   |
```

Use the severity scale and verdicts from [quality-review.md](quality-review.md). A finding without a location and evidence is not actionable.

## Final report

The final chat response and `09-report.md` should state:

- what mode ran and what was created, updated, moved, split, merged, or archived;
- which personas and use cases are now covered, and which gaps remain;
- what cross-links, personas, sub-sites, and external references were updated, and any generated-reference exemptions;
- which checks and technical verifications ran, with results;
- what assumptions or approvals still need the user's attention;
- where the scratch root/workspace is, whether it was harness-specified, and that it is not part of the docs or git tree.

Keep the report short enough to scan. Link to the report file or key changed docs with repo-relative paths.
