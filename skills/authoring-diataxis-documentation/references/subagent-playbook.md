# Subagent Playbook

## Contents

- Why subagents, and when to use them
- Before launching
- The wave model
- Roles
- Prompt contract
- Sample prompts
- Return format
- Integration and conflict resolution
- Special situations
- Anti-patterns

## Why subagents, and when to use them

Documentation work fans out naturally: code exploration, docs inventory, persona research, form drafting, and independent review can run in parallel. Parallel subagents shorten the work and reduce single-context bias. They also make the work auditable because each agent writes a bounded artifact into the run workspace.

Use subagents:

- for **every migration and audit**;
- when work spans **more than one Diátaxis form** or roughly **six or more pages**—use a separate writer for each form so the voices do not collapse into one generic docs voice;
- when persona coverage must be checked from both front-end and system-level perspectives;
- for independent review after drafting;
- for external research where a claim depends on sources outside the repository.

Do not use a swarm for a typo fix, a single paragraph edit, or a tightly sequential decision that depends on the previous answer. One reviewer on a single page is reasonable.

## Before launching

1. Read the project's agent guidance and route models per [selecting-models](../../selecting-models/SKILL.md). **All actual prose goes to `opencode-go/glm-5.3-flash` subagents:** form writers (tutorial/how-to/reference/explanation), the persona-gateway/docs-home writer, and any prose editor use a `general` subagent with `model: opencode-go/glm-5.3-flash`. Research, discovery, planning, external-link research, technical verification, structural work, and review use the session model (`deepseek-v4.1-flash` unless the user explicitly set another). Do not run every subagent on the same model, and never let DeepSeek/the parent write final prose.
2. Keep concurrency within this skill's limits: two in flight is ideal and four is the hard ceiling. Queue additional work or batch small tasks.
3. Match the built-in subagent type to the job: `explore` is read-only and cannot write output files; use `general` for drafting, research, audits, reviews, and any role that writes a `findings/`, `drafts/`, or `reviews/` artifact. If an `explore` agent returns findings in its final message, the parent records them.
4. Resolve the scratch root, create the run workspace, and write `00-brief.md` before the first launch. See [scratch-workspace.md](scratch-workspace.md).
5. Make sure the inputs are ready. Do not launch an authoring wave before the personas, topic inventory, use cases, content matrix, and (for migrations) migration map are settled.
6. Give every subagent absolute paths for the workspace, inputs, and reference files. Subagents do not share the parent's conversation history.
7. **Never assign multiple documentation forms to one writer subagent.** Each form-specialized writer loads only its form guide and its dedicated `voice-<form>.md` guide, plus universal [voice-and-style.md](voice-and-style.md). The parent keeps cross-form links and shared facts in the plan rather than asking one writer to "make it all match."

## The wave model

Run waves in order, but parallelize inside each wave. Skip a wave only when its output genuinely does not apply.

