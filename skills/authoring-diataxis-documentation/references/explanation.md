# Explanation

Explanation is the understanding-oriented Diátaxis form: a discursive treatment of a topic that supports reflection and deepens the reader's mental model. It answers "Can you tell me about...?" and "Why...?" See [Diátaxis: Explanation](https://diataxis.fr/explanation/), [Reference and explanation](https://diataxis.fr/reference-explanation/), and [Quality](https://diataxis.fr/quality/).

**Form voice:** load [voice-explanation.md](voice-explanation.md) alongside [voice-and-style.md](voice-and-style.md). Writers must not blend explanation voice with procedure or reference catalog style; use a separate writer per form on multi-form work.

Understanding is not a token coverage bucket. A docs set with dozens of how-tos/reference pages and only a handful of explanations is under-selected. Every major topic deserves its own bounded explanation, and most need more than one angle.

## Contents

- [Reader state](#reader-state)
- [Selecting explanation topics](#selecting-explanation-topics)
- [Formatting and diagrams](#formatting-and-diagrams)
- [Framing and titles](#framing-and-titles)
- [Discursive voice and rubric](#discursive-voice-and-rubric)
- [Content ingredients](#content-ingredients)
- [Structure and outline options](#structure-and-outline-options)
- [Linking and boundary with other forms](#linking-and-boundary-with-other-forms)
- [Verification](#verification)
- [Good and bad micro-examples](#good-and-bad-micro-examples)
- [Page template](#page-template)
- [Common failures](#common-failures)
- [Final checklist](#final-checklist)

## Reader state

The reader has stepped away from active work to study the subject. The reader seeks context, a mental model, reasons, and consequences, not an immediate procedure or an exact value. The reader asks, imaginatively, "Can you tell me more about `<topic>`?" Explanation serves the development of skill rather than its application. Its scope is a bounded topic, not the whole product.

Choose explanation when the content explains why, how parts relate conceptually, or what tradeoffs and alternatives exist. Use [diataxis-model.md](diataxis-model.md) for classification and [content-matrix.md](content-matrix.md) to identify topics a persona needs explained.

## Selecting explanation topics

Build explanations from the **topic inventory**, not only from features or use cases. Mine planning docs, OpenSpec design/spec material, architecture notes, frontend designs/wireframes, walkthroughs, research notes, tickets, and source comments. See [topic-inventory.md](topic-inventory.md).

- Every major subsystem, domain, workflow, boundary, lifecycle/state machine, design decision, and tradeoff gets an Understand page.
- One page per major topic is the minimum, not the target. A large subsystem may need separate explanations for its architecture, runtime behavior, data model, security boundary, and operational tradeoffs—especially for different personas.
- A topic that appears only as a reference page or as a paragraph inside a how-to is a gap. Do not mark an explanation "not needed" because another form mentions the same facts; different framing is the point.
- Use planning material to identify concepts and questions, then verify current behavior against code/tests. Clearly separate shipped behavior from planned/future design and retired behavior.
- Write for the persona's level: end users need a concise UI mental model; operators need operational system models; integrators need protocol/authority models; contributors can go deep into internals.

## Formatting and diagrams

Explanations fail when they become dense essays. A strong explanation is rich in structure as well as ideas.

- Keep paragraphs short (typically 1–3 sentences) and focused on one idea. Use headings every few paragraphs; never publish a wall of text.
- Use a diagram when architecture, flow, state, sequence, boundaries, or relationships are genuinely clearer visually than as steps or prose—and skip it when the surrounding steps or table already make the relationship obvious. A paragraph that makes the reader build a non-trivial graph in their head is a candidate for a diagram; a simple linear sequence is not. Review both missing useful diagrams and redundant ones.
- Use tables for comparisons, state/ownership matrices, capability sets, and terms. Use callouts for key invariants, common misconceptions, or warnings. Use short examples to make an abstract claim concrete.
- Aim for at least one meaningful visual or structured element on every substantial explanation page where the material supports it (diagram, table, comparison, or annotated flow). Do not add decoration or duplicate a diagram with a table that says the same thing.
- Keep visuals accurate and accessible without performative labels: natural captions and surrounding prose, semantic descriptions via real markup, light/dark legibility, and product terminology in labels. Do not use visible "Text equivalent" labels. See [formatting-and-structure.md](formatting-and-structure.md) and [visuals-and-diagrams.md](visuals-and-diagrams.md).
- Link named external technologies, protocols, standards, frameworks, and platforms to official docs/specs—inline where they support a point or in a short External references section. External references anchor the mental model in authoritative sources; do not leave named standards or dependencies as bare prose.
- **Stay conceptual, not spec-like.** Explain mechanism, relationships, and tradeoffs. Move exhaustive fields, defaults, validation rules, error catalogs, and row-level schema detail to Reference; link it instead of reproducing it. If a draft starts reading like an internal design document or spec, cut it back to the mental model and send the exact rules to reference.
- Do not copy the verbose agent-facing style of this skill. Write concise, pointed human documentation; cut repeated restatements, long wind-ups, and duplicated lists.

## Framing and titles

- Title the page by the concept or question it explains: a topical noun phrase, a question, or a claim ("Authentication", "Database connection policies", "Why write-through caching helps"). "About `topic`" is acceptable occasionally, but do not prefix every explanation with "About".
- Avoid verb-led task titles and bare product identifiers.
- Open with the subject and the question, tension, or misconception the page addresses. Avoid "This page explains..." as the only opening, and avoid a tutorial-style promise of what the reader will build.
- State the boundary of the topic early. Link adjacent topics rather than expanding scope to cover everything related to the product.
- For a series, keep title and heading conventions consistent across pages without forcing an "About…" formula; each page should still be readable alone.
- Keep the page in the explanation form even when the repository labels it "Discussion", "Background", "Conceptual guide", or "Topics".

## Discursive voice and rubric

- Write connected explanatory prose in present tense, using past tense for verified history. Prefer third person; use "you" sparingly when linking an idea directly to the reader's practice, as defined in [voice-and-style.md](voice-and-style.md).
- Develop an argument or line of thought. Use connecting language such as "because", "however", "unlike", "as a result", and "this tradeoff" to join claims.
- Admit perspective where judgment is involved. Attribute opinions to the project, a role, or a named source, state the criteria behind the judgment, and present alternatives fairly.
- Describe mechanisms conceptually. Distinguish descriptive sequences ("the scheduler assigns a job, then records a lease") from instructions ("select a job").
- Do not address the reader as a student, do not market, and do not pad with restatements.

**Rubric:** A paragraph passes when it advances understanding of the topic through context, mechanism, tradeoff, alternative, or implication, and when every claim can be traced to evidence or an explicit perspective. If a paragraph reduces to a fact table, move it to reference. If it becomes an ordered action, move it to a how-to guide. If it exists only to sell the product, delete it.

## Content ingredients

### Context and mechanism

Explain why the subject exists, the problem it addresses, the technical and organizational constraints that shape it, and how its parts interact. Unfold the machinery's internal relationships so the reader can form a working mental model. Keep details at the level needed to understand the topic; an exhaustive set of values, fields, or options belongs in [reference.md](reference.md).

### Tradeoffs, alternatives, and perspective

- Weigh alternatives and counter-examples. State when an approach fits, what it costs, and what it gives up.
- Write "The project treats X as preferable when Y because..." or "Some teams prefer W because Z; W is less suitable when..." rather than asserting a universal best choice.
- Distinguish observed behavior from judgment. Label design decisions and opinions as such, and attribute them to the project or evidence.
- Include the history of a choice only when verified. State historical reasons, version changes, and former constraints accurately, or omit the claim. Do not invent motives for past maintainers.
- Present contrary views without straw-manning them. A useful explanation makes a reasonable alternative look reasonable.

### Diagrams and analogies

- Use a diagram when relationships, boundaries, states, or flows are clearer visually than in prose; skip it when a simple list or table already carries the relationship. Keep labels identical to product terminology and use a natural caption and accessible description via real markup/nearby prose—no visible "Text equivalent" label. See [visuals-and-diagrams.md](visuals-and-diagrams.md) for Mermaid, custom SVG, and screenshot guidance.
- Verify that diagrams match current behavior and that every arrow and label carries the same meaning as the prose. Recheck diagrams after code changes.
- Use an analogy to connect an unfamiliar concept to a familiar one, then state where the analogy breaks down. Keep the mapping consistent and do not let the analogy replace accurate description.
- Avoid analogies that rely on culturally narrow references, stereotypes, or ableist language. See [voice-and-style.md](voice-and-style.md).

### Bounded scope and illustrative examples

- Use a short concrete scenario to illuminate a general claim when it helps the reader reason about the topic. Stop once the point is clear; do not develop a runnable walkthrough.
- Keep the topic bounded by a real or imagined "why" question. Link to other explanation pages for adjacent topics and to how-to guides for actions.
- **Prefer the mental model over exhaustive detail.** If a section becomes a catalog of fields, defaults, validation syntax, or every edge case, move that material to [reference.md](reference.md) and leave the conceptual point here. A useful test: could a reader understand the idea without memorizing the table? If not, add explanation; if the table is the point, it belongs in reference.
- End when the topic has been illuminated. A synthesis or implication is useful; a step-by-step action checklist belongs in a how-to guide.

## Structure and outline options

Choose one outline and adapt it to the topic. Do not force every explanation into the same number of sections, but keep heading style and depth consistent within a documentation set.

- **Problem and rationale:** topic → context and history → how it works → design choices and constraints → tradeoffs and alternatives → implications → Related.
- **Concept and mechanism:** core concept → why it matters → parts and relationships (with diagram) → tradeoffs → common misconceptions → Related.
- **Question or claim:** question or claim → background → evidence and mechanism → limits and counterpoints → synthesis → Related.

Use descriptive headings that reflect the topic, such as "Why leases expire" or "Write-through and write-behind". Avoid generic headings such as "Introduction", "Details", or "Miscellaneous" unless the repository's established pattern requires them. Use one H1, H2 for major sections, and H3 for subsections. Keep paragraphs focused and use transitions to show how ideas connect. Do not end with a checklist of steps; link to a how-to guide when action follows.

## Linking and boundary with other forms

Explanation serves study; reference serves work; tutorial and how-to guide direct action. See [Diátaxis: Reference and explanation](https://diataxis.fr/reference-explanation/) and [The compass](https://diataxis.fr/compass/).

| Aspect            | Explanation                                 | Reference                                | How-to guide                      |
| ----------------- | ------------------------------------------- | ---------------------------------------- | --------------------------------- |
| Reader mode       | Reflection and study                        | Fact lookup while working                | Task execution toward a goal      |
| Question answered | Why; about what                             | What is; which value                     | How is the goal reached           |
| Content           | Context, mechanism, tradeoffs, alternatives | Facts, signatures, defaults, constraints | Ordered actions and checks        |
| Test              | Does the reader understand the topic?       | Can the reader find a certain fact?      | Can the reader complete the task? |

- Link to [reference.md](reference.md) for exact signatures, values, options, and error catalogues. State only enough to support understanding, then link with descriptive text: "For retry counts and backoff values, see [Retry configuration](...)."
- Link to [how-to-guides.md](how-to-guides.md) for procedures and [tutorials.md](tutorials.md) for guided learning. Do not include steps, checklists, or "try it" sections.
- Every content page links to its persona gateway(s) under **Who this is for** and to relevant adjacent forms under **Related** in the footer block, or follows the project's established equivalent. Follow [cross-linking.md](cross-linking.md).
- Never use "click here" or "learn more". Name the destination topic in the link text.
- Keep one primary form per page. Split mixed pages by moving facts to reference and actions to how-to guides, then link the explanation to both.

## Verification

Verify every mechanism, constraint, alternative, and historical claim against authoritative sources before publishing. Use [verifying-technical-claims.md](verifying-technical-claims.md) for the evidence workflow.

- Check behavior against code, tests, schemas, specifications, API documentation, or observed output on the documented version. Do not rely on memory or analogy.
- Check history and rationale against accepted decision records, design documents, changelogs, release notes, or commit and issue history. Describe only what those sources support.
- If motivation is not recorded, omit speculation. Do not attribute intent to maintainers without evidence. Distinguish documented facts, reasoned inference, and explicit opinion.
- Check that diagrams, natural captions, and accessible descriptions match verified behavior and use current terminology. Do not publish visible "Text equivalent" labels.
- Check that linked reference, how-to, and persona pages exist and that claims do not contradict them. Recheck explanation pages after the software changes, especially version-scoped details.

## Good and bad micro-examples

| Bad explanation                                                                               | Problem                                   | Good explanation                                                                                                                                                                  |
| --------------------------------------------------------------------------------------------- | ----------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| "Our revolutionary cache makes everything instant and is simply better than any alternative." | Marketing; unsupported superlative        | "The cache keeps recently read records in memory, so repeated reads avoid a database round trip. This trades memory for latency; write-heavy workloads may see less benefit."     |
| "The scheduler polls because the original developers were in a hurry."                        | Invented motive                           | "The scheduler polls the queue every 30 seconds because the upstream service exposes no push notification ([design note](...))."                                                  |
| "To inspect queue depth, open Settings and select Queues."                                    | Tutorial or how-to creep                  | "Queue depth determines how quickly workers drain pending jobs. See [Inspect the queue](...) for the procedure."                                                                  |
| "Options: `--a`, `--b`, `--c`; defaults: ..."                                                 | Reference creep; exhaustive listing       | "Workers claim jobs in priority order; options control lease duration and concurrency, listed in [Worker configuration](...)."                                                    |
| "X is the best database."                                                                     | Unattributed opinion without criteria     | "For read-heavy workloads, the project favors X because it reduces read latency; Y remains preferable when strong multi-region consistency is required."                          |
| "The cache is a refrigerator: it keeps things fresh."                                         | Unbounded analogy that misstates eviction | "The cache resembles a short-term holding area: entries stay only while space and time limits allow. Unlike a refrigerator, eviction can remove an entry before its TTL expires." |

## Page template

```markdown
# <Topic or why question>

<Opening paragraph naming the topic and the why question, tension, or misconception the page addresses.>

## Why <topic> exists

<Context, problem, constraints, and verified history.>

## How <topic> works

<Conceptual mechanism and relationships. Include a diagram only when it clarifies the topic.>

<Natural caption and any accessible description needed; no "Text equivalent" label.>

## Design choices and tradeoffs

<Choices, costs, benefits, and the criteria behind judgments.>

## Alternatives and limits

<Reasonable alternatives, when each fits, and where the chosen approach does not.>

## Implications and common misconceptions

<Consequences for practice and corrections to common misunderstandings.>

**Who this is for:** [<Persona name>](../index.md) · [<Secondary persona>](../../<other-persona>/index.md) (only if shared)

**Prerequisites:** [<Background page>](../explanation/<prereq>.md) (only when the explanation assumes prior reading)

**Related**

- **Learn:** [<Tutorial title>](../tutorials/<slug>.md) (only when directly relevant)
- **Do:** [<How-to guide title>](../how-to/<slug>.md)
- **Reference:** [<Reference title>](../reference/<slug>.md)
- [<Adjacent explanation title>](../explanation/<other-slug>.md)
```

Omit sections that do not serve the topic. Do not publish empty headings. For page variants, see [templates.md](templates.md).

## Common failures

- Speculation, invented history, or unverified claims about maintainers' motives.
- Marketing language, promotional comparisons, or unattributed opinion presented as fact.
- Tutorial creep: guided lessons, runnable walkthroughs, or "you will learn" framing.
- How-to creep: ordered steps, recovery procedures, or action checklists.
- Reference creep: exhaustive option lists, parameter tables, or error catalogues.
- Unbounded scope that tries to explain the entire product or repeats other pages.
- No clear question, tension, or line of thought; the page meanders and never reaches a synthesis.
- Overextended analogies, stale diagrams, redundant diagrams, or diagrams whose meaning exists only visually (no caption/prose or semantic accessible description—not a visible "Text equivalent" label).
- Missing links to persona gateways and other forms, or non-descriptive link text.
- Multiple primary forms on one page, or explanation interleaved into reference and tutorials.
- Under-selection: the docs set has only a token architecture/security essay while most major topics have no explanation page.
- **Reference creep:** explanations that reproduce field lists, defaults, schema tables, validation rules, or complete error catalogs instead of explaining the concept and linking reference.
- **Spec-like density:** long multi-clause paragraphs and exhaustive rule listings that read like an internal design document; split conceptual explanation from reference detail and shorten.
- Dense wall of text: multi-paragraph blobs with no headings, diagrams, tables, or callouts; a page that should be a diagram is a paragraph procedure.
- **Diagram theater:** diagrams that merely repeat adjacent numbered steps or a table, or carry a visible "Text equivalent" label instead of natural caption/prose and semantic accessibility.

## Final checklist

- [ ] Page has one primary form: explanation, with no embedded procedure or exhaustive listing.
- [ ] The topic comes from the topic inventory; if the topic is major, a real Understand page exists rather than only a reference/how-to mention.
- [ ] Title is natural and topical (not a default "About…" formula), and the opening names the topic and question.
- [ ] Page stays conceptual: exhaustive fields, defaults, validation rules, and error catalogs are in reference and linked, not reproduced; no spec-like density.
- [ ] The page provides context, mechanism, tradeoffs, alternatives, and implications within a bounded scope.
- [ ] Judgments are attributed and supported by criteria; alternatives are represented fairly.
- [ ] History and rationale are verified; no speculation or invented motive remains.
- [ ] Structure is rich and scannable: short paragraphs, meaningful headings, at least one diagram/table/comparison/callout where the material calls for it; no prose wall.
- [ ] Diagrams and analogies clarify without misstating behavior; each diagram earns its place (not a redundant restatement), has a natural caption/semantic accessible description, and no visible "Text equivalent" label.
- [ ] Examples illuminate concepts without becoming tutorials.
- [ ] Every factual and historical claim is verified against authoritative sources and version scope.
- [ ] Links to persona gateways, same-topic Learn/Do/Reference pages, and other explanations use descriptive text and resolve.
- [ ] Named external technologies, standards, protocols, and frameworks link to official docs/specs/repos (inline or External references section), with verified URLs.
- [ ] Headings, terminology, tense, and voice are consistent with [voice-and-style.md](voice-and-style.md) and concise per [formatting-and-structure.md](formatting-and-structure.md).
- [ ] Page has passed [quality-review.md](quality-review.md) and [cross-linking.md](cross-linking.md) checks.
