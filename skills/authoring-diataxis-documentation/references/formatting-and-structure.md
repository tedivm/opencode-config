# Formatting and Structure

## Contents

- [Shape follows content](#shape-follows-content)
- [Format chooser](#format-chooser)
- [Rich pages without padding](#rich-pages-without-padding)
- [Docs home and portal entries](#docs-home-and-portal-entries)
- [Persona gateway overviews](#persona-gateway-overviews)
- [Concision rules](#concision-rules)
- [Anti-patterns](#anti-patterns)
- [Review checklist](#review-checklist)

## Shape follows content

Good documentation is not prose with occasional headings. Match the presentation to the shape of the information, and vary the page when the material calls for it.

- **Facts with repeated attributes** → a table, not a paragraph.
- **Sequence or procedure** → numbered steps; add a flow diagram when order, branches, or state matter.
- **Relationships, boundaries, data flow, lifecycle** → a diagram plus a short explanation.
- **Options, tradeoffs, comparisons** → a table, decision matrix, or side-by-side bullets with criteria.
- **Warnings, preconditions, side effects** → callout/admonition blocks where the framework supports them; a short bold lead where it does not.
- **Inputs and outputs** → fenced code blocks with language tags; separate commands from output.
- **Alternatives for different reader situations** → short conditional branches, not one long list.
- **Repeated links or page sets** → cards, compact lists, or a small table if the framework supports them.

Formatting is not decoration. It is how readers scan, compare, and find the one fact they need. A page can be short and rich at the same time.

## Format chooser

| Information shape                                  | Prefer                                                                                                              | Avoid                                                                                                        |
| -------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------ |
| Toolchain, versions, capabilities, limits, options | Table with one row per item and a Docs/official link column or linked names                                         | One bullet containing ten comma-separated facts; unlinked technology names                                   |
| Steps that change state                            | Numbered steps with one action and one result per step                                                              | Dense paragraph procedure                                                                                    |
| "A talks to B, which calls C" or state transitions | Mermaid/SVG diagram plus natural caption/surrounding prose—only when steps/table/prose do not already make it clear | Paragraphs that force the reader to draw a mental graph; diagrams that merely duplicate adjacent steps/table |
| "X vs Y" or "when to use X"                        | Comparison table or explicit criteria                                                                               | Neutral prose that never states a preference                                                                 |
| Architecture or system overview                    | Short orientation, one or two diagrams, links to deeper explanations                                                | One page that tries to contain every subsystem                                                               |
| Reference facts                                    | Headings and tables per object/operation                                                                            | Narrative prose with facts buried inside                                                                     |
| Warnings or irreversible effects                   | Callout/admonition next to the action                                                                               | "Be careful" in the middle of a paragraph                                                                    |
| Examples                                           | Short fenced code block with expected result                                                                        | Screenshot of terminal output                                                                                |
| Many equal links                                   | Cards or compact list with one-line outcomes                                                                        | Long prose paragraphs containing links                                                                       |

Use the framework's native components when available (admonitions, tabs, cards, tables, code blocks). Do not invent inconsistent syntax. If the renderer cannot support a pattern, use the simplest portable Markdown equivalent.

## Rich pages without padding

Richness comes from structure, not word count.

- Open with a one- or two-sentence statement of the page's job. Do not write a long warm-up.
- Use scannable headings that tell the reader what they will learn or do. Avoid headings like "Details", "Overview", or "More".
- Mix formats where the content changes shape: a short intro, a table of constraints, a diagram of flow, a code example, a callout, and a few links. Do not force every page into intro → bullets → bullets → conclusion.
- On a substantive page, use at least one structured element beyond paragraphs: table, diagram, code sample, comparison, checklist, or callout. An explanation page with no visual or table should be deliberate, not accidental.
- Put a diagram near the prose it supports; use a natural caption and surrounding prose or semantic markup for accessible description. Do not use visible "Text equivalent" labels, and do not add a diagram that merely repeats adjacent steps or a table. A diagram is not a substitute for an explanation of the tradeoffs.
- Move detailed facts out of prose into tables or reference pages. Keep the narrative on the mental model and decisions.
- Delete sections that do not serve the page. Do not keep an empty "Limitations" or "Best practices" heading because a template had one.

## Docs home and portal entries

A docs home is not only a role directory. Someone may open it from a shared link with no idea what the product is. Load [voice-gateway.md](voice-gateway.md) for this page's voice.

- **Put the product first.** Use a plain-language "What is `<product>`?" section before role cards or links. Explain what it is, who it is for, what people do with it, and why it exists. No tech-stack list, no marketing adjectives, no internal authoring language.
- **Orient the hero.** The splash hero/tagline should describe the product, not just say "find the right guide for your role."
- **Explain the core ideas.** Add a compact table or short list of the main concepts (for example Organization, Channel, Agent, Loop), each with a one-sentence definition and a link to the deeper explanation. Keep it to the handful a newcomer needs.
- **Show one simple flow when it helps.** If a small diagram makes the product's basic behavior clearer—for example "a person messages an agent, the agent wakes and works, then replies in the channel"—include it with a natural caption and accessible description in surrounding prose/markup, not a visible "Text equivalent" label.
- **Then route by role and need.** Keep role cards and the Learn / Do / Reference / Understand orientation after the product introduction. Link each role's header/card title directly to that persona's overview gateway, then use the body for starter articles.
- **Stay at orientation depth.** The docs home introduces; gateways and Understand pages explain in detail. Do not duplicate their full overview or turn the entry page into a feature catalog.

## Persona gateway overviews

A persona gateway should begin with a **high-level orientation**, not a dump of low-level constraints.

- Replace "What you need to know" walls with `## Overview`: two to four short paragraphs or a compact set of high-level points describing the system from this persona's point of view:
  - what the persona is responsible for;
  - the main parts they interact with;
  - the most important concept or boundary they must understand;
  - where to go for the deeper model.
- Link to the persona's core Understand pages from the overview.
- Do not put toolchain versions, exhaustive endpoint rules, environment-variable details, or migration mechanics in the gateway. Those belong in Reference or Understand pages.
- Use a small diagram or table in the overview only when it genuinely clarifies the persona's mental model; do not add one for decoration.
- Keep each gateway section short. The gateway routes; it should not try to be the documentation.

## Concision rules

Write for humans skimming, searching, and returning to a page. The skill's own reference files are agent instructions; do not copy their density or sentence length into product docs.

- One idea per paragraph. Keep most paragraphs to 1–3 sentences.
- Prefer short declarative sentences and direct verbs. Cut "in order to", "it should be noted", and repeated restatements.
- One action per step in a procedure. Put expected results next to the step.
- A bullet should list a parallel item, not hide a paragraph. If a bullet exceeds about two sentences, split it or convert the content to a table/diagram.
- Do not repeat the same fact on multiple pages unless each page needs it for a different task; link to the canonical page instead. This applies to same-form duplication; cross-form coverage is expected.
- Cut the second explanation of the same idea, the restated introduction, and the summary that adds no new information.
- Make headings, table headers, and link text carry meaning without needing the surrounding paragraph.
- Use the depth the persona and form call for: a member how-to should be tiny; a contributor architecture explanation can be deep, but still scannable and structured.

## Anti-patterns

- **Mega-bullets:** a single bullet containing a full subsystem description, toolchain list, and set of invariants. Convert sets to tables and move rationale to explanation.
- **Wall of prose:** several dense paragraphs with no headings, table, figure, or callout. Split by question, add structure, and cut repetition.
- **Procedural essay:** a how-to that explains concepts for paragraphs before telling the reader what to do. Keep action, link the explanation.
- **Reference narrative:** option lists written as sentences. Make a table with consistent columns.
- **Checklist prose:** a page that sounds like it is proving it met a template. Remove authoring language and write directly for the reader.
- **Fake depth:** a long page that restates the same facts in different words. Depth means new relationships, examples, constraints, or tradeoffs—not more sentences.
- **Inflated significance:** a sentence that puffs up importance with "pivotal", "crucial", "testament", "landscape", "underscores", or "marks a shift" instead of stating the behavior and consequence.
- **Rhetorical tics:** repeated "not just X, but Y" contrasts, forced lists of three, generic challenge/future-outlook endings, or vague "experts say" attribution. State the concrete fact directly.
- **Gateway fact dump:** "What you need to know" with ten low-level facts. Replace with a high-level overview and links.
- **Redundant diagram:** a diagram that only repeats the numbered steps, adjacent table, or prose already on the page. Use the steps/table alone or replace the duplicate with a diagram that adds a relationship the text cannot show.
- **Role directory only:** docs home jumps straight to persona cards and never tells a visitor what the product is. Add a plain-language product introduction and core concepts before the role/need links.
- **Tech-stack intro:** docs home opens with frameworks, deployment topology, or internal architecture instead of a user-facing explanation. Move technical detail to Reference/Understand and keep the entry page product-first.
- **Ornamental visual:** a diagram or screenshot that adds no understanding. Remove it.

## Review checklist

- [ ] The page mixes formats where the content changes shape; it is not one unbroken prose/bullet block.
- [ ] Toolchain/options/constraints are in tables; sequences are steps; flows/relationships have diagrams; warnings are callouts; examples are code blocks.
- [ ] Named technologies, standards, frameworks, platforms, and external services link to official docs/specs/repos—inline, in a Docs column, or an External references section—not just bare names.
- [ ] No bullet or paragraph is a disguised multi-topic dump.
- [ ] The page is concise: no restated intro, no repeated summary, no copy-pasted skill phrasing.
- [ ] Persona gateways give a high-level overview, not low-level facts; detailed constraints live on Reference/Understand pages.
- [ ] The docs home explains what the product is in plain user-facing terms, gives the core concepts, and routes by role/need; it is neither a role-only directory nor a marketing/tech-stack page.
- [ ] Substantive explanations and complex how-tos include useful diagrams/tables where the material calls for them.
- [ ] Visuals have natural captions and accessible descriptions (prose or semantic markup), light/dark handling where applicable, and no visible "Text equivalent" labels; diagrams are useful, not redundant.
- [ ] The page's detail and vocabulary fit its persona and form.