| Wave                     | Parallel work                                                                                                                                                                                                                    | Outputs                                                                                | Gate before next wave                                                                                                                                                                                                                                                                                                                            |
| ------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| 0. Frame                 | Parent frames scope, docs root, constraints, mode                                                                                                                                                                                | `00-brief.md`, empty workspace                                                         | Mode and success criteria are explicit                                                                                                                                                                                                                                                                                                           |
| 1. Discovery             | Codebase/OpenSpec explorer(s), **planning/concept explorer**, existing-docs inventory/auditor, **external-link/technology researcher**                                                                                           | `findings/*.md`                                                                        | Parent merges `01-inventory.md`, `02-code-signals.md`, concept findings, and external-link map                                                                                                                                                                                                                                                   |
| 2. User and topic model  | Front-end persona mapper, system-level persona mapper, **topic/understanding mapper**, use-case mapper(s)                                                                                                                        | `findings/*.md`                                                                        | Parent merges `03-personas.md`, `04-use-cases.md` (with topic inventory), resolves conflicts                                                                                                                                                                                                                                                     |
| 3. Architecture and plan | Information architect, content-matrix planner, migration planner if applicable                                                                                                                                                   | `findings/*.md`                                                                        | Parent writes or approves `05-content-matrix.md` (all four forms per substantive topic, formatting plan), `06-decisions.md`, `07-link-plan.md`                                                                                                                                                                                                   |
| 4. Authoring             | **Separate form-specialized prose writers on `glm-5.3-flash`** (tutorial, how-to, reference, explanation—one form per writer), persona-gateway/docs-home prose writer on `glm-5.3-flash`, visual/diagram author on session model | `drafts/<form>/*.md`, `drafts/personas/<persona-slug>/index.md`, diagram drafts/assets | Each prose writer loads only its form guide + `voice-<form>.md`, works from verified source notes, and preserves facts/code/commands/links; drafts cover assigned matrix cells with distinct form voices and content-appropriate formatting; gateways have high-level Overviews; no placeholder links left silently; screenshot requests updated |
| 5. Cross-linking         | Parent applies `07-link-plan.md`; optional subagent audits drafts for missing gateways/same-topic cross-form/adjacent/cross-persona links                                                                                        | `07-link-plan.md` (parent), `reviews/link-audit.md` (subagent)                         | Gateway coverage, page footers, and link plan complete before review                                                                                                                                                                                                                                                                             |
| 6. Review                | Independent topic/understanding coverage, form/compass, voice, **formatting/richness**, technical, link/persona, visual/accessibility reviewers on session model                                                                 | `reviews/*.md`                                                                         | Blockers resolved in `08-review.md`; fixes re-reviewed; substantive prose fixes delegated to `glm-5.3-flash`                                                                                                                                                                                                                                     |
| 7. Integration           | Parent only                                                                                                                                                                                                                      | Final docs, nav, redirects, `09-report.md`                                             | Build/link checks pass; report complete                                                                                                                                                                                                                                                                                                          |

For a large migration, the authoring, cross-linking, and review waves repeat per migration wave (pilot slice first, then batches). Do not launch the next authoring wave until the previous wave's link and technical checks pass.

## Roles

**Model routing by role:** prose roles (form writers, persona-gateway/docs-home writer, prose editor) use `opencode-go/glm-5.3-flash`; discovery, planning, architecture/matrix, technical verification, link/persona audit, voice/formatting review, and visual/accessibility review use the session model (`deepseek-v4.1-flash` unless the user set another). A writer that invents facts or does research is outside its role; depth belongs to the research/verification subagents and parent.

