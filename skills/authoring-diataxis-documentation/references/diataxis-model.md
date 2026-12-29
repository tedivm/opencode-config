# The Diátaxis Model

The mental model behind every other reference in this skill. Load this file when classifying pages, resolving ambiguity about form, or explaining why content must move. Official source: [Diátaxis](https://diataxis.fr/).

## Contents

- [The four forms](#the-four-forms)
- [The two dimensions](#the-two-dimensions)
- [The compass](#the-compass-as-a-decision-table)
- [The map](#the-map-purpose-question-style-analogy)
- [Classifying existing content](#classifying-existing-content)
- [Mixed and blurred pages](#mixed-and-blurred-pages)
- [Edge artifacts](#edge-artifacts)
- [The lifecycle around the map](#the-lifecycle-around-the-map)
- [Related references](#related-references)
- [Official URLs](#official-urls)

## The four forms

Diátaxis defines four **forms**. Each content page has exactly **one primary form**. A page that tries to serve two forms is a defect to fix, not a hybrid to celebrate.

| Form             | Purpose                        | Question it answers     | Orientation   | Essence                | Analogy                                  |
| ---------------- | ------------------------------ | ----------------------- | ------------- | ---------------------- | ---------------------------------------- |
| **Tutorial**     | Provide a learning experience  | "Can you teach me to…?" | Learning      | A lesson               | Teaching a child to cook                 |
| **How-to guide** | Help achieve a particular goal | "How do I…?"            | Goals         | A series of steps      | A recipe in a cookbook                   |
| **Reference**    | Describe the machinery         | "What is…?"             | Information   | Dry description        | Information on the back of a food packet |
| **Explanation**  | Illuminate a topic             | "Why…?"                 | Understanding | Discursive explanation | An article on culinary social history    |

Distinguish the forms by the **user need**, not by the topic, length, or complexity. A basic procedure for a competent user is a how-to guide; an advanced lesson for an experienced practitioner is still a tutorial. See [tutorials.md](tutorials.md), [how-to-guides.md](how-to-guides.md), [reference.md](reference.md), and [explanation.md](explanation.md).

## The two dimensions

The map is two-dimensional, not a list of four content types.

| Dimension     | Values                      | Meaning                                                                                                                   |
| ------------- | --------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| **Direction** | Action vs. description      | _Action_ directs the user's practice: steps to do. _Description_ states what is the case: facts, concepts, relationships. |
| **Skill**     | Development vs. application | _Development_ is study: building skill and knowledge. _Application_ is work: applying existing skill to a real goal.      |

The diagonal pairing produces the four forms. Note the counterintuitive cell: **explanation** describes what is the case _and_ serves skill development, because understanding is part of study, not an operational task.

## The compass as a decision table

When intuition is unclear—or confidently wrong—apply the [Diátaxis compass](https://diataxis.fr/compass/) as two questions:

1. **Direction:** Does this direct action or describe what is?
2. **Skill:** Does this serve development of skill or application of skill?

| Content…          | …serves the user's…  | …so it is…         |
| ----------------- | -------------------- | ------------------ |
| directs action    | development of skill | a **tutorial**     |
| directs action    | application of skill | a **how-to guide** |
| describes what is | application of skill | **reference**      |
| describes what is | development of skill | **explanation**    |

Apply the compass:

- **At page level** to choose the primary form before writing.
- **At section level** to detect content that does not belong to the page's form.
- **At sentence level** to audit voice and function: a "why" sentence inside a procedure is explanation; an option list inside a lesson is reference.
- **To existing content**: ask what the page currently does, not what its author intended.

Use the terms flexibly during initial sorting. "Directs action" means practical steps and doing; "describes what is" means propositional knowledge and thinking; "development of skill" means study; "application of skill" means work. Do not argue semantics—classify by the user need served.

## The map: purpose, question, style, analogy

See the [Diátaxis map](https://diataxis.fr/map/). Each form occupies a quadrant and implies both expectations for the reader and guidance for the writer.

| Form         | Reader state                                                            | Characteristic style                                                             | Typical failure                                                           |
| ------------ | ----------------------------------------------------------------------- | -------------------------------------------------------------------------------- | ------------------------------------------------------------------------- |
| Tutorial     | Novice or new to the skill; at study; has not asked the right questions | Concrete, guided, single path, imperative with "we", visible results, no options | Becomes a how-to, explains too much, offers choices                       |
| How-to guide | Already competent; at work; knows the goal                              | Conditional imperatives, steps and decision points, no teaching                  | Teaches basics, embeds reference tables, mirrors UI instead of user goals |
| Reference    | At work and consulting facts                                            | Neutral, consistent, complete, scannable, no opinion or instruction              | Contains explanations, tutorials, or prose rationale                      |
| Explanation  | Reflecting, away from immediate work                                    | Discursive, connective, big-picture, may cover history, alternatives, tradeoffs  | Becomes a procedure or a dump of facts                                    |

Each form blurs most easily with its neighbors on the map: tutorials with how-to guides (both direct action), how-to guides with reference (both serve work), reference with explanation (both describe), explanation with tutorials (both serve skill development). Watch those four seams first.

## Classifying existing content

Work from the smallest useful unit. Record a current form, a target form, and a justification from the compass.

1. **Page level.** Read the title, intro, headings, and ending. Ask the two compass questions. If unsure, compare with the map's question: does the page answer "teach me", "how do I", "what is", or "why"?
2. **Section level.** Label every heading and its body with a form. Common intrusions:
   - "Background" or "Why this works" inside a how-to → explanation.
   - "Available options" or a parameter table inside steps → reference.
   - "Step 1…" inside a conceptual article → how-to or tutorial.
   - "You can also…" alternatives inside a lesson → reference or a separate how-to.
3. **Sentence level.** Tag each sentence as action, fact, rationale, option, or motivation. Keep the type that matches the page's primary form; move or delete the rest. A single explanatory sentence is tolerable if it is short and links out; a paragraph is not.

Then choose one of three actions:

- **Keep:** the page already has one dominant form; make smaller fixes only.
- **Split:** non-dominant sections serve a different need and are substantial; extract them into pages of the correct form and replace them with links.
- **Convert:** the page's true user need differs from its current form; rewrite to the correct form. See [update-existing-docs.md](update-existing-docs.md), or for structural replacement follow [generate-from-scratch.md](generate-from-scratch.md) with the [migrate-existing-docs.md](migrate-existing-docs.md) supplement.

## Mixed and blurred pages

Treat a mixed page as a classification problem before treating it as a writing problem. Do not polish a page whose primary form is still undecided.

**Detection signals:**

| Signal                                                 | Likely contamination    | Resolution                                            |
| ------------------------------------------------------ | ----------------------- | ----------------------------------------------------- |
| Tutorial contains "Alternatively…", "If you prefer…"   | Reference or how-to     | Remove options; link to reference or a variant how-to |
| Tutorial stops to explain architecture or history      | Explanation             | Cut to a one-line reason plus link                    |
| How-to begins with concepts or installation lessons    | Tutorial or explanation | Link prerequisites; keep only what this task requires |
| How-to lists every configuration flag                  | Reference               | Move to reference; link the specific values needed    |
| Reference entries include "Why choose…" prose          | Explanation             | Move rationale to explanation; keep entry terse       |
| Explanation contains numbered steps to perform a task  | Tutorial or how-to      | Extract into a page of that form; explain from there  |
| Page title is a topic noun with no visible user need   | Undecided               | Apply the compass, then retitle                       |
| Same page is linked both as a tutorial and as a how-to | Blurred                 | Split by user need; update inbound links              |

**Split procedure:**

1. State the page's primary user need in one sentence. If multiple needs are real, designate one as primary.
2. Tag each section with its true form.
3. Extract misplaced sections into new pages of the right form. Create the target page even if brief; do not leave a section that belongs elsewhere.
4. Replace each extracted section with a descriptive cross-link in the surrounding flow (for example, "For the full list of flags, see Configuration reference." where "Configuration reference" links to the moved page).
5. Rewrite the surviving page to its single form: remove now-unused transitions introduced for the extracted material.
6. Update the persona gateway(s) and any inbound links so every page is linked from the right place. See [cross-linking.md](cross-linking.md).

If the misplaced material is a sentence or two and not worth a page, delete it or fold it into an existing adjacent-form page and link there. Never keep a two-paragraph explanation in a tutorial merely to avoid creating a page.

## Edge artifacts

Some pages are **artifacts**—navigation, records, or generated output—not content pages. They may be useful, but they do not count as a fifth form and must not dilute the four-form model. Assign each artifact a clear role and keep it thin. A persona sub-site home (`docs/<persona-slug>/index.md`) is a gateway artifact, not a fifth form.

| Artifact                              | Role                                                                        | Assignment or handling                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| ------------------------------------- | --------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **README**                            | Repository orientation artifact                                             | Short overview, install pointer, and links. If it contains a first-run lesson, move it to a tutorial and link; do not maintain a second tutorial in the README.                                                                                                                                                                                                                                                                                                                                                                                                      |
| **Quickstart**                        | Ambiguous label                                                             | Classify by need: a fixed guided first success = tutorial; a competent user's task = how-to guide; bare commands with no guidance = reference or a thin how-to. Retitle accordingly.                                                                                                                                                                                                                                                                                                                                                                                 |
| **Landing / index page**              | Navigation artifact                                                         | Route readers to forms and persona gateways; no steps or conceptual essays.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| **Release notes / changelog**         | Historical record                                                           | Dated record outside the four forms. Do not treat as reference or explanation; link to affected docs pages when behavior changes.                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| **Generated API docs**                | Reference                                                                   | Valid as reference for exact symbols, signatures, and types. Handwritten examples and rationale belong in separate tutorial/how-to/explanation pages. Do not edit generated output; fix source comments or templates.                                                                                                                                                                                                                                                                                                                                                |
| **Internal design docs (RFCs, ADRs)** | Point-in-time maintainer records                                            | Keep with the codebase or design records, not in product docs. If a stable conceptual explanation is needed, write a separate explanation page for users; link the record only if public.                                                                                                                                                                                                                                                                                                                                                                            |
| **Troubleshooting page**              | Symptom-driven guidance                                                     | Usually a **how-to guide** organized by symptom and goal. If it explains causes generally, split the explanation out; an error-code index is reference.                                                                                                                                                                                                                                                                                                                                                                                                              |
| **Persona gateway**                   | Wayfinding layer and persona sub-site home (`docs/<persona-slug>/index.md`) | Outside the four forms. Each persona has a sub-site holding its `tutorials/`, `how-to/`, `reference/`, and `explanation/` pages. The gateway opens with a high-level Overview of the system from that persona's perspective, then groups the pages serving that persona under Learn / Do / Reference / Understand, including shared pages in another persona's sub-site. Use cases remain in the content matrix, not a gateway table. See [personas-and-use-cases.md](personas-and-use-cases.md) and [documentation-architecture.md](documentation-architecture.md). |
| **FAQ**                               | Usually a mixed bag                                                         | Split entries: procedures → how-to guides, "why/what" → explanation, facts → reference. Keep an FAQ only as a temporary index of links.                                                                                                                                                                                                                                                                                                                                                                                                                              |
| **Comparison / "Should I use X?"**    | Explanation                                                                 | Decision-focused conceptual discussion. If it ends in steps to perform the choice, extract a how-to guide.                                                                                                                                                                                                                                                                                                                                                                                                                                                           |

An artifact never justifies mixing forms inside a content page. Link out from the artifact instead.

## The lifecycle around the map

Diátaxis models a cycle of user needs, not a mandatory reading order:

1. **Learning-oriented phase** — the user learns by doing under guidance.
2. **Goal-oriented phase** — the user applies the skill to get work done.
3. **Information-oriented phase** — the user consults reference for facts they do not hold in memory.
4. **Explanation-oriented phase** — the user steps back to understand the whole, then returns to learning for a new topic or deeper skill.

The cycle describes how expertise develops; it is not a prescribed journey. A user may enter anywhere via search and move among forms as needs change. Use the cycle to:

- Check for coverage gaps: a tutorial with no follow-on how-to guide strands the new user; a how-to with no linked reference forces inline option lists; a reference with no explanation leaves "why" unanswered.
- Place cross-links in the direction the reader will naturally move next (tutorial → how-to → reference → explanation, with backward links to gateways and relevant pages).
- Avoid forcing pages into a sequence or building empty form directories with no content. Let structure emerge from content that has been improved. See [how-to-use-diataxis](https://diataxis.fr/how-to-use-diataxis/).

For creating a new docs set, see [generate-from-scratch.md](generate-from-scratch.md). For planning coverage, see [content-matrix.md](content-matrix.md).

## Related references

- [router.md](router.md) — pick the next reference file for a task.
- [personas-and-use-cases.md](personas-and-use-cases.md) — who pages serve and why.
- [documentation-architecture.md](documentation-architecture.md) — directories and navigation.
- [cross-linking.md](cross-linking.md) — linking rules between forms and gateways.
- [quality-review.md](quality-review.md) — evaluating pages after classification.
- [verifying-technical-claims.md](verifying-technical-claims.md) — checking factual accuracy.

## Official URLs

- Overview and map: https://diataxis.fr/map/
- Compass: https://diataxis.fr/compass/
- Tutorials: https://diataxis.fr/tutorials/
- How-to guides: https://diataxis.fr/how-to-guides/
- Reference: https://diataxis.fr/reference/
- Explanation: https://diataxis.fr/explanation/
- Tutorial vs. how-to: https://diataxis.fr/tutorials-how-to/
- Applying Diátaxis: https://diataxis.fr/how-to-use-diataxis/
