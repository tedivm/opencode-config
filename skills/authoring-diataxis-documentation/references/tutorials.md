# Writing Tutorials

A tutorial is a **learning-oriented** lesson that gives the reader a successful, guided first experience. The reader learns by doing; the tutorial's job is to make that learning possible, not to get work done. Official source: [Diátaxis — Tutorials](https://diataxis.fr/tutorials/).

**Form voice:** load [voice-tutorial.md](voice-tutorial.md) alongside [voice-and-style.md](voice-and-style.md). Writers must not blend tutorial voice with how-to or explanation voice; use a separate writer per form on multi-form work.

## Contents

[Reader state](#reader-state-and-need) · [Teaching contract](#the-teaching-contract) · [Voice and rubric](#voice-grammar-and-rubric) · [Titles](#titles) · [Anatomy](#anatomy-and-template) · [Prerequisites](#prerequisites) · [Step design](#step-design) · [Expected outputs](#expected-outputs-and-narrative-of-expectation) · [Linking](#linking-rules) · [Testing](#testing-and-verification) · [Failure modes](#common-failure-modes) · [Examples](#good-and-bad-micro-examples) · [Boundary](#boundary-with-how-to-guides) · [Checklist](#final-checklist) · [Related](#related-references) · [Official URLs](#official-urls)

## Reader state and need

- The reader is **at study**: acquiring skill, not applying it to real work. They may be a beginner or an experienced practitioner learning an advanced topic; difficulty does not determine form—the need for a learning experience does.
- The reader may not know the right questions, vocabulary, or which choices matter. The tutorial supplies the safe path.
- The reader's only obligation is to be attentive and follow directions. The author owns what is learned, the path, and the reader's success.

## The teaching contract

Design every exercise to be **meaningful** (the reader reaches a recognizable achievement), **successful** (every step works as written), **logical** (order makes sense; actions follow observable results), and **usefully complete** (the reader encounters every tool, concept, and action needed for familiarity). The tutorial is a contrived, safe environment: it eliminates the unexpected, offers one path, and must be repeatable from the start.

## Voice, grammar, and rubric

| Element      | Rule                                                                                                         |
| ------------ | ------------------------------------------------------------------------------------------------------------ |
| Pronouns     | Use **"we"** to affirm tutor and learner are together; address the reader as "you" when needed.              |
| Mood         | Combine "we" with **imperative** or direct action: "First, run…", "Now open…".                               |
| Tense        | Future for the plan ("In this tutorial, we will build…"), present for what happens ("The terminal prints…"). |
| Concreteness | Name the exact command, file, value, and place. No abstractions or generalizations.                          |
| Explanation  | Ruthlessly minimize. Allow one short reason clause plus a link; never a paragraph.                           |
| Options      | Remove them. Present exactly one path; no "alternatively", "if you prefer", or parameter tours.              |
| Presumption  | Do not write "In this tutorial you will learn…". Show what the reader will build or do.                      |
| Ending       | Name what the reader accomplished ("You have built…") and link forward.                                      |

**Rubric:** a tutorial passes only if a reader with only the stated prerequisites can complete it end-to-end, see the promised result at every step, and never face a choice.

## Titles

Name the concrete achievement and signal a guided lesson: "Build a todo API with FastAPI", "Your first deployment to Kubernetes", "Get started with authentication in Acme Console". Avoid "How to deploy to Kubernetes" (a how-to title), "Kubernetes deployment" (a topic title with no lesson promise), and "Introduction to X" (signals explanation). Add "Tutorial" only if navigation requires an explicit form label; the title should still name the result.

## Anatomy and template

````markdown
# Build a <concrete artifact> with <product>

In this tutorial, we will <build/configure/produce> <concrete result>. Along the
way, we will encounter <tools, concepts, operations>.

## What you need

- <Prerequisite with version or link to setup>
- <Accounts, permissions, sample data; expected time>

## 1. <First concrete action>

<One or two imperative sentences.>

```bash
<exact command>
```

The output looks like:

```text
<expected output>
```

Notice that <what to observe>.

## 2. <Next concrete action>

<Continue the cycle: action → visible result → brief observation.>

## What you have built

You have <completed result>. <One sentence on the skill gained>.

**Who this is for:** [<Persona name>](../index.md)

**Prerequisites:** [<Setup page>](../tutorials/<setup-slug>.md)

**Related**

- **Do:** [How to <adjacent task>](../how-to/<task>.md)
- **Understand:** [Explanation of <concept>](../explanation/<topic>.md)
- **Reference:** [<Reference title>](../reference/<page>.md) (only when directly relevant)
````

## Prerequisites

Keep prerequisites minimal and explicit. State what the reader must have, not what they must know—knowledge is built by the lesson.

- List required tools, versions, accounts, permissions, and sample files.
- Give the exact setup step or link a dedicated setup how-to; never bury setup in "Step 1".
- Provide sample data or a starter repository so the result does not depend on the reader inventing content.
- Verify that the prerequisites alone are sufficient; undocumented knowledge means the tutorial is broken.

## Step design

1. **One action per step:** a single command, edit, or operation the reader can complete and verify.
2. **Show results early and often:** every step produces a visible, comprehensible result, however small.
3. **Order for cause and effect:** make a step's result visible before the next step depends on it.
4. **Make steps repeatable:** prefer rerunnable operations; where a step is irreversible, make the tutorial safe and provide a reset.
5. **Use concrete values:** fixed names, paths, and ports. Do not use placeholders such as `<your-project>` unless replacing them is the exercise.
6. **Point out what to notice:** the prompt change, the new file, the status line. Observation closes the learning loop.
7. **Flag likely surprises and failures in advance:** "The command returns several hundred lines of logs." "If you do not see `READY`, you skipped step 3."
8. **Do not batch unrelated operations:** split install, configure, and launch so each result is visible.

## Expected outputs and narrative of expectation

The reader asks "did that work?" after every action; answer before they ask.

- Include actual output, a representative excerpt, or the exact sign of success.
- Use literal command and output blocks; distinguish commands from output with fences and comments.
- Prefer "The output should look something like…" when output varies; give the lines that matter.
- State where to look: terminal line, browser URL, file path, UI element.
- Explain likely failure signs with a recovery instruction, not a troubleshooting essay.

## Linking rules

Links keep the tutorial focused while preserving depth.

- **Outward from explanations:** one-line reason + descriptive link ("We use HTTPS to keep sessions private; see Transport security", with "Transport security" linked to the explanation).
- **Outward for alternatives:** after the fixed action, link the how-to or reference ("To customize later, see Configure invocation modes", with the page title linked).
- **Forward at the end:** the next learning step, relevant how-to guides, and the concept explanation.
- **Up to gateways:** include the persona sub-site gateway (`../index.md`, plus `../../<other-persona>/index.md` when shared) in the page's "Who this is for" block (or the project's established equivalent). See [cross-linking.md](cross-linking.md).
- **Out to official tool docs:** link named prerequisites, tools, platforms, and services to their official install or documentation pages (for example, "Install [kubectl](https://kubernetes.io/docs/tasks/tools/)"); keep the required command or step local.
- Never create a detour the reader must follow to finish the lesson; the tutorial must remain completable from its own text.