| Role                                                 | Agent type | Reads                                                                                                                                                                                    | Writes                                                                                                                                                                                            |
| ---------------------------------------------------- | ---------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Codebase explorer                                    | `general`  | Repo, OpenSpec specs/changes, entry points, CLI/API/UI/config/deploy manifests, tests, existing docs, ticket tracker including open and closed tickets                                   | `findings/code-signals-<area>.md` and/or `findings/tickets.md`                                                                                                                                    |
| Planning/concept explorer                            | `general`  | Planning docs, architecture/concepts, frontend designs, wireframes, walkthroughs, research notes, roadmaps, OpenSpec design docs                                                         | `findings/concepts.md` (topics, mental models, boundaries, state machines, tradeoffs, shipped/planned/retired status)                                                                             |
| Docs inventory auditor                               | `general`  | Docs tree, nav, build config, URLs, existing governance                                                                                                                                  | `findings/docs-inventory.md`                                                                                                                                                                      |
| External-link / technology researcher                | `general`  | Dependency manifests, imports, config, code, planning, docs for named technologies/standards; official docs, specs, repos, release notes                                                 | `findings/external-links.md` (and `findings/external-<topic>.md` as needed) with verified URLs, scope/version, and recommended pages                                                              |
| Persona mapper — front-end                           | `general`  | `01-inventory.md`, `02-code-signals.md`, UI/user-facing evidence, user input                                                                                                             | `findings/personas-front-end.md`                                                                                                                                                                  |
| Persona mapper — system-level                        | `general`  | `01-inventory.md`, `02-code-signals.md`, deploy/config/API/maintainer evidence, user input                                                                                               | `findings/personas-system.md`                                                                                                                                                                     |
| Topic/understanding mapper                           | `general`  | Concept findings, inventory, personas, code signals, current docs                                                                                                                        | `findings/topic-inventory.md` — every major topic mapped to Learn/Do/Reference/Understand candidates; flags missing explanations                                                                  |
| Information architect                                | `general`  | Personas, topics/use cases, inventory, code signals, project conventions                                                                                                                 | `findings/architecture-plan.md`                                                                                                                                                                   |
| Form writer (one form only, `glm-5.3-flash`)         | `general`  | Brief, topic inventory, matrix, link plan, assigned form guide, **dedicated `voice-<form>.md`**, universal voice-and-style, formatting guide, cross-linking guide, verified source notes | `drafts/<form>/<slug>.md` for one form only                                                                                                                                                       |
| Persona gateway / docs-home writer (`glm-5.3-flash`) | `general`  | Brief, personas, topics, matrix, link plan, templates, **voice-gateway.md**, formatting and cross-linking guides, verified source notes                                                  | `drafts/personas/<persona-slug>/index.md` with high-level Overview; docs-home draft where assigned                                                                                                |
| Visual/diagram author                                | `general`  | Brief, content plan, source evidence, [formatting-and-structure.md](formatting-and-structure.md), [visuals-and-diagrams.md](visuals-and-diagrams.md), docs theme/assets conventions      | Mermaid blocks in drafts, SVG files/sources, or diagram drafts; screenshot request notes                                                                                                          |
| Topic/understanding coverage reviewer                | `general`  | Topic inventory, matrix, final drafts, planning/OpenSpec sources; not the author                                                                                                         | `reviews/understanding-coverage.md` — missing textbook explanations, folded concepts, planned/shipped mixing                                                                                      |
| Form/compass reviewer                                | `general`  | Drafts and form guides; not the author                                                                                                                                                   | `reviews/form-review.md`                                                                                                                                                                          |
| Voice editor                                         | `general`  | Drafts, [voice-and-style.md](voice-and-style.md), each form's dedicated `voice-<form>.md`; not the author                                                                                | `reviews/voice-review.md` — form voice separation, blended voices, persona calibration                                                                                                            |
| Formatting/richness editor                           | `general`  | Drafts, gateways, [formatting-and-structure.md](formatting-and-structure.md), [visuals-and-diagrams.md](visuals-and-diagrams.md); not the author                                         | `reviews/formatting-review.md` — mega-bullets, prose walls, missing **and redundant** diagrams, reference creep/spec-like density, natural accessible descriptions, gateway fact dumps, concision |
| Technical verifier                                   | `general`  | Drafts, code, tests, current external docs                                                                                                                                               | `reviews/technical-review.md`                                                                                                                                                                     |
| Link and persona auditor                             | `general`  | Final or drafted pages, gateways, matrix, link plan                                                                                                                                      | `reviews/link-coverage.md`                                                                                                                                                                        |
| Visual/accessibility reviewer                        | `general`  | Draft/final pages, diagrams, SVGs, screenshots, `screenshot-requests.md`, visual guide                                                                                                   | `reviews/visual-accessibility-review.md`                                                                                                                                                          |

You may combine roles in a small task, but keep authoring and independent review separate for multi-page work.

## Prompt contract

Every subagent prompt must be self-contained and include all of these parts:

```markdown
## Role

[One sentence naming the role and whose work it supports.]

## Context

- Project:
- Task mode: generate/update/migrate/audit/single page
- Run workspace: [absolute path]
- Read first: [exact scratch files and repo paths]
- Load references: [absolute paths to relevant skill reference files]

## Objective

[The concrete question or artifact.]

## Inputs and evidence

[Paths to inspect. State what must be verified rather than assumed.]

## Ownership and boundaries

- Write only: [absolute output path(s) inside the run workspace]
- Do not edit: numbered scratch files, final docs, other agents' files
- Do not run destructive commands, commit, push, or change configuration

## Requirements

[Form-specific rules, sources to cite, required sections, acceptance criteria.]

## Return format

Write the full report to [path]. In your final message, return:

- files written
- 5-8 key findings or decisions
- assumptions and confidence
- blockers and open questions
```

Add these constraints to every prompt:

