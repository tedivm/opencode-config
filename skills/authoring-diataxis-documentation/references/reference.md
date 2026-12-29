# Reference

Reference is the information-oriented Diátaxis form: a neutral, authoritative description of the machinery, consulted while applying skill. It answers "What is...?", "Which value...?", and "What does this return?" See [Diátaxis: Reference](https://diataxis.fr/reference/) and [Reference and explanation](https://diataxis.fr/reference-explanation/).

**Form voice:** load [voice-reference.md](voice-reference.md) alongside [voice-and-style.md](voice-and-style.md). Writers must not blend reference voice with explanation or procedure; use a separate writer per form on multi-form work.

## Contents

- [Reader state](#reader-state)
- [Voice and descriptive rubric](#voice-and-descriptive-rubric)
- [Structure mirrors the machinery](#structure-mirrors-the-machinery)
- [Standard page anatomy](#standard-page-anatomy)
- [Tables and structured entries](#tables-and-structured-entries)
- [Short examples](#short-examples)
- [Constraints, defaults, and warnings](#constraints-defaults-and-warnings)
- [Versioning and deprecation](#versioning-and-deprecation)
- [Generated and hand-written reference](#generated-and-hand-written-reference)
- [Verification against source](#verification-against-source)
- [Boundary with explanation and how-to guides](#boundary-with-explanation-and-how-to-guides)
- [Good and bad micro-examples](#good-and-bad-micro-examples)
- [Page template](#page-template)
- [Common failures](#common-failures)
- [Final checklist](#final-checklist)

## Reader state

The reader is at work, applying existing skill, and needs a fact to proceed. The reader consults the page rather than reading it linearly, and reference is led by the machinery rather than the reader's task. Map pages to persona gateways and use cases through the [content matrix](content-matrix.md), but organize the page itself by architecture. Use [diataxis-model.md](diataxis-model.md) to confirm that material belongs to reference rather than explanation.

## Voice and descriptive rubric

- Write in neutral, declarative present tense and third person. Address the machinery, not the reader.
- Describe and only describe. State facts, enumerate items, and give warnings where behavior requires them.
- Do not explain reasons, weigh alternatives, tell stories, market, or instruct the reader how to accomplish a goal.
- Use one term for one concept across the documentation set. Preserve exact identifier casing, spelling, and punctuation.
- Prefer concrete constraints (`required`, `optional`, `read-only`, `deprecated`) to evaluative adjectives (`powerful`, `flexible`, `seamless`).
- Use `must` and `must not` for constraints, `can` for capability, and `may` for optional behavior. Avoid `should` when obligation is unclear.
- Keep each paragraph a set of independently verifiable claims.

**Rubric:** A reference sentence passes when a reader can verify it against the software or its source. It fails when it gives a reason, a procedure, an opinion, or a claim that cannot be checked. Every non-factual sentence must be a constraint, a warning, or a link to another form.

## Structure mirrors the machinery

- Organize by architecture: module, package, resource, command group, endpoint, configuration file, or error namespace. Do not organize by persona, task, or popularity.
- Follow the hierarchy of the machinery. Within a group, use the same order as the source, public API, command tree, or schema.
- Give every object of the same kind the same headings, table columns, and section order. Consistency is a functional requirement, not a stylistic preference.
- Give each page one primary form: reference. Split cross-cutting reference pages only when a clear architectural boundary exists.
- Keep generated reference aligned with source structure; see [documentation-architecture.md](documentation-architecture.md) for repository layout decisions.

## Standard page anatomy

Use a stable sequence, omitting inapplicable sections and never publishing empty headings: title and one-sentence factual summary, availability metadata, exact signature or usage, description, inputs in consistent tables, outputs, errors, constraints and warnings, minimal examples, and related links to persona gateways and adjacent forms. Do not replace the summary with an "Overview" or "Introduction" heading.

## Tables and structured entries

Use tables for parallel facts, not prose. If a bullet or paragraph lists three or more items with the same attributes—tools, versions, options, limits, errors, commands—convert it to a table or structured list. Keep column order fixed across the documentation set; omit a column only when no entry on the page uses it. Use code formatting for identifiers and literal values. State units in the column heading, and never leave an ambiguous empty cell; choose a documented convention such as `None`, `Not applicable`, or an em dash and apply it consistently.

Reference pages should be dense with facts but easy to scan: short entries, consistent headings, and tables rather than narrative blocks. Do not write a reference page as a wall of prose or a stack of mega-bullets. Keep the page's facts separate from explanation content; link the same-topic Understand page for why the machinery works this way. See [formatting-and-structure.md](formatting-and-structure.md).

When a reference table lists external technologies, tools, libraries, standards, or dependencies—for example a toolchain/version table—include a `Docs` or `Official reference` column or link each name to its official documentation/specification. A reference that names Kubernetes, PostgreSQL, SvelteKit, or an RFC without a link is incomplete external coverage.

| Object             | Suggested columns                                       |
| ------------------ | ------------------------------------------------------- |
| Parameter or field | Name, Type, Required, Default, Description, Constraints |
| CLI flag or option | Flag, Argument, Default, Effect, Constraints            |
| API member         | Member, Signature, Returns, Description, Availability   |
| Configuration key  | Key, Type, Default, Allowed values, Effect              |
| Error              | Code or message, Condition, Meaning, See                |

- Use the project's type notation; state nullability, mutability, ordering, and repetition behavior explicitly.
- For CLI flags and configuration keys, show argument syntax, repeatability, precedence, reload behavior, and allowed values when defined.
- For errors, quote emitted messages verbatim in code formatting and describe causes factually; link to how-to guides for recovery and explanations for background instead of embedding resolution steps.
- For defaults, show the exact value, units, and computed or environment-dependent status; give each distinct member or value its own row.

## Short examples

Examples in reference illustrate usage or context; they do not teach or walk the reader through a task. Keep them minimal, exact, and subordinate to description.

- Show an invocation, request, configuration fragment, or return value with the smallest input needed; label the block **Example**, not "Step 1" or "Try it".
- State expected output exactly. If output varies, show the shape and explain the variable fields in prose or a table.
- Omit multiple-step examples; link to [tutorials.md](tutorials.md) for guided learning or [how-to-guides.md](how-to-guides.md) for a task.
- Do not expand an example into "why this works" or "what if"; that material belongs in [explanation.md](explanation.md).

## Constraints, defaults, and warnings

- State constraints directly: prerequisites, valid ranges, inclusive or exclusive bounds, maximum lengths, required permissions, compatibility, and prohibited combinations.
- State exact defaults, including units and behavior when a value is unset; state permissions and roles factually without assuming access.
- Use a warning when misuse can cause data loss, security exposure, corruption, outage, or an irreversible change. State the condition and consequence. Use the repository's admonition syntax; if none exists, use a consistently labelled **Warning:** block.
- Write "`--force` deletes existing objects in the target bucket without confirmation." Do not write "Be careful with `--force`."
- Keep warnings adjacent to the affected entry. Do not repeat the same warning on every page when a linked shared warning exists, but never hide a destructive consequence behind a link alone.

## Versioning and deprecation

- Anchor availability and change notes to versions: `Added in <version>`, `Deprecated in <version>`, `Removed in <version>`, `Changed in <version>`.
- Avoid unanchored time words such as `new`, `currently`, `recently`, and `soon`. Prefer version identifiers. When a date is required, use ISO 8601 format.
- For a deprecated item, name the replacement and link to the replacement's reference page and migration how-to guide: "Deprecated in `<version>`. Use `<replacement>`; see [Migrate from `<old>`](...)."
- Keep supported behavior accurate; label removed items explicitly and scope the version; do not remove a deprecation notice before the project's support policy allows it.
- Do not mix roadmap promises into reference. State only what is defined for the documented version.

## Generated and hand-written reference

- Generate mechanically derivable facts from the authoritative source: signatures, types, defaults, flags, enum values, environment variables, and stable error catalogues. Prefer the project's existing generator, schema, or API extractor; do not invent a parallel source of truth.
- Author per-field summaries, constraints, warnings, and cross-links in the generator's supported source comments, annotations, or sanctioned overrides; do not hand-edit generated output.
- Prefer placing generated output in the owning persona's sub-site (typically a developer/integrator sub-site under `reference/`). If a generated leaf page cannot render a persona footer and the generator has no template hook, link it from a hand-written reference hub or persona gateway and record the exemption in `06-decisions.md` and `07-link-plan.md`.
- Keep hand-written material in separate source files or clearly delimited regions when the generator permits it. Link between generated tables and hand-written notes instead of duplicating facts.
- Make generation deterministic and run it in continuous integration where the project supports it. Fail validation on undocumented public members when the project's tooling allows.
- Generated completeness does not establish accuracy of prose, examples, warnings, or links. Document the generation command and source location in contributor documentation, not as narrative inside reference pages.

## Verification against source

Verify every factual claim before publishing or updating a reference page. Use [verifying-technical-claims.md](verifying-technical-claims.md) for the evidence workflow.

- Check signatures, types, defaults, required fields, allowed values, return shapes, errors, and permissions against code, schema, API definitions, CLI help, or tests on the documented branch or version.
- Do not rely on memory, examples in issues, or an older documentation page as the final authority.
- Run documented commands and examples where the environment permits. Compare output and error text verbatim, and record what was verified in the run workspace for multi-page or migration work; see [scratch-workspace.md](scratch-workspace.md).
- Check that linked replacement pages and adjacent-form pages exist and cover the claim, and check every table for omission and contradiction across columns.

## Boundary with explanation and how-to guides

Reference serves application of skill at work; explanation serves development of skill through study. A how-to guide directs action toward a goal. See [Diátaxis: Reference and explanation](https://diataxis.fr/reference-explanation/) and [The compass](https://diataxis.fr/compass/).

| Aspect            | Reference                               | How-to guide                      | Explanation                                 |
| ----------------- | --------------------------------------- | --------------------------------- | ------------------------------------------- |
| Reader mode       | Lookup while working                    | Task execution                    | Reflection away from work                   |
| Question answered | What is; which value                    | How is the goal reached           | Why; about what                             |
| Content           | Facts, definitions, tables, constraints | Ordered actions for an outcome    | Context, rationale, tradeoffs, alternatives |
| Test              | Can the reader find a certain fact?     | Can the reader complete the task? | Does the reader understand the topic?       |

Link out instead of embedding the other forms:

- For a procedure, write "See [Rotate an API key](...)." Do not add "Then run..." steps to reference.
- For rationale or history, write "See [Key rotation and overlap](...)." Do not add a "Why this matters" paragraph; link tutorials from gateways or Related sections, not parameter descriptions.

Use descriptive link text naming the destination; never use "click here" or "learn more". Follow [cross-linking.md](cross-linking.md) for the required links on every page.

## Good and bad micro-examples

| Bad reference                                                | Problem                     | Good reference                                                                                                       |
| ------------------------------------------------------------ | --------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| "To rotate a key, run `key rotate`."                         | Instruction; how-to content | "`key rotate` issues a replacement key and marks the previous key for revocation." Then link to the rotation how-to. |
| "The timeout flag is a nice, flexible option."               | Opinion; no fact            | "`--timeout <seconds>` sets the request timeout. Default: `30`. Valid range: `1`–`600`."                             |
| "Because the cache is eventually consistent, reads can lag." | Explanation embedded        | "Reads can return stale values while replication is pending. See [Cache consistency](...)."                          |
| "Be careful with `--force`."                                 | Vague warning               | "**Warning:** `--force` deletes existing objects in the target bucket without confirmation."                         |
| "Returns JSON."                                              | Incomplete output contract  | "Returns a `Token` object with `id` (string) and `expires_at` (ISO 8601 timestamp)."                                 |

## Page template

````markdown
# `<command-or-identifier>` <short factual noun phrase>

<One-sentence factual description of the object or behavior.>

- **Availability:** Added in `<version>`; deprecated in `<version>` with `<replacement>` (omit if not applicable)

## Usage and description

`<exact signature, command syntax, or key path>`

<Short factual statements about behavior and scope; no rationale or procedures.>

## Parameters and options

| Name     | Type     | Required | Default   | Description           | Constraints                        |
| -------- | -------- | -------- | --------- | --------------------- | ---------------------------------- |
| `<name>` | `<type>` | `Yes`    | `<value>` | <factual description> | <range, nullability, side effects> |

| Flag       | Argument     | Default   | Effect           | Constraints              |
| ---------- | ------------ | --------- | ---------------- | ------------------------ |
| `--<flag>` | `<argument>` | `<value>` | <factual effect> | <limits or combinations> |

## Returns, errors, and constraints

<Return type, shape, exit code, or output contract. Link recovery steps; do not embed them.>

| Code or message | Condition                   | Meaning   | See                                  |
| --------------- | --------------------------- | --------- | ------------------------------------ |
| `<error>`       | <factual trigger condition> | <meaning> | [<How-to or explanation title>](...) |

<Required permissions, version constraints, incompatible combinations, and warnings with conditions and consequences.>

## Examples

**Example:** <context in one clause>

```<language>
<minimal command, request, or configuration>
```

```<language>
<exact expected output or return value>
```

**Who this is for:** [<Persona name>](../index.md) · [<Secondary persona>](../../<other-persona>/index.md) (only if shared)

**Prerequisites:** [<Dependent page>](../how-to/<prereq>.md) (only when the reference assumes setup or prior reading)

**Related**

- **Do:** [<How-to guide title>](../how-to/<slug>.md)
- **Understand:** [<Explanation title>](../explanation/<slug>.md)
- **Learn:** [<Tutorial title>](../tutorials/<slug>.md) (only when directly relevant)
````

Omit sections that do not apply to the object. Keep every link target real and give every link descriptive text. For page variants and generation hooks, see [templates.md](templates.md).

## Common failures

- Embedded procedures, rationale, history, or "getting started" steps; marketing, subjective recommendations, or unsupported guarantees.
- Task or persona organization replacing architecture; missing types, defaults, constraints, return shapes, or errors.
- Inconsistent table columns, heading order, terminology, or identifier casing; hand-edited generated files.
- Stale examples, output, error text, or version notes; broken, non-descriptive, or missing links.
- Multiple primary forms on one page, such as a reference page with a tutorial section.
- Key facts buried in paragraphs or mega-bullets instead of tables/structured entries; long narrative blocks where scannable reference is needed.
- Treating an explanation as unnecessary because a reference page mentions the same concepts.

## Final checklist

- [ ] Page has one primary form: reference, with no embedded procedure or rationale.
- [ ] Structure mirrors the product architecture and matches sibling reference pages.
- [ ] Sets of attributes/options/tools/errors are tables or structured entries, not prose bullets; the page scans quickly with short entries.
- [ ] Named external technologies, standards, protocols, libraries, and tools link to official docs/specs/repos (inline or Docs column).
- [ ] Every public parameter, flag, field, return value, and error has type, default, required status, constraints, and meaning where applicable.
- [ ] Constraints use direct modal language; warnings state condition and consequence.
- [ ] Examples are minimal, accurate, and illustrative rather than instructional.
- [ ] Availability, deprecation, and removal notes are version-anchored and name replacements.
- [ ] Generated content comes from source; hand-written material is not lost in generated output.
- [ ] Every factual claim and example is verified against authoritative source and the documented version.
- [ ] Persona gateway links and adjacent how-to, explanation, and tutorial links exist with descriptive text.
- [ ] No marketing, opinion, speculation, unanchored time words, or empty headings remain.
- [ ] Page has passed [quality-review.md](quality-review.md) and [cross-linking.md](cross-linking.md) checks.