## Testing and verification

Tutorials must be more reliable than other pages because neither author nor reader can recover interactively. See [verifying-technical-claims.md](verifying-technical-claims.md).

- Run the tutorial in a clean environment matching the prerequisites, across every platform or version matrix claimed.
- Follow it literally and copy-paste every command; do not fill gaps from memory.
- Compare actual and expected output; update the step or the text.
- Test recovery instructions by deliberately causing the failure.
- Confirm repeatability from a fresh start and, where feasible, from mid-tutorial reset.
- Observe at least one real reader if possible; record hesitation, misreads, and skipped steps.
- Re-run the whole tutorial after any product or step change; changes cascade in tutorials more than other forms.

## Common failure modes

| Failure                                               | Fix                                                   |
| ----------------------------------------------------- | ----------------------------------------------------- |
| Missing steps or assumptions from author's setup      | Reproduce from a clean environment; fill each gap.    |
| Tutorial is really a how-to guide for competent users | Move to how-to form after the boundary test.          |
| Concept paragraphs interrupt action                   | Cut to one clause and link the explanation.           |
| Options, alternatives, parameter tours                | Remove; link reference or a separate how-to.          |
| Only final success is visible                         | Add a small observable result to every step.          |
| Expected output missing or stale                      | Capture output from the tested run.                   |
| Steps feel magical with no purpose at all             | Add one-line purpose per major phase, not per step.   |
| "You will learn…" opening, no concrete goal           | Replace with the concrete artifact the reader builds. |
| Unrepeatable destructive operations                   | Provide a reset path or a sandbox.                    |
| Tutorial ends without close or next step              | State what was built and link onward.                 |

## Good and bad micro-examples