- Read existing files before writing; do not overwrite another agent's work.
- Use absolute paths for inputs and outputs in every prompt; do not rely on the subagent's working directory.
- Verify that the assigned output file exists and is non-empty before treating the subagent as complete.
- Cite repository paths, line numbers, commands, or URLs for factual claims. Prefer OpenSpec specs/changes and the underlying code/tests for current behavior. Never invent product behavior, flags, APIs, or URLs.
- Prefer primary sources. Verify external links before recommending them. Build/use the external-link map for named technologies/standards and require links to official docs/specs/repos on pages that discuss them—not just internal cross-links.
- If the task is ambiguous or blocked, write the blocker in the output file and report it; do not ask the user directly.
- Use the shared terminology: Diátaxis forms, persona gateway, topic inventory, use case, content matrix, run workspace.
- Write human-facing docs as concise, scannable product documentation: tables/diagrams/callouts where content fits, short paragraphs, no mega-bullets, no prose walls, no spec-like density or reference creep in explanations, and no copied skill-instruction density or authoring jargon. Gateways orient with a high-level Overview, not low-level fact dumps.
- Use the assigned form's dedicated `voice-<form>.md`; stay in one form, and do not blend tutorial/how-to/reference/explanation voices. For visuals, use the usefulness test in both directions, natural captions/prose accessibility, and no visible "Text equivalent" labels.
- Keep the output useful to a parent who will not see the intermediate reasoning.

## Sample prompts

### Codebase discovery

```markdown
## Role

You are a codebase and OpenSpec explorer supporting a Diátaxis documentation project.

## Context

- Run workspace: /abs/scratch-root/diataxis/20261228-1530-example/
- Read first: 00-brief.md
- Project root: /abs/project
- Load reference: /abs/skill/references/verifying-technical-claims.md

## Objective

Map the product surfaces that documentation must cover. Identify user-facing behavior and system-level operations from OpenSpec specs/change proposals, the underlying code, configuration, manifests, tests, and existing docs. Also list every named external technology, framework, library, database, platform, protocol, standard, API, and service found in dependencies/config/code/planning so the external-link researcher can map official docs/specs. Infer the ticket tracker from repo metadata (commonly GitHub Issues) and review **both open and closed tickets** for recurring questions, workarounds, historical fixes, deprecations, and terminology; record issue links and coverage limits. Note where specs, tickets, and current code disagree.

## Required coverage

- User interfaces, commands, API endpoints, SDKs, webhooks, and automation entry points
- Roles, permissions, and tenant/account boundaries
- Configuration, environment variables, defaults, constraints, and feature flags
- Installation, deployment, upgrade, backup, restore, and operational failure paths
- Tests and sample code that establish expected behavior
- Ticket tracker signals from open and closed issues/tickets: tracker source, query coverage, issue links, recurring themes, and privacy limits
- Evidence gaps where the code does not reveal the answer

## Output

Write to /abs/scratch-root/diataxis/20261228-1530-example/findings/code-signals.md with sections for each surface, a table of capabilities → entry point → evidence path → likely persona/use case, and a list of unresolved questions. Do not propose the final doc structure.

## Return

Files written, 5-8 key findings, blockers, and open questions.
```

### Persona mapper — front-end users

```markdown
## Role

You are a front-end persona mapper for a Diátaxis documentation project.

## Context

- Run workspace: /abs/scratch-root/diataxis/20261228-1530-example/
- Read first: 00-brief.md, 01-inventory.md, 02-code-signals.md
- Load references: /abs/skill/references/personas-and-use-cases.md, /abs/skill/references/content-matrix.md

## Objective

Identify all front-end user personas, including end users, content editors, analysts, administrators, and accessibility-sensitive or constrained users. Derive outcome-oriented use cases for each.

## Boundaries

- Analyze front-end/UI-facing roles only; do not duplicate system-level roles such as deployers, developers, or maintainers.
- Mark evidence status: assumed, partially-verified, or verified.
- Do not write persona gateways or final docs.

## Output

Write to /abs/scratch-root/diataxis/20261228-1530-example/findings/personas-front-end.md with persona definitions, use cases, evidence, priority, related topics, candidate docs forms, and questions for the user. Include at least one non-applicable front-end category if the product genuinely has none, with a reason.
```

