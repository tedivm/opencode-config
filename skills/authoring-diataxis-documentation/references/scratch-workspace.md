# Scratch Workspace Protocol

## Contents

- [Why a prescribed workspace](#why-a-prescribed-workspace)
- [Resolve the scratch root](#resolve-the-scratch-root)
- [Run IDs and multi-root tasks](#run-ids-and-multi-root-tasks)
- [File contract](#file-contract)
- [Ownership rules](#ownership-rules)
- [Phase cadence](#phase-cadence)
- [Promotion into the documentation](#promotion-into-the-documentation)
- [Hygiene and lifecycle](#hygiene-and-lifecycle)

## Why a prescribed workspace

Documentation work involves discovery, classification, planning, drafting, and multiple review passes. Parallel subagents cannot rely on the parent's conversation memory, and the parent should not have to reconstruct decisions from chat. A shared run workspace gives every participant the same evidence, plan, and handoff contracts.

This workspace is scratch. The published documentation tree remains the only source of truth for users. Never link to the workspace from a documentation page, never publish it, and never stage or commit it.

## Resolve the scratch root

The scratch root is determined by the environment, not assumed:

1. If the harness, agent environment, or project instructions specify a temporary/scratch directory for this task, use that directory as `<scratch-root>`. This may be an absolute path outside the repository.
2. Otherwise use `./tmp` as `<scratch-root>`.

Create the run workspace at:

```text
<scratch-root>/diataxis/<run-id>/
```

Record both the resolved `<scratch-root>` (and whether it was harness-specified) and the absolute run workspace path in `00-brief.md`. Pass the absolute run workspace path to every subagent; subagents start with fresh context and cannot infer it.

If the scratch root is inside the repository, check whether it is git-ignored. If it is not:

- Ask the user to add the scratch directory to the project's ignore rules, or ask approval to add it to `.git/info/exclude`.
- Do not edit a shared ignore file unilaterally.
- Record the decision in `00-brief.md`.
- Verify with `git check-ignore <scratch-root>` before handoff; never stage or commit scratch files.

If the harness supplies a temp directory outside the repository, record that no repository ignore entry is needed. Do not move the workspace into the repository unless the user asks.

Create a workspace when the task:

- touches more than one page,
- spans more than one Diátaxis form or persona gateway,
- introduces or changes personas, topics, or use cases,
- migrates, audits, or restructures existing docs,
- or uses subagents in parallel.

For a substantive single-page edit, use at minimum `00-brief.md` and `08-review.md`. A typo or trivial link fix does not need a workspace.

## Run IDs and multi-root tasks

Use `<run-id>` in the form `<YYYYMMDD>-<HHMM>-<task-slug>`, for example `20261228-1530-deploy-docs`. Use the current local date and time. One task keeps one run ID for its whole life, including follow-up review loops. Start a new run ID for an unrelated task; do not reuse an old workspace for a new scope.

For a monorepo or multi-product task with separate docs roots, use one workspace per docs root with run IDs `<run-id>-<root-slug>` (for example `20261228-1530-platform-docs`, `20261228-1530-sdk-docs`). Write the parent run ID and authoritative docs root into each workspace's `00-brief.md`, and record the relationship in each `06-decisions.md`. See [router.md](router.md) Path 11.

## File contract

```text
<scratch-root>/diataxis/<run-id>/
├── 00-brief.md
├── 01-inventory.md
├── 02-code-signals.md
├── 03-personas.md
├── 04-use-cases.md
├── 05-content-matrix.md
├── 06-decisions.md
├── 07-link-plan.md
├── 08-review.md
├── 09-report.md
├── findings/
│   ├── external-links.md
│   ├── migration-map.md
│   ├── screenshot-requests.md
│   └── <agent-or-topic>.md
├── drafts/
│   ├── <form>/
│   │   └── <slug>.md
│   └── personas/
│       └── <persona-slug>/
│           └── index.md
└── reviews/
    └── <reviewer-or-scope>.md
```

Copyable templates for the numbered files and subagent outputs live in [templates.md](templates.md).

| File                                      | Owner                                   | Required content                                                                                                                                                                                                                                                                                                                                                                               |
| ----------------------------------------- | --------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `00-brief.md`                             | Parent                                  | Mode (generate/update/migrate/audit/single page), goal, scope, non-goals, repo root, docs root(s), docs framework and checks, existing conventions, constraints, user approvals, known sources, date, resolved scratch root and run workspace, ignore status                                                                                                                                   |
| `01-inventory.md`                         | Parent merges discovery                 | Every existing doc and nav page: path/URL, title, current-form guess, summary, apparent personas/use cases, issues, proposed action                                                                                                                                                                                                                                                            |
| `02-code-signals.md`                      | Parent merges discovery                 | Planning docs/wireframes and concepts, OpenSpec specs/change proposals/designs, code/tests, product surfaces and evidence paths: UI, CLI, API, config, deployment, roles, tests, known limitations, existing docs signals, visual opportunities, ticket-tracker themes from **open and closed** tickets (tracker source, queries/coverage, links, privacy notes)                               |
| `03-personas.md`                          | Parent merges modeling                  | Persona definitions, group (front-end/system-level), evidence, verification status (`assumed`, `partially-verified`, `verified`), priority, non-applicable categories with reasons                                                                                                                                                                                                             |
| `04-use-cases.md`                         | Parent merges modeling                  | **Topic inventory** (topic, shipped/planned/retired status, sources, reader question, personas, four form candidates, priority) plus per persona: outcome statements, trigger, frequency/criticality, evidence, success test, related topics, required forms, priority                                                                                                                         |
| `05-content-matrix.md`                    | Parent merges planning                  | Persona × topic/use case × form matrix, owning persona sub-site, proposed paths, statuses, gaps (especially missing Understand pages), duplicate/orphan findings, formatting/richness plan, wave plan                                                                                                                                                                                          |
| `06-decisions.md`                         | Parent                                  | Accepted decisions with rationale, alternatives rejected, assumptions, unresolved questions, user approvals, scope changes, generated-reference exemptions, visual medium choices                                                                                                                                                                                                              |
| `07-link-plan.md`                         | Parent (link owner)                     | Planned links: source, target, relation, required/bidirectional, owner, status; **external rows from `findings/external-links.md` with authoritative official URLs and owning pages**; generated hub links                                                                                                                                                                                     |
| `08-review.md`                            | Parent                                  | Consolidated review findings from independent reviewers, severity, resolution, owner, re-check status                                                                                                                                                                                                                                                                                          |
| `09-report.md`                            | Parent                                  | Final summary: modes, files created/changed/moved/archived, personas/topics/use cases covered, form counts (Learn/Do/Reference/Understand), topics without Understand pages, formatting/richness findings, external-link coverage (named technologies/standards linked to verified official docs/specs), cross-link coverage, checks run, remaining gaps, approvals still needed, scratch path |
| `findings/`                               | Subagents, plus parent-owned maps/lists | Discovery, research, classification, persona, or audit reports assigned by the parent; **external-link map at `findings/external-links.md`** for named technologies/standards and verified official URLs; migration map at `findings/migration-map.md`; screenshot request list at `findings/screenshot-requests.md`                                                                           |
| `drafts/<form>/`                          | Subagents                               | Draft pages awaiting parent review and promotion: `tutorials/`, `how-to/`, `reference/`, `explanation/`                                                                                                                                                                                                                                                                                        |
| `drafts/personas/<persona-slug>/index.md` | Subagents                               | Draft persona gateway / sub-site home awaiting parent review and promotion                                                                                                                                                                                                                                                                                                                     |
| `reviews/`                                | Subagents                               | Independent topic/understanding coverage, form, voice, formatting/richness, technical, link, accessibility, or migration reviews                                                                                                                                                                                                                                                               |

Do not leave any numbered file as an empty placeholder after its phase completes. Write `not applicable` with a reason when a phase is intentionally skipped.

## Ownership rules

- The parent agent owns every numbered file and all final documentation paths.
- Subagents write only the specific files assigned to them under `findings/`, `drafts/`, or `reviews/`. They never edit numbered files, gateways, or final docs.
- Every assigned output file names its author, scope, inputs read, date, and confidence/limits at the top.
- No two subagents write the same file. If two investigations overlap, give them separate files and let the parent merge.
- Subagents read the current `00-brief.md`, `06-decisions.md`, and task-relevant scratch files before starting. If a required input is missing, they report the gap instead of inventing it.
- The parent updates canonical numbered files at the end of each wave, before launching the next wave. Conversation-only decisions are not allowed; record them in `06-decisions.md`.
- Parent acceptance of evidence-backed personas, use cases, matrices, and migration maps in `06-decisions.md` is sufficient to proceed. Explicit user confirmation is required for assumed personas, destructive actions, and URL breaks.

When a `findings/` report contradicts another report, keep both files, record the conflict in `06-decisions.md`, and resolve it with repository evidence or a user question before drafting.

## Phase cadence

1. **Frame:** resolve the scratch root, create the directory, write `00-brief.md`, and record mode, paths, constraints, and ignore status.
2. **Discover:** launch discovery subagents; each writes a named file in `findings/`. Parent synthesizes `01-inventory.md` and `02-code-signals.md` from planning docs/wireframes, OpenSpec, code/tests, surfaces, docs, tickets, and visual opportunities. Build `findings/external-links.md` mapping named technologies/standards to verified official docs/specs/repos. Create `findings/screenshot-requests.md` when UI documentation needs captures the developer must supply.
3. **Model users and topics:** launch separate front-end and system-level persona mappers and a planning/concept explorer if the project is not tiny. Parent merges into `03-personas.md` and `04-use-cases.md` (including the topic inventory), then records assumptions and approval gates in `06-decisions.md`.
4. **Map:** parent (optionally with an information-architecture subagent) writes `05-content-matrix.md`, updates `06-decisions.md`, and creates `07-link-plan.md` before drafting. Plan per-page formatting (tables/diagrams/callouts/comparisons), diagram/screenshot needs, and screenshot requests. For migration, write `findings/migration-map.md` and wave order before editing docs.
5. **Author:** launch **separate form-specialized writers** (tutorial, how-to, reference, explanation; gateway/docs-home writer separate), each loading only its form guide, dedicated `voice-<form>.md`, and shared topic sources/link targets. Do not assign multiple forms to one writer or tell one writer to draft a topic's four forms together. They write pages only under `drafts/<form>/` and gateways only under `drafts/personas/<persona-slug>/index.md`. Follow [formatting-and-structure.md](formatting-and-structure.md) and [visuals-and-diagrams.md](visuals-and-diagrams.md) for structured/visual work; use the diagram usefulness test in both directions, natural captions/prose accessibility, and no visible "Text equivalent" labels. Keep `findings/screenshot-requests.md` current. Update `07-link-plan.md` when a planned page is created, split, moved between persona sub-sites, or dropped.
6. **Cross-link:** before review, parent completes the dedicated cross-linking pass: gateway Overviews and Learn/Do/Reference/Understand sections, footers, prerequisites, same-topic cross-form links, cross-persona links, external refs, navigation, and `07-link-plan.md`. An optional subagent can audit the drafts and write `reviews/link-audit.md`.
7. **Review:** launch independent reviewers, including topic/understanding coverage, per-form voice separation, formatting/richness (reference creep/spec-like density; missing and redundant diagrams), and visual/accessibility checks. They write under `reviews/`. Parent consolidates and resolves findings in `08-review.md`.
8. **Integrate:** parent reviews each draft for one primary form, concision, content-appropriate formatting, and verified external links for named technologies/standards, promotes it to the final docs path, updates navigation/redirects/links/visual assets, verifies screenshot request statuses, runs project checks, and records form counts/coverage and external-link coverage in `09-report.md`. Re-check every fixed blocker.
9. **Close:** write `09-report.md`, update `06-decisions.md` with anything the user must approve, and report the absolute workspace path. Leave the workspace for inspection unless the user asks for cleanup.

## Promotion into the documentation

A draft in `drafts/` is evidence, not a published page.

Before promoting a draft, the parent must:

1. Re-read the target file if it already exists, and preserve unrelated content.
2. Check the page against its one primary form and rewrite anything that drifted into another form.
   2b. Check its formatting against [formatting-and-structure.md](formatting-and-structure.md): sets in tables, flows in diagrams, warnings in callouts, examples in code blocks, short paragraphs—no mega-bullets or prose walls; gateways have a high-level Overview and no fact dumps/authoring metadata.
3. Place it in the owning persona's sub-site (or add a redirect from its old location, or rewrite in place on redirectless platforms).
4. Replace scratch-relative links with correct final relative links, update persona gateways/navigation, and update `07-link-plan.md`.
5. Verify technical claims, commands, examples, UI labels, and external URLs by the methods in [verifying-technical-claims.md](verifying-technical-claims.md).
6. Confirm no scratch paths, placeholders, or unreviewed assumptions remain in the published text.
7. Apply the content through normal file edits, using `git mv` for tracked moves and redirects when URLs change. Ask for approval before deleting or breaking URLs.

Never bulk-copy a `drafts/` tree into `docs/`. Promotion is a deliberate parent edit.

## Hygiene and lifecycle

- **No secrets or private data.** Do not paste credentials, tokens, customer data, or private support transcripts into scratch. Summarize sensitive evidence instead.
- **No binaries unless necessary.** Prefer paths and short descriptions to screenshots; if a screenshot is required for verification, keep it in scratch only.
- **No scratch in git.** If the scratch root is inside the repo, verify it with `git check-ignore`; ask the user to ignore it or approve `.git/info/exclude` if unignored, record the decision, and keep the workspace unstaged. Never add it to a commit. If the harness temp is outside the repo, record that no repo ignore is needed.
- **Keep scratch out of docs navigation.** Documentation links must point to published pages, never to the scratch root, `drafts/`, or `findings/`.
- **Leave an audit trail.** Dated files, named reviewers, explicit decisions, and generated-reference exemptions make the final report defensible.
- **Do not auto-delete.** The workspace is cheap to keep and useful for follow-up. Delete or archive it only on user request, and never delete user-created files that happen to share the directory.
- **Durable decisions leave scratch.** If a decision affects future work (for example, a new persona sub-site convention or link policy), carry it into project planning docs or the final handoff rather than leaving it only in `06-decisions.md`.