```text
Opening
Bad:  In this tutorial you will learn about containers and how they work.
Good: In this tutorial, we will build a small web service and package it into a
      container image that we can run locally. Along the way we will use Docker
      and the `docker` command line.

Explanation
Bad:  We use HTTPS here. HTTPS is a protocol that encrypts traffic between the
      client and the server using TLS, which prevents attackers from reading or
      modifying data in transit. It also provides authentication...
Good: We use HTTPS to keep traffic private and verify the server. For background,
      see Transport security (linked to the explanation page).

Options
Bad:  Run `npm start`. Alternatively, use `npm run dev` for hot reload, or
      `python -m http.server` if you prefer not to use Node.
Good: Run the server: `npm start`.

Observable result
Bad:  Next, configure the database and initialize the schema.
Good: Next, create the database table with `npm run db:init`. The command prints
      `Created table: invoices`. Check that `data/invoices.db` now exists.

Closing
Bad:  That's it! You're done.
Good: You have built a working to-do API that stores items in SQLite and serves
      them over HTTP. You have used routing, a database schema, and request
      validation. Next, see [How to add authentication](../how-to/add-authentication.md)
      or read [How the request pipeline works](../explanation/request-pipeline.md).
```

## Boundary with how-to guides

Tutorials and how-to guides both direct action and both contain ordered steps, so they are the most common conflation. The distinction is the user need: tutorial = study; how-to = work. See [Tutorials vs. how-to guides](https://diataxis.fr/tutorials-how-to/) and [how-to-guides.md](how-to-guides.md).

| Question          | Tutorial                          | How-to guide                       |
| ----------------- | --------------------------------- | ---------------------------------- |
| Reader            | Learning the skill                | Already competent, applying it     |
| Starting point    | Contrived, fixed, safe            | Real world, variable state         |
| Path              | Single line, no choices           | May fork, branch, require judgment |
| Unexpected events | Eliminated                        | Prepared for and handled           |
| Explanation       | Minimized and linked              | Excluded and linked                |
| Success measure   | Reader gains skill and confidence | Task completed correctly           |

**Convert or split when:**

- The page assumes prior competence and the reader already knows the tools → it is a how-to guide; rewrite with goal-oriented steps and decision points.
- A tutorial keeps sprouting alternatives, conditionals, or troubleshooting branches → extract variant tasks into how-to guides and keep one path in the lesson.
- A how-to guide needs to teach basics before its steps make sense → move the teaching into a tutorial and link it as a prerequisite.
- Reference details (flags, options, limits) appear inside either page → move them to reference and link.

When splitting, preserve the primary form of the current page, extract displaced material into its proper form, and update the persona gateway and inbound links. See [diataxis-model.md](diataxis-model.md) and [cross-linking.md](cross-linking.md).

## Final checklist

- [ ] One primary form: tutorial. Title names a concrete achievement.
- [ ] Opening states the concrete result and what tools/concepts will be encountered; no "you will learn".
- [ ] Prerequisites are sufficient, explicit, and linked where setup is external; named tools/platforms link to official install/docs pages.
- [ ] Single path; no options, alternatives, or parameter tours.
- [ ] Every step has one action and a visible, expected result; steps are short and scannable, not prose paragraphs.
- [ ] Formatting fits content: code blocks for commands, callouts for warnings, tables only when the reader must compare values (not as a reference dump). No prose walls or mega-bullets.
- [ ] Explanation is minimized, with links to explanation and reference pages.
- [ ] Commands, paths, and values are concrete and copy-pasteable.
- [ ] Expected outputs come from a real run.
- [ ] Failure signs and recovery instructions are included where likely.
- [ ] Reader can repeat or reset safely.
- [ ] Ending names what was built and links onward to how-to, explanation, and persona gateway.
- [ ] Tutorial was executed end-to-end in a clean environment and re-verified after changes.

## Related references

[how-to-guides.md](how-to-guides.md) · [explanation.md](explanation.md) · [reference.md](reference.md) · [personas-and-use-cases.md](personas-and-use-cases.md) · [formatting-and-structure.md](formatting-and-structure.md) · [cross-linking.md](cross-linking.md) · [templates.md](templates.md) · [quality-review.md](quality-review.md) · [verifying-technical-claims.md](verifying-technical-claims.md)

## Official URLs

https://diataxis.fr/tutorials/ · https://diataxis.fr/tutorials-how-to/ · https://diataxis.fr/map/ · https://diataxis.fr/compass/