### Planning/concept explorer

```markdown
## Role

You are a planning and concept explorer supporting a Diátaxis documentation project.

## Context

- Run workspace: /abs/scratch-root/diataxis/20261228-1530-example/
- Read first: 00-brief.md
- Project root: /abs/project
- Load reference: /abs/skill/references/topic-inventory.md

## Objective

Mine planning docs, architecture/concept notes, frontend designs, wireframes, walkthroughs, research notes, roadmaps, and OpenSpec design docs for conceptual topics. Extract subsystems, domain models, workflows, lifecycles/state machines, boundaries, integration seams, design decisions, and tradeoffs. State each topic's reader question and whether it is shipped, planned/future, or retired. Do not reduce the output to a feature list.

## Output

Write to /abs/scratch-root/diataxis/20261228-1530-example/findings/concepts.md with a topic table (topic, status, sources, reader question, personas, candidate explanations, missing understanding gaps) and evidence paths.
```

### Form writer (example: how-to guide)

```markdown
## Role

You are a how-to guide writer for a Diátaxis documentation project. You write only how-to guides in this assignment.

## Context

- Run workspace: /abs/scratch-root/diataxis/20261228-1530-example/
- Read first: 00-brief.md, 03-personas.md, 04-use-cases.md, 05-content-matrix.md, 06-decisions.md, 07-link-plan.md
- Load references: /abs/skill/references/how-to-guides.md, **voice-how-to.md**, voice-and-style.md, formatting-and-structure.md, cross-linking.md, verifying-technical-claims.md
- Source material: [repo paths and verified findings paths, including findings/external-links.md]

## Objective

Draft the how-to page for [persona] to [outcome] at /abs/scratch-root/diataxis/20261228-1530-example/drafts/how-to/<slug>.md. Link the same-topic pages in Learn, Reference, and Understand (planned target paths) if they exist or are planned.

## Requirements

- Follow the how-to form and **voice-how-to.md** strictly; no tutorial teaching, reference dump, or blended explanation voice. Load only the voice guide for your assigned form.
- Write concise, scannable human docs: short paragraphs, steps for procedures, tables for sets of facts/options, diagrams only when they add understanding, callouts for safety. No mega-bullets, prose walls, or visible "Text equivalent" labels; do not copy the skill's agent-facing density.
- Link every named external technology, framework, standard, protocol, or service to its verified official docs/spec/repo (inline on first useful mention or in a table/references section). External links are expected completeness, not optional flourish.
- Use the planned target path for internal links and include Who this is for, Prerequisites, and Related links.
- Verify every command/API/UI label against the repository or cited source; link external sources only when appropriate.
- Keep required matrix gaps visible in the draft notes rather than inventing pages.

## Ownership

Write only /abs/scratch-root/diataxis/20261228-1530-example/drafts/how-to/<slug>.md. Do not edit numbered scratch files, gateways, or final docs.

## Output and return

Use the standard page template from /abs/skill/references/templates.md. Return the draft path, key choices, verified facts, assumptions, blockers, and open questions.
```

### Independent review

```markdown
## Role

You are an independent documentation reviewer. You did not write these pages.

## Context

- Run workspace: /abs/scratch-root/diataxis/20261228-1530-example/
- Read first: 00-brief.md, 03-personas.md, 04-use-cases.md (topic inventory), 05-content-matrix.md, 07-link-plan.md, drafts/..., persona gateways
- Load references: /abs/skill/references/quality-review.md, [form guides], voice-and-style.md, each assigned form's **voice-<form>.md**, formatting-and-structure.md, cross-linking.md, verifying-technical-claims.md

## Objective

Review the assigned pages for topic/understanding coverage, form purity, **voice separation between forms**, voice fit, **formatting richness and concision**, **explanation reference creep/spec-like density**, **diagram usefulness in both directions (missing useful and redundant diagrams)**, **natural accessible descriptions (no visible "Text equivalent" labels)**, technical accuracy, **external link coverage for named technologies/standards**, persona coverage, and link integrity. Apply the severity scale in quality-review.md. Flag missing major Understand pages, gateway low-level fact dumps, mega-bullets/prose walls, missing/redundant diagrams, and unlinked technologies/standards where official docs exist.

## Boundaries

Read-only except for writing /abs/scratch-root/diataxis/20261228-1530-example/reviews/<name>.md. Do not rewrite the pages yourself.

## Output

Write to /abs/scratch-root/diataxis/20261228-1530-example/reviews/<name>.md with verdict, findings table (ID, severity, location, issue, evidence, fix), and a short re-check list. Return blockers and the highest-priority fixes.
```

