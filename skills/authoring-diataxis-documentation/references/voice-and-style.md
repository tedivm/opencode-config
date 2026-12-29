# Voice and Style

## Contents

- [Human docs are not agent instructions](#human-docs-are-not-agent-instructions)
- [Form voice matrix](#form-voice-matrix)
- [Form-specific voice references](#form-specific-voice-references)
- [Concision and structure](#concision-and-structure)
- [Language and terminology](#language-and-terminology)
- [Accessibility and inclusive language](#accessibility-and-inclusive-language)
- [Links and cross-references](#links-and-cross-references)
- [Code, UI, and technical formatting](#code-ui-and-technical-formatting)
- [Locale-neutral language](#locale-neutral-language)
- [Persona calibration](#persona-calibration)
- [Reworking mixed-voice text](#reworking-mixed-voice-text)
- [Quick rewrite table](#quick-rewrite-table)
- [Final checks](#final-checks)

## Human docs are not agent instructions

This skill is agent-facing reference material. It is dense, repetitive by design, and written to make an agent reliable. Product documentation is for humans who skim, search, and return to a page mid-task.

Do not copy the skill's density, sentence length, or reference-style prose into docs. Human docs should be **shorter, simpler, and more pointed**: one idea per paragraph, useful headings, direct verbs, and formatting that lets readers scan.

- Do not publish authoring vocabulary: "use case", "content matrix", "compass", "form purity", "sub-site", "index.md", "docs/", "link plan", "selected from", "evidence derived from", or status labels such as "assumed".
- Do not write a page that sounds like it is proving it met a checklist. Remove meta-commentary about why the page exists or how it was researched.
- Prefer showing the fact, example, table, or diagram over explaining the page structure.

## Form voice matrix

A content page has exactly one primary form. A persona gateway is a wayfinding layer, not a fifth form.

| Dimension          | Tutorial                                                                                    | How-to guide                                                                                         | Reference                                                                          | Explanation                                                                                      | Persona gateway                                                                                                                  |
| ------------------ | ------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| Reader stance      | Learning by doing; guided first experience                                                  | Working toward a specific outcome                                                                    | Working; needs an exact fact                                                       | Studying; reflecting away from the task                                                          | Wayfinding; locating pages for a desired outcome                                                                                 |
| Person and pronoun | First-person plural (`we`) with imperative steps; `you` when needed                         | Second person (`you`), often implied                                                                 | Third person; impersonal; no reader address                                        | Third person; occasional `you` to connect to practice                                            | Second person (`you`); names the persona's situation; narrow third-person landing voice allowed if consistent                    |
| Tense and mood     | Future for the plan; present for actions; imperative for steps                              | Present tense; imperative steps; conditional branches                                                | Present tense; declarative and factual                                             | Present tense; past for verified history; discursive                                             | Present tense; declarative and directive wayfinding                                                                              |
| Title patterns     | Outcome-led lesson: "Build a `<thing>`"                                                     | "How to `<goal>`"                                                                                    | Noun or identifier matching the machinery                                          | Topical noun phrase, question, or claim; "About `<topic>`" is occasional, not the default        | `<Persona>`; main sections are Learn, Do, Reference, Understand                                                                  |
| Allowed moves      | Guided practice; checkpoints; safe defaults; one path; minimal explanation                  | Prerequisites; ordered steps; branches; verification                                                 | Facts; tables; constraints; defaults; warnings; short examples                     | Context; mechanisms; diagrams; tradeoffs; alternatives; history; attributed opinion              | Short high-level overview; use-case-free need sections with links and one-line outcomes                                          |
| Forbidden moves    | Unbounded exposition; exhaustive reference; optional detours                                | Teaching concepts; history; exhaustive option lists; unrelated tasks                                 | Instructions; rationale; opinion; marketing; narrative                             | Step-by-step procedures; exhaustive tables; marketing; speculation                               | Low-level fact dumps; procedures; option tables; use-case matrices; authoring metadata                                           |
| Example opening    | "In this tutorial, we will build a small service that reads a queue and logs each message." | "To rotate an API key without downtime, create the replacement, deploy it, then revoke the old key." | "`rotate` issues a replacement API key and marks the previous key for revocation." | "Key rotation limits the impact of a leaked credential by giving old keys a predictable expiry." | "You deploy and operate Larkspur in Kubernetes. Start with the deployment model, then use the guides for upgrades and recovery." |

## Form-specific voice references

Load the dedicated voice reference for the form you are writing, along with this file's universal rules. Do not blend profiles: a tutorial's "we" or a how-to's conditional steps should not leak into an explanation, and reference pages should stay impersonal.

- Tutorials: [voice-tutorial.md](voice-tutorial.md)
- How-to guides: [voice-how-to.md](voice-how-to.md)
- Reference: [voice-reference.md](voice-reference.md)
- Explanations: [voice-explanation.md](voice-explanation.md)
- Persona gateways and docs home: [voice-gateway.md](voice-gateway.md)

For multi-page work, use separate writers for different forms. A single writer covering all four forms in one pass tends to flatten them into one generic documentation voice; form-specialized subagents preserve the distinction. See [subagent-playbook.md](subagent-playbook.md).

## Concision and structure

- **Short paragraphs:** most 1–3 sentences, one idea each. Cut warm-up sentences, restatements, and second explanations.
- **Bullets are for parallel items, not paragraphs:** if a bullet exceeds about two sentences, split it or convert the content to a table/diagram/list of steps.
- **Use the format the content calls for:** tables for sets of facts, diagrams for relationships/flow/state, steps for procedures, callouts for warnings, code blocks for examples. See [formatting-and-structure.md](formatting-and-structure.md).
- **Avoid walls of text and mega-bullets.** If a section has several paragraphs with no heading, table, diagram, or example, restructure it.
- **Cut by default:** delete repeated facts, filler transitions, marketing adjectives, and obvious advice.
- **Depth is not length:** deeper pages add new relationships, examples, constraints, or tradeoffs—not more restatements.
- **Gateway overviews are high-level:** give the persona a mental model and links to Understand pages. Keep toolchain versions, config tables, endpoint details, and migration rules on Reference/Understand pages.
- **The docs home explains the product:** open with plain user-facing language about what the product is, who it is for, and what people do with it; then core concepts and role/need links. Avoid tech-stack detail, marketing adjectives, and role-only directories.

## Language and terminology

- Use plain, concrete language. Keep precise technical terms; remove decorative jargon.
- Define unfamiliar terms at first use for the target persona, then use the term consistently. Link to explanation/reference instead of expanding a definition into a digression.
- Use one canonical term per product concept; match exact spelling, casing, and punctuation used by the product, CLI, API, and UI.
- Remove filler and inflated phrasing: "please note that", "it should be noted", "in order to", "prior to", "utilize", "leverage", "in the event that". Write "to", "before", "use", "if".
- Remove marketing and unverifiable praise: "powerful", "seamless", "best-in-class", "revolutionary", "user-friendly", "blazing fast". Replace with observable facts.
- **Use plain copulatives and verbs.** Write "is", "are", and "has" instead of inflated substitutes such as "serves as", "stands as", "represents", "marks", "functions as", "features", "boasts", or "holds the distinction of". Say "The server is a Go process", not "The server serves as a Go process".
- **Do not inflate significance or legacy.** Avoid claims that a feature "plays a pivotal role", "underscores importance", "marks a shift", "reflects broader trends", "shapes discussions", or leaves an "enduring legacy". State what it does and the concrete consequence. Give specific facts, not grand claims.
- **Watch inflated vocabulary clusters.** Words such as _additionally_, _align with_, _bolster_, _crucial_, _deep dive_, _delve_, _emphasize_, _enduring_, _enhance_, _foster_, _garner_, _highlight_, _interplay_, _intricate_, _landscape_, _meticulous_, _pivotal_, _robust_, _showcase_, _tapestry_, _testament_, _underscore_, _valuable_, and _vibrant_ are not forbidden individually, but clusters of them usually hide a simpler point. Prefer _also_, _supports_, _has_, _important_, _shows_, _careful_, _complex_, _system_, _useful_, _strong_, or the actual fact.
- **Name exact relationships.** Write "is a member of", "reads from", "validates", or "sends to" instead of vague phrases such as "is associated with", "is connected to", or "in connection with".
- **Name the source or decision.** Do not attribute claims to "experts", "industry reports", "observers", "some critics", or "widely" unless you identify who and where. For project decisions, say "the project" or link the design record; for uncertain facts, state what is verified and what is unknown.
- **State things directly instead of rhetorical contrasts.** "Not just X, but Y", "not X—it's Y", and "Y rather than X" are tiring when used as a default. State what the thing is first. Use a contrast only to correct a concrete misconception, and name the misconception plainly.
- **Do not force lists of three.** Use the actual number of items. Triads of adjectives or nouns ("fast, flexible, and secure") and three-part summaries sound generic and pad the text.
- **Avoid boilerplate challenge/outlook endings.** Do not close with "Despite its …, X faces challenges…" followed by speculation about future potential. State concrete limits, tradeoffs, and conditions; omit speculative uplift.
- **Do not hedge about missing sources.** Avoid "based on available information", "details are limited", "it is important to note", or speculation about undocumented gaps. State what is verified, cite it, or say plainly that the topic is out of scope.
- **Use em dashes sparingly.** Prefer periods, commas, colons, or parentheses when they are clearer. Do not use emoji in headings or body prose, do not use title case for section headings, and do not overuse bold as a substitute for headings or structure.

## Accessibility and inclusive language

- Avoid ableist, violent, and gendered metaphors: "blind spot", "sanity check", "crazy", "dumb", "crippled", "kill the process", "guys". Use direct alternatives.
- Use gender-neutral language and singular "they" for an unknown person.
- Do not rely on color, shape, position, or direction alone: "Select **Save**", not "click the blue button"; link targets instead of "see above/below".
- Give informative diagrams and images concise alt text and natural captions; complex diagrams need an accessible description via semantic markup (figure/figcaption, SVG title/desc, aria-describedby) or nearby prose that conveys the relationships. Do not label visible text "Text equivalent" or similarly performative compliance tags. Mark decorative images as decorative where supported.
- Do not put essential instructions or code only in an image or screenshot. Keep the surrounding prose, code, and accessible markup sufficient to understand the relationship without seeing the visual.
- Follow [visuals-and-diagrams.md](visuals-and-diagrams.md) for Mermaid, SVG, light/dark themes, and screenshots.
- Use real headings, lists, and tables for structure; do not fake headings with bold paragraphs.
- Use descriptive links that make sense out of context; do not repeat identical link text for different destinations.
- Use varied, realistic examples without stereotypes. Never include real credentials, personal data, private hostnames, or customer data.

## Links and cross-references

- Every content page links to its persona gateway(s) and relevant same-topic pages in the other forms. Every gateway links to every page serving that persona. Follow [cross-linking.md](cross-linking.md).
- Link same-topic pages across Learn/Do/Reference/Understand freely; cross-form coverage is expected. Do not delete a page because another form mentions the same topic.
- Use descriptive link text naming the destination or action: "See [Configure retries](...)." Never "click here", "this link", "read more", or a bare URL.
- Link the first useful occurrence or a Related section; do not link every repeated term.
- **Link names, not just concepts.** When a page names a technology, framework, library, database, platform, protocol, standard, API, or external service, link the name to official docs/specs/repo on first useful mention or in a toolchain/reference table or External references section. External links are expected coverage, not optional garnish; don't repeat the same link in every paragraph.
- Verify external URLs resolve and name the source in the link text; prefer official/primary sources over blogs or search results. Do not invent URLs from memory. Never use "here", "this link", or a bare URL as the label.
- State essential facts and steps locally and link out for prerequisites, depth, or authoritative reference; do not outsource core instructions to volatile pages.

## Code, UI, and technical formatting

| Element                         | Convention                                                                      | Example                         |
| ------------------------------- | ------------------------------------------------------------------------------- | ------------------------------- |
| UI label/control                | Bold as shown in the interface                                                  | Select **Save**.                |
| Command, flag, path, key, value | Inline code with exact casing/punctuation                                       | Run `app deploy --env staging`. |
| Placeholder                     | Inline code with angle brackets; explain on first use                           | `<api-key>`, `<workspace-id>`   |
| UI path                         | Bold labels separated by `>` per repository convention                          | **Settings > Security**         |
| Block content                   | Fenced code block with a language tag; separate input and output when ambiguous | ` ```bash `                     |

- Use "select" for UI controls/links, "enter" for text, "run" for commands; reserve "click" for pointer-specific instructions when the distinction matters.
- Use bold sparingly for UI labels, warning leads, and table headers; no all-caps or bold sentences.
- Use straight quotes and exact symbols inside code; do not write placeholder angle brackets outside code where they may parse as HTML.
- Prefer text commands and code blocks over terminal screenshots; show output only when it adds verifiable meaning and mark elided output.
- Use consistent placeholder names; avoid realistic secret formats.

## Locale-neutral language

- Choose one language variant per docs set; do not mix US/UK spellings or vocabulary.
- Avoid idioms, slang, sports metaphors, cultural references, and humor that do not translate.
- Use ISO 8601 dates (`YYYY-MM-DD`) or spell the month; use labeled time zones (`14:00 UTC`).
- Avoid relative time words ("today", "tomorrow", "next week", "new", "currently", "recently", "soon") unless anchored to a version or date.
- Use a decimal point and explicit units; use ISO currency codes where currency appears.

## Headings, tables, and examples

- One H1 per page; follow heading hierarchy. Make headings descriptive and scannable; avoid "Miscellaneous", "Details", "More".
- Match heading style to form: outcome-led tutorial titles, "How to..." guides, noun/identifier reference, topical/why explanation (do not default to "About ..."), persona/need gateway headings.
- Use tables for parallel facts, not sequential steps or narrative. Include headers, keep cells short, put units in headers, code-format literal values.
- Make examples realistic, minimal, verified, and consistent across pages.
- Follow repository conventions for lists, punctuation, capitalization, and admonitions; do not invent parallel conventions.

## Persona calibration

Use persona gateways and the content matrix to identify who a page serves; calibrate from documented personas in each persona sub-site's `index.md`, not stereotypes. The form's stance, tense, person, and allowed moves stay fixed.

| Dimension     | Calibration move                                                                                            | What does not change                           |
| ------------- | ----------------------------------------------------------------------------------------------------------- | ---------------------------------------------- |
| Vocabulary    | Use terms the persona knows; define unfamiliar terms once and link to explanation/reference                 | Form stance and voice                          |
| Examples      | Use the persona's environment, tools, data, scale; keep examples valid and verified                         | Accuracy requirements                          |
| Prerequisites | State required access/knowledge/setup/version explicitly in tutorials/how-tos; reference states constraints | Information the reader needs                   |
| Perspective   | In explanation, address the persona's concerns/tradeoffs while representing alternatives fairly             | Attribution and reference neutrality           |
| Gateway       | Name the persona and desired outcomes; link every page serving them                                         | Gateway remains wayfinding, not a content form |

**Illustrative calibration, same how-to form:** An application developer variant says "Before starting, have an API key with the `tokens:write` scope and the SDK installed," then shows SDK calls. A platform operator variant says "Before starting, confirm the `admin` role on the target cluster," then shows CLI or manifest steps. Both remain second-person imperative procedures; vocabulary, prerequisites, and tooling differ.

If one page genuinely serves two personas, write shared prose neutrally and state role-specific conditions explicitly. Create separate variants only when vocabulary, environment, prerequisites, or access differ enough that a shared page would mislead.

Shared same-form pages live in one owning persona sub-site; link other gateways across. Do not clone pages across sub-sites just to preserve voice. Do duplicate the topic across forms; that is expected coverage.

## Reworking mixed-voice text

1. Identify the primary form each page must have. Ask what the reader needs at that moment: guided lesson, task procedure, fact, understanding, or navigation. Use [router.md](router.md) and [diataxis-model.md](diataxis-model.md) when uncertain.
2. Mark each paragraph/sentence by function: action, fact, explanation, perspective, marketing, duplication. Move non-fitting material to the page where that function belongs; note the split in the workspace. Do not simply delete useful cross-form coverage.
3. Rewrite retained sections in the voice profile for their form; load the matching `voice-<form>.md` guide. Change rhetorical structure, not just pronouns.
4. Replace vague references with descriptive links; add required persona and same-topic cross-form links.
5. Verify technical claims/examples, then run the checks in [quality-review.md](quality-review.md). Record large rewrites/migrations with [scratch-workspace.md](scratch-workspace.md), following [update-existing-docs.md](update-existing-docs.md) or [migrate-existing-docs.md](migrate-existing-docs.md) with the [generate-from-scratch.md](generate-from-scratch.md) base playbook.

## Quick rewrite table

| Original                                                                                        | Problem                                                                | Rewrite                                                                                                       |
| ----------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- |
| "Simply click Save to easily configure the widget."                                             | Ease claims; vague UI verb                                             | "Select **Save**." (how-to)                                                                                   |
| "The widget will be saved by the system automatically."                                         | Future tense; passive voice                                            | "The system saves the widget automatically." (reference)                                                      |
| "Our powerful widget is the best way to manage data."                                           | Marketing; unattributed opinion                                        | "The widget stores data in `<format>` and supports `<operations>`." (reference)                               |
| "Click here for details."                                                                       | Non-descriptive link text                                              | "See [Configure widget retries](...)." (how-to)                                                               |
| "Authentication uses a token. This is because tokens allow stateless verification."             | Reference fact + explanation mixed                                     | "Requests include a bearer token." (reference); link "Stateless verification" (explanation).                  |
| "To fix the error, see below. The error means the cache is full."                               | Recovery + explanation mixed; vague pointer                            | "For recovery, see [Clear a full cache](...). For background, see [Cache eviction](...)."                     |
| "It should be noted that the command may possibly fail if the flag isn't set."                  | Hedging; weak modal; vague cause                                       | "The command fails if `--flag` is not set." (reference)                                                       |
| "In order to rotate the key, you should first create a new one."                                | Wordy; ambiguous "should"                                              | "To rotate the key, create a replacement key." (how-to)                                                       |
| "You might want to consider checking the logs."                                                 | Vague suggestion                                                       | "Check the logs for `ERROR` entries." (how-to)                                                                |
| "New feature: widgets now support templates!"                                                   | Time-sensitive marketing                                               | "Added in `<version>`: widgets support templates." (reference/release note)                                   |
| "We think JSON is better than YAML."                                                            | Unattributed opinion; no criteria                                      | "The project uses JSON because `<reason>`; YAML remains preferable when `<condition>`." (explanation)         |
| "Toolchain: Go 1.27, Node 26, just, Docker, Chi, Huma, bun, goose, Atlas, SvelteKit..."         | Mega-bullet of parallel facts                                          | Table with component/version/use rows.                                                                        |
| "The cache serves as a pivotal component, underscoring its role in the evolving landscape."     | Inflated copular verb, significance puffery, vague vocabulary clusters | "The cache stores recently read records in memory, so repeated reads avoid a database query."                 |
| "It's not just a scheduler—it's a durable wake system."                                         | Rhetorical negative parallelism                                        | "The scheduler queues durable wake runs, records steps, and retries failed leases."                           |
| "Experts widely recommend this approach; it aligns with best practices."                        | Vague authority; unsupported generalization                            | "The project uses this approach because [source/decision]. See [Design record](...)."                         |
| "Despite its simplicity, the service faces challenges; future work could unlock its potential." | Formulaic challenges/outlook ending with speculation                   | "The service runs as one process. Scaling out requires cross-instance fanout and shared worker coordination." |
| "Based on available information, details are limited, but it likely uses SQLite."               | Empty hedge and speculation about sources                              | "It uses SQLite for local storage. See [Configuration reference](...)."                                       |

## Final checks

- [ ] Human docs do not copy the skill's agent-facing density or authoring jargon.
- [ ] Each page has one primary form and corresponding voice profile; the dedicated form voice reference was loaded; persona calibration changes vocabulary/examples/prerequisites without changing form.
- [ ] Paragraphs are short, headings scannable, facts are in tables/diagrams/code where appropriate, no mega-bullets or prose walls.
- [ ] Plain, active, present-tense language; consistent terminology; jargon defined for the persona.
- [ ] Uses plain is/are/has verbs; no inflated significance/legacy claims, vocabulary clusters, vague association/attribution, rhetorical negative parallelism, forced triads, boilerplate challenge/outlook endings, or empty source hedging.
- [ ] Formatting is restrained: sentence-case headings, no emoji, em dashes used sparingly, bold not abused as a heading substitute.
- [ ] No ease claims, marketing, ableist/gendered language, or locale-specific idioms.
- [ ] Links are descriptive and complete: gateways link every serving page; content pages link gateways and same-topic pages across forms; no authoring metadata leaks.
- [ ] Code, UI paths, placeholders, headings, tables, and examples follow formatting rules and are verified.
- [ ] Page passes [quality-review.md](quality-review.md), [formatting-and-structure.md](formatting-and-structure.md), and [cross-linking.md](cross-linking.md).
