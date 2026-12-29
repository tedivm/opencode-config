# Topic Inventory and Understanding Coverage

## Contents

- [Why topics matter](#why-topics-matter)
- [Sources to mine](#sources-to-mine)
- [Inventory shape](#inventory-shape)
- [Coverage rules](#coverage-rules)
- [Current, planned, and retired topics](#current-planned-and-retired-topics)
- [Scratch integration](#scratch-integration)
- [Coverage checks](#coverage-checks)

## Why topics matter

Use cases answer "what is someone trying to do?" They are necessary but not enough. If planning starts and ends with use cases, the result is usually tutorials and how-to guides, a pile of reference pages, and only a handful of explanations.

**Topics are the conceptual units of the product**: subsystems, domains, workflows, state machines, boundaries, design decisions, lifecycles, and tradeoffs. Each substantive topic should be evaluated for all four Diátaxis forms, especially an understanding page.

A healthy docs set has many explanations, not one "architecture" page plus two security essays. A topic can appear in all four forms because each form serves a different reader need:

- **Learn:** a guided first success with the topic.
- **Do:** a real task involving the topic.
- **Reference:** exact facts, interfaces, states, and constraints.
- **Understand:** why it works this way, how the parts relate, and what the tradeoffs are.

This is not wasted duplication. It is different framing for different reader moments. Never delete an explanation because a reference page mentions the same concepts, and never mark a form `not-needed` just because another form covers the facts.

## Sources to mine

Mine all available source types before building the topic inventory:

- **Planning documents:** architecture, concepts, domain notes, design explorations, walkthroughs, research notes, roadmaps, frontend designs, and wireframes. These are often the richest source of explanatory topics.
- **OpenSpec:** specs, active and archived change proposals, design documents, accepted requirements, and tasks. Read both the current capability and the history of how it changed.
- **Code, tests, schemas, and configuration:** current behavior, invariants, states, boundaries, and constraints.
- **Tickets:** both open and closed issues in the project tracker; recurring problems and historical fixes reveal topics readers need explained.
- **Existing docs and legacy docs:** prior developer docs, READMEs, runbooks, and comments often contain concepts the team already considers important.
- **User research:** interviews, support conversations, and questions that repeatedly need a conceptual answer.

For a new docs set, missing planning topics are a selection failure. For a migration, compare the existing docs against the full source material: legacy docs are the floor, not the ceiling.

## Inventory shape

Add a **Topic inventory** section to `04-use-cases.md` (or `findings/topics.md` for a large project) before building the content matrix:

| Field                 | Meaning                                                                                                                               |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| Topic                 | Short noun phrase or question, e.g. "external identity and delegation", "agent wake lifecycle", "frontend shell and realtime updates" |
| Status                | `shipped`, `planned`, `retired`, or `future`                                                                                          |
| Sources               | Planning/OpenSpec/code/ticket/doc paths that establish the topic                                                                      |
| Reader question       | What should a reader be able to explain after reading the Understand page?                                                            |
| Personas              | Who needs this topic and at what depth                                                                                                |
| Learn candidate       | Tutorial/guided path title, or a reason there is no distinct learning need                                                            |
| Do candidates         | Real tasks that use the topic                                                                                                         |
| Reference candidates  | Exact interfaces, states, tables, errors, or configuration                                                                            |
| Understand candidates | One or more bounded explanation topics and angles                                                                                     |
| Priority              | P0/P1/P2                                                                                                                              |
| Notes                 | Gaps, planned-vs-shipped cautions, shared ownership                                                                                   |

Keep rows at the topic level, not feature level. A large subsystem may need several explanation pages with different angles.

## Coverage rules

- **Default to all four forms for each substantive topic.** Mark a form `not-needed` only when it would genuinely have no distinct job after the topic is considered, with a written reason. "Covered by another page" is not a reason.
- **Every major topic needs an Understand page.** Subsystems, domain models, lifecycle/state machines, security boundaries, integration seams, frontend behavior, and design tradeoffs all need conceptual treatment. If a topic only has a reference or how-to page, the inventory is under-selected.
- **Thin pages are allowed; filler is not.** A short explanation or a compact reference is fine. The page must serve its own need, not repeat another page's paragraphs.
- **Expect cross-form coverage to be substantial.** A mature product commonly has more explanations than a single architecture page; aim for several bounded explanations spread across the domains and personas, not a token "understand" section.
- **Cross-form duplication is intentional.** The same concept can appear in Learn, Do, Reference, and Understand with different framing and detail. Do not remove coverage to satisfy a narrow "no duplication" rule; duplicate _same-form_ pages only when ownership or persona variants require it.
- **Let the audience set depth.** Contributors can get deep runtime/design explanations; operators get operational system models; integrators get protocol/authority models; end users get concise UI mental models.
- **Do not use a single persona as the only owner of a topic.** A topic can have one canonical explanation shared across persona gateways; other personas link to it.

## Current, planned, and retired topics

Planning documents often describe future or target-state design. Use them for concepts and questions, but keep status explicit:

- **Shipped:** document as current; verify against code/tests and note known limitations.
- **Planned/future:** do not present as current. Either omit from current docs or clearly label a bounded "Future direction" section in an explanation; keep it separate from the shipped behavior it extends.
- **Retired:** explain only when readers will encounter dormant tables, old concepts, or migration history; mark it clearly as retired.

When planning and code disagree, state the difference in the decision log and docs only where the reader needs it. The source material is evidence, not an instruction to document unimplemented designs as shipped.

## Scratch integration

- Record the topic inventory in `04-use-cases.md` under `## Topic inventory`, or in `findings/topics.md` and merge it into `04-use-cases.md` before the matrix.
- Add topic names to matrix rows. Matrix rows should now represent a persona × topic/use case, with all four forms considered and explanation cells populated for substantive topics.
- Keep the source path for each topic so reviewers can check that planning/OpenSpec topics were not silently dropped.
- During review, compare the inventory's topic list against published pages and explain every omitted topic or missing form.

## Coverage checks

- Does every major subsystem/domain/concept in planning, OpenSpec, and architecture appear in the topic inventory?
- Does every substantive topic have a real Understand page (or a written, accepted decision not to)?
- Are explanations spread across topics/personas rather than concentrated in one architecture essay?
- Do tutorial/how-to/reference pages link to the understanding page for their topic, and vice versa?
- Are planned/retired concepts clearly separated from shipped behavior?
- If explanations are fewer than references/how-tos by a large margin, treat that as an under-selection warning and revisit the inventory before shipping.