## Return format

A subagent's final message should be short because the detailed work lives in its assigned file. Require:

- the exact file path(s) written;
- 5–8 findings or decisions the parent must know;
- assumptions, confidence, and any evidence gaps;
- blockers and open questions;
- recommended next action (if any).

If a subagent returns only prose with no file, ask it for one targeted retry to write the assigned file. If the file is still missing or empty, reassign the work to another subagent on the appropriate model for its role (prose: `glm-5.3-flash`; research/verification: session model) or record the blocker; do not silently move final prose to the DeepSeek parent. If a subagent writes outside its ownership boundary, stop, inspect the diff, and ask the user before discarding any changes; never blindly revert files that may contain user work.

## Integration and conflict resolution

- Read the subagent's file, not just its summary. Confirm the scope and evidence.
- Merge findings into the numbered scratch files. Preserve conflicting evidence until resolved; do not silently pick one.
- Resolve conflicts with repository evidence, tests, or a user question recorded in `06-decisions.md`.
- If a draft conflicts with a form guide or the link plan, the parent edits the draft or asks the writer for a targeted revision; do not let the conflict drift into final docs.
- Independent reviewers review the consolidated draft or final pages, not a writer's private assumptions.
- After fixing a blocker, re-run the relevant reviewer or check before marking it resolved in `08-review.md`.

## Special situations

- **Huge repository:** split discovery by surface or subdirectory (`findings/code-signals-cli.md`, `findings/code-signals-api.md`). Keep each prompt bounded and list explicit paths.
- **Migration:** use one auditor for baseline inventory, one planner for the migration map, writers per wave, and an independent verifier for redirects/URLs. The parent must obtain approval before deletions or URL breaks.
- **External research:** require exact URLs, retrieval dates if relevant, version/scope, and a short quote or precise paraphrase supporting each claim. Verify URLs yourself before publishing.
- **Visuals and screenshots:** assign Mermaid/SVG work to a `general` visual author who follows [visuals-and-diagrams.md](visuals-and-diagrams.md). The parent owns `findings/screenshot-requests.md` and asks the developer for captures; subagents must not invent fake screenshots. Review visuals with an independent visual/accessibility reviewer when a task adds or changes diagrams or screenshots.
- **Subagent failure:** inspect its output file and error; allow one targeted retry with a narrower prompt on the same model. If a `glm-5.3-flash` prose subagent still fails or returns an empty file, stop and ask the user how to proceed; do not auto-escalate to `glm-5.3` or silently hand prose back to DeepSeek/parent. For non-prose research/verification failures, retry on the session model or reassign, and record the blocker/takeover in `08-review.md`.
- **No user access during agent runs:** mark uncertain statements as assumptions and keep them out of published pages until verified. Never ask a subagent to invent the answer.

## Anti-patterns

- Launching authors before personas, matrix, IA, and migration map are settled.
- Assigning one writer subagent to draft multiple documentation forms in the same wave; this collapses the distinct voices.
- Running prose writers on the DeepSeek session model or having the parent compose final prose instead of delegating to a `glm-5.3-flash` subagent.
- Letting two subagents write the same scratch file, or assigning final docs to a subagent.
- Sending a subagent into a repository with no scope boundary.
- Accepting a final message as the deliverable without reading the file.
- Using subagents to avoid reading the actual code or docs yourself.
- Running more than four concurrent subagents or switching models between the parent and subagents.
- Reviewing your own draft as the only reviewer on a large or risky change.
