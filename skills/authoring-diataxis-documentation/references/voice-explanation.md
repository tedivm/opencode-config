# Voice: Explanations

Load this with [voice-and-style.md](voice-and-style.md) and [explanation.md](explanation.md). Universal language, accessibility, and link rules still apply.

## Voice signature

An explanation sounds like a thoughtful engineer walking a colleague through how something works and why. It is discursive enough to connect ideas, but pointed enough to stay readable.

- **Stance:** the reader has stepped back to build a mental model.
- **Tense and person:** present tense, third person; use "you" sparingly when connecting a concept to practice.
- **Rhythm:** short paragraphs, clear conceptual headings, transitions that carry reasoning ("because", "however", "the tradeoff"). Mechanism and tradeoffs come before edge-case detail.
- **Density:** conceptual, not spec-like. Explain the shape of the system and why it is that way; move exhaustive rules to reference.
- **Tone:** reflective, fair, specific. Attribute judgments and state alternatives without hedging or selling.

## Language moves

- Open with the concrete question, tension, or misconception the page answers—not a generic "This page explains…" or a grand claim about why the topic matters.
- Build a line of thought: context → mechanism → choices/tradeoffs → implications. Use direct statements and plain _is/are/has_ verbs; state what happens before explaining its significance.
- Make a diagram or table earn its place: use one when relationships, state, flow, or boundaries are clearer visually; skip it when surrounding prose or a simple table already says the same thing.
- Put exact schemas, option catalogs, validation rules, and exhaustive lookup tables in reference and link them.
- Use verified history only; attribute opinions to the project/evidence. Name the source or decision instead of writing "experts say", "industry practice", or "it is widely believed".
- Link named external technologies, protocols, and standards to official docs/specs.
- When contrasting two ideas, state what each is and why they differ. Do not rely on "not just X, but Y", "not X—it's Y", or "Y rather than X" as a recurring rhetorical move; use a contrast only to correct a specific, named misconception.
- Use the actual number of factors, tradeoffs, or choices. Do not package them into a neat triad unless there are genuinely three.

## Avoid

- Step-by-step procedures, task checklists, or "try it" exercises.
- Reference creep: full fields, defaults, validation syntax, endpoint tables, or row-level schema detail.
- Spec-like density: long multi-clause sentences and endless paragraphs that list every rule.
- Default "About …" titles or textbook formality.
- Significance and legacy inflation: "pivotal moment", "crucial role", "underscores the importance", "marks a shift", "reflects broader trends", "shapes discussions", "enduring legacy", or claims that a design choice changed an "evolving landscape".
- Inflated vocabulary clusters ("robust", "seamless", "intricate", "interplay", "testament", "vibrant", "tapestry", "meticulous", "underscore", "showcase", "delve", "deep dive", "additionally", "foster", "garner", "bolster", "align with") when plain words or concrete facts say it better.
- Vague association ("associated with", "connected to", "in connection with") where the actual relationship is ownership, membership, read/write, or control.
- Vague attribution ("experts argue", "observers note", "industry reports", "widely understood") without a named source or project decision.
- Formulaic "Despite its …, X faces challenges…" sections followed by generic future-outlook speculation. State concrete limitations, tradeoffs, and conditions instead.
- Empty hedging about missing sources ("based on available information", "details are limited", "it is important to note") or speculation to fill a gap.
- Marketing adjectives, invented motives, or unqualified predictions.

## Titles and headings

- Page title: a clear topical noun phrase, question, or claim ("Identity and tenancy", "Why agents wake on work", "How contexts are curated").
- "About `topic`" is acceptable occasionally but not the default pattern.
- Headings: conceptual questions or ideas ("The boundary between loop and channel", "What the cache guarantees"), not generic "Overview" or "Details".

## Micro-examples

| Weak                                                                                                          | Stronger                                                                                                                              |
| ------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| "About Key Rotation" (every explanation titled this way)                                                      | "Key rotation and overlap" or "Why keys overlap during rotation"                                                                      |
| "Legion uses a `context_items` table with columns … and validation rules …" (full schema)                     | "The working context is a curated view over append-only history. Exact fields and operations are in the [context manager reference]." |
| A diagram followed by "Text equivalent: A → B → C, B → D…"                                                    | A caption plus surrounding prose that explains the relationship in plain language.                                                    |
| "This architecture serves as a pivotal shift in an evolving landscape of agent systems."                      | "The server embeds the API, agent runtime, and web app in one process. This keeps deployment to one binary."                          |
| "It's not just a wake loop—it's a durable execution engine."                                                  | "A wake is stored as a durable run with leased steps, so a worker can resume it after a crash."                                       |
| "Despite its simplicity, the design faces challenges around scaling; future work could unlock its potential." | "One process owns the WebSocket hub and wake pool. Scaling out requires cross-instance fanout and shared worker coordination."        |
| "Experts widely consider this boundary crucial; it underscores the system's commitment to security."          | "Workspace guests receive only short-lived tokens. Long-lived provider secrets stay in the kernel vault."                             |

## Checklist

- [ ] One bounded question; conceptual mechanism and tradeoffs are clear.
- [ ] Paragraphs are short and readable; no spec-like density or exhaustive detail.
- [ ] Exact fields/rules live in reference and are linked.
- [ ] Diagrams/tables are useful and not redundant; natural captions, no compliance labels.
- [ ] Title is natural and topical, not a default "About…" formula.
- [ ] Plain is/are/has verbs and direct claims; no significance inflation, vocabulary clusters, vague attribution/association, rhetorical negative parallelism, forced triads, boilerplate challenges/outlook endings, or empty hedging.
- [ ] The page reads like an explanation, not a design spec or procedure.
