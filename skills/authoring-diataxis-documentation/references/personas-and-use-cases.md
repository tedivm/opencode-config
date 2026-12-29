# Personas and Use Cases

Identify the people documentation serves and the outcomes they need, then translate those findings into persona gateways and use cases that drive the content matrix.

## Table of contents

- [Purpose](#purpose)
- [Discovery sources](#discovery-sources)
- [Mandatory coverage checklist](#mandatory-coverage-checklist)
- [Persona fields](#persona-fields)
- [Use cases](#use-cases)
- [Mapping topics and use cases to the forms](#mapping-topics-and-use-cases-to-the-forms)
- [Prioritization](#prioritization)
- [Persona gateways](#persona-gateways)
- [Presenting personas on the docs home and other entry pages](#presenting-personas-on-the-docs-home-and-other-entry-pages)
- [Gateway lifecycle](#gateway-lifecycle)
- [Discovery and validation workflow](#discovery-and-validation-workflow)
- [Anti-patterns](#anti-patterns)

## Purpose

A persona is a working model of a documentation audience. A use case is that persona's desired outcome, not a product feature. Both exist to justify every content page and every cross-link: if a page serves no persona's use case, either its purpose is undocumented or it is an orphan.

Personas are a docs-planning device, not a fifth Diátaxis form. Each persona gets a documentation sub-site at `<docs-root>/<persona-slug>/`; its gateway home is `index.md`. Personas and their use cases feed the content matrix described in [content-matrix.md](content-matrix.md). Form definitions come from [diataxis-model.md](diataxis-model.md).

## Discovery sources

Gather evidence before naming personas. Treat every source as a signal, never as proof of a real user. OpenSpec specs/change proposals and the underlying code/tests are primary sources: OpenSpec shows intended behavior, roles, requirements, and acceptance criteria; code and tests show what the product currently does. Reconcile disagreements explicitly.

- **OpenSpec artifacts:** read specifications and change proposals (for example under `openspec/`) for capabilities, actors, roles, requirements, scenarios, constraints, and planned migrations. Record the paths inspected and any drift from current behavior.
- **Underlying code and interfaces:** CLI commands, subcommands, flags, roles and permission checks, API endpoints, SDKs, plugins, webhooks, UI screens, onboarding flows, error messages, and help text.
- **Deployment and configuration:** environment variables, config files, Helm charts, Terraform modules, Dockerfiles, migration scripts, feature flags, and admin settings. These reveal deployers, operators, and admins.
- **Automation surfaces:** CI examples, scheduled jobs, machine tokens, and event consumers. These reveal machine consumers.
- **Tests and fixtures:** role matrices, permission tests, and sample configs expose supported actors and edge cases.
- **Ticket tracker signals (open and closed):** review both open and closed issues/tickets in the project's tracker. Infer the tracker from the repo first—git remote, `CONTRIBUTING`, issue templates, docs links, and maintainer metadata (commonly GitHub Issues; use the `gh` CLI when available). Open tickets reveal current unmet needs; closed tickets reveal historical pain points, fixed workarounds, deprecated behavior, recurring terminology, and personas that support or operations have already encountered. Record tracker, queries/coverage, issue numbers or URLs, themes, and limits; summarize insights rather than copying sensitive ticket content into docs. Treat tickets as evidence to verify against OpenSpec/code/tests, not as the final source of current behavior.
- **Support signals:** discussions, support tickets, changelogs, and incident write-ups reveal actual pain points and vocabulary.
- **Existing docs and READMEs:** note stated audiences and where they conflict with observed interfaces.
- **User interviews or owner answers:** the strongest evidence for goals, constraints, and triggers.
- **Planning artifacts:** consume `./planning/personas/` and related planning documents as existing evidence. Cite and summarize what docs need; do not copy internal research, roadmaps, or sensitive notes into published docs.

For blank or greenfield projects, derive candidate personas from the intended interfaces and product description, mark them `assumed`, and ask the owner the questions in [Discovery and validation workflow](#discovery-and-validation-workflow). Keep greenfield persona sets small (typically three to seven).

## Mandatory coverage checklist

Every project must explicitly consider both groups. Walk the candidate categories below, record each as applicable or non-applicable with a one-line reason, and store the result alongside the persona list in the run workspace or matrix notes. A category that is non-applicable gets no persona gateway.

**Front-end users** (people who interact with a product interface):

- End users: primary operators of the UI or CLI for its core purpose.
- Content editors, authors, or analysts: people who create, curate, or interpret content and data.
- Administrators: people who manage users, roles, settings, and workspace-level configuration through the product.

**System-level users** (people who build on, run, secure, or maintain the system):

- Application developers, SDK users, API consumers, and plugin authors.
- Deployers, platform engineers, SREs, operators, and database administrators.
- Maintainers, contributors, release engineers, and testers.
- Security, compliance, audit, and support staff.
- Evaluators and procurement reviewers assessing fit, risk, or migration cost.
- Automation, CI pipelines, and other machine consumers.

Reasons for non-applicable categories must be specific: "library-only project; no browser UI, so front-end end-user and content-editor categories do not apply" is valid. "N/A" or silence is not.

## Persona fields

Capture the following for each persona. Keep entries short and decision-oriented; the fields exist to shape documentation, not to profile people.

| Field                                | Content                                                                                                      |
| ------------------------------------ | ------------------------------------------------------------------------------------------------------------ |
| Name and slug                        | Human name and lowercase kebab-case slug matching the gateway filename.                                      |
| Group                                | Front-end or system-level, plus category from the coverage checklist.                                        |
| Status and evidence                  | `assumed`, `partially-verified`, or `verified`, with the evidence source.                                    |
| Context and environment              | Where, when, and with what tools or infrastructure they work.                                                |
| Goals                                | Outcomes they want, expressed as results, not features.                                                      |
| Constraints                          | Time, permissions, budget, network, compliance, stability, or skill limits.                                  |
| Existing knowledge and vocabulary    | What they already know and the terms they use for product concepts.                                          |
| Accessibility and localization needs | Screen reader, low bandwidth, offline, keyboard-only, translated docs, locale, or regional compliance needs. |
| Triggers and pain points             | Events that send them to the docs and what currently fails or frustrates them.                               |
| Success                              | Observable evidence that the persona achieved the outcome.                                                   |
| Docs needs and non-needs             | The forms, depth, and tasks docs must provide, and what would waste their time.                              |
| Related personas and handoffs        | Who they receive from, hand off to, or share artifacts with.                                                 |

## Use cases

A use case states a persona's desired outcome in that persona's terms. Format each use case with these fields:

- **ID:** stable identifier such as `UC-014`.
- **Persona:** one owning persona slug.
- **Outcome:** "Deploy the service to production without downtime," not "Deployment settings."
- **Trigger:** the event or goal that brings the persona to the docs.
- **Frequency and criticality:** how often it happens and what breaks if it fails.
- **Evidence:** code path, issue, interview, or explicit assumption.
- **Success evidence:** what shows the outcome was achieved.
- **Docs forms needed:** which of the four forms serve this use case and why.

Example:

```text
UC-014 | platform-operator
Outcome: Restore the service from a backup after data corruption.
Trigger: Data corruption alert or failed migration.
Frequency/criticality: Rare / critical.
Evidence: Restore command exists in CLI; no docs; one support thread.
Success: Service serves correct data and verification query passes.
Topic: Recovery model (backup manifest, consistency guarantees, restore path)
Forms: how-to (needed, risky procedure), reference (needed, backup manifest
fields and restore flags), explanation (needed, recovery model and
consistency guarantees), tutorial (needed, guided restore drill with
synthetic data) — all four forms serve different reader moments.
```

## Mapping topics and use cases to the forms

Build a topic inventory before the matrix. For each substantive topic, default to all four forms—Learn, Do, Reference, and Understand. They serve different reader moments, so cross-form coverage is expected, not redundant duplication.

| Reader need                                                           | Default form | Notes                                                                                                                       |
| --------------------------------------------------------------------- | ------------ | --------------------------------------------------------------------------------------------------------------------------- |
| A guided first success with the topic                                 | Tutorial     | Especially for new personas/major workflows; not every narrow task needs a lesson.                                          |
| Completing a real task or recovery path                               | How-to guide | One per outcome; include verification and safety.                                                                           |
| Exact facts: options, limits, signatures, states, errors, permissions | Reference    | Structured, terse, and complete for its scope.                                                                              |
| Mental model, relationships, tradeoffs, rationale, boundaries         | Explanation  | **Every major topic gets an Understand page.** Do not mark it unnecessary because a reference or how-to mentions the facts. |

A missing form is a gap unless a written reason explains why that form has no distinct job for this topic. "Covered by another form" is never sufficient. Use `not-needed` sparingly and record it in [content-matrix.md](content-matrix.md). Mark `not-applicable` only when the persona or topic itself does not apply to the product.

See [topic-inventory.md](topic-inventory.md) for sources, inventory shape, and understanding-coverage checks.

## Prioritization

Rank use cases by four factors: criticality of the outcome, frequency, risk of failure or irreversibility, and severity of the documentation gap. Assign `P0`, `P1`, or `P2`:

- `P0`: critical or high-risk outcome with no usable page, or a documented path that is wrong and dangerous.
- `P1`: frequent outcome with a missing or weak required form, or an uncommon but high-impact gap.
- `P2`: useful improvement where a working page already exists or the outcome is rare and low-risk.

Use the same priority on the use case row in the content matrix. Do not prioritize by feature launch order.

## Persona gateways

Each persona gets a sub-site at `<docs-root>/<persona-slug>/`. Its home page, `index.md`, is the persona gateway. It is a wayfinding layer and the sub-site home, not a tutorial or reference page. Load [voice-gateway.md](voice-gateway.md) for gateway and docs-home copy. Write concise, audience-aware second-person wayfinding copy (`you`), naming the persona's situation and desired outcomes; if the project's established voice uses neutral third person for landing pages, stay consistent within the gateway.

The sub-site holds the persona's forms as sibling directories: `tutorials/`, `how-to/`, `reference/`, and `explanation/`. Create only the directories that contain real pages. The docs home at `<docs-root>/index.md` links to all persona sub-sites. Shared pages live in one owning persona's sub-site and are linked from other gateways; see [documentation-architecture.md](documentation-architecture.md).

**Use cases are planning inputs, not a published gateway table.** They belong in `04-use-cases.md` and the content matrix to decide what to write. The published gateway presents the resulting articles directly, framed by the four needs readers recognize: Learn, Do, Reference, and Understand.

Template outline:

```markdown
# [Persona name]

One or two sentences: who this page is for and what they do with the product.

## Overview

Two to four short paragraphs or high-level points that give this persona a
mental model of the system: what they are responsible for, the main parts
they touch, the key boundary or concept to understand, and links to the core
Understand pages. This is orientation, not a low-level fact dump.

## Learn

- [Tutorial title](tutorials/<slug>.md) — One line on what the reader will build or learn.

## Do

- [How-to title](how-to/<slug>.md) — One line on the task this guide completes.

## Reference

- [Reference title](reference/<slug>.md) — One line on the facts this page covers.

## Understand

- [Explanation title](explanation/<slug>.md) — One line on the concept or tradeoff discussed.

## Related personas

- [Other persona](../<other-persona>/index.md) — handoff or overlap.
```

The `Overview` is the gateway's high-level framing: it should answer "what kind of system am I working in and where do I fit?" Do not put toolchain lists, configuration tables, endpoint rules, or migration mechanics here; move those to Reference/Understand and link them. Do not publish authoring metadata such as "Status: assumed" or source-evidence notes in a gateway; keep that in the run workspace.

Only include a need section when the persona has real pages for that form. Do not show empty headings, placeholder links, a use-case matrix, or a separate `Start here` list; missing forms remain gaps in the content matrix and decisions. Within each section, use short outcome-oriented link text and an optional one-line description. Link every page that serves the persona, including shared pages in another persona's sub-site. Keep the gateway free of procedures, option tables, and marketing copy. Link from each content page back to its own gateway with `../index.md` as specified in [cross-linking.md](cross-linking.md).

### Presenting personas on the docs home and other entry pages

A persona listing or card should help a reader recognize themselves and see what they will find, not just name product features.

- **Explain the product before the persona list.** The docs home starts with a plain-language "What is `<product>`?" section, core concepts, and optionally one small flow diagram. A visitor from a shared link should not have to open a gateway or explanation page to learn what the product is. Avoid tech-stack descriptions and marketing copy.
- **Say who the persona is.** Describe the role, context, goal, or constraint in one or two sentences: "Platform engineers who install, upgrade, and recover Larkspur in Kubernetes" is clearer than "Deployment features."
- **Give concrete examples of the documentation.** Link two to four real articles the persona will use, with their titles and a brief note about why each matters (for example a first-deployment tutorial, an upgrade or rollback how-to, a values reference, and a deployment-model explanation). Prefer links that span the persona's needs over a feature inventory.
- **Give the persona an overview, not a fact dump.** The docs home or gateway should orient the persona with a high-level model of the system and its main concepts; detailed facts belong in Reference/Understand pages.
- **Use reader-facing language.** Do not expose internal authoring terms or file names (`index.md`, `docs/`, "sub-site", "use-case matrix") in published text unless the reader needs the path to do something.
- On a docs home or portal page, use cards/grids or a compact role section if the framework supports them; otherwise use short role headings with a description and example links. See [starlight-and-preview.md](starlight-and-preview.md) for a Starlight splash-page example.

Status labels:

- `assumed`: inferred from code, interfaces, or intent; no direct user confirmation.
- `partially-verified`: supported by issues, support threads, owner answers, or limited observation.
- `verified`: confirmed by real user contact or accountable owner sign-off.

Keep the status in the workspace persona record with its evidence and do not publish it in gateways or the docs home. Never present an assumed persona as validated.

## Gateway lifecycle

Create a persona sub-site and gateway when a persona has distinct goals, vocabulary, constraints, permissions, or docs paths. Merge sub-sites when their use cases and linked pages substantially overlap. Split a sub-site when one role spans divergent environments or decisions such as an operator who also owns security review. Retire a persona sub-site when the persona no longer applies: remove inbound links, redirect old URLs (or rewrite in place on redirectless platforms) if it was published, and record the reason in the coverage notes. Do not create gateways or directories for non-applicable categories.

## Discovery and validation workflow

1. Read existing planning personas and docs inventory. Note what is already evidenced and what is stale.
2. Inspect OpenSpec specs/change proposals, the underlying code, configuration, deployment, tests, and support signals for actor and interface evidence. Reconcile spec intent with current implementation.
3. Draft candidates against the mandatory coverage checklist, including non-applicable categories and reasons.
4. Extract use cases per persona in outcome form, with evidence and form needs.
5. Ask the user one batched set of questions to confirm or correct the draft:
   - Which personas reflect real users, and which are assumptions?
   - Which persona is primary if only one can be served well?
   - Walk through a typical first task and a typical failure for each key persona.
   - What constraints, permissions, environments, or handoffs are missing?
   - Which support issues or workarounds recur most often?
   - Which candidate categories are genuinely not applicable, and why?
   - What accessibility, localization, or compliance requirements apply?
6. Record statuses, open assumptions, and validation needs. Revisit them during review and after release feedback.
7. Hand the validated persona and use case list to [content-matrix.md](content-matrix.md) and the gateway links to [cross-linking.md](cross-linking.md). Multi-page work runs in the workspace described in [scratch-workspace.md](scratch-workspace.md).

## Anti-patterns

- Defining personas by feature or UI screen instead of role and outcome.
- Inventing marketing or aspirational personas with no evidence or use cases.
- Creating dozens of personas; prefer fewer, well-evidenced gateways.
- Treating a persona gateway or sub-site as a fifth form, or dumping tutorials, reference, and explanations into the gateway.
- Publishing a literal use-case table or `Start here` list in a persona gateway instead of framing articles under Learn / Do / Reference / Understand.
- Creating top-level form directories shared by all personas instead of persona sub-sites.
- Duplicating shared pages across persona sub-sites instead of linking to one canonical owner.
- Writing procedures or option tables directly in a gateway instead of linking to content pages.
- Copying internal planning documents or sensitive research into published docs.
- Omitting front-end or system-level user groups without recorded reasoning.
- Labeling assumed personas as verified.
- Listing pages in a gateway that do not exist, or leaving served pages unlinked.
