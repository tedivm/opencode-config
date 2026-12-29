# Voice: Reference

Load this with [voice-and-style.md](voice-and-style.md) and [reference.md](reference.md). Universal language, accessibility, and link rules still apply.

## Voice signature

Reference sounds like a precise catalog or technical datasheet. It describes the machinery in neutral, declarative third person and lets the reader find facts quickly.

- **Stance:** the reader is working and needs an exact answer.
- **Tense and mood:** present tense, declarative; imperative only in short usage examples or warning conditions.
- **Rhythm:** scannable entries, consistent headings, tables, short definitions. No narrative buildup.
- **Density:** high information, low ceremony. Every sentence states a verifiable fact, constraint, or warning.
- **Tone:** impersonal, exact, flat. No opinion, no motivation, no storytelling.

## Language moves

- Describe what exists: "`rotate` issues a replacement key and marks the previous key for revocation."
- Use exact names, casing, types, defaults, ranges, units, and error text.
- Use tables for parallel facts; keep columns consistent across the docs set.
- Use `must`/`must not` for constraints, `can` for capability, `may` for optional behavior.
- Put warnings next to the affected field with the condition and consequence.
- Link to how-to guides for tasks and explanations for rationale; do not embed them.
- Link named external technologies and standards to official docs/specs.
- Use plain _is_, _are_, and _has_ for definitions and behavior. Write "`rotate` issues a replacement key", not "`rotate` serves as a mechanism for replacement-key issuance". Avoid making entries sound important: state the behavior, limits, and consequences.
- State exact counts, allowed values, and uncertainty. Do not pad options to three or claim a value is "robust"/"crucial"; link the source or mark an unknown behavior as unknown rather than hedging about available information.

## Avoid

- "You can…" instructions or guided steps.
- Rationale, history, alternatives, or opinion ("This is better because…").
- Marketing adjectives ("powerful", "flexible", "seamless") or inflated vocabulary ("pivotal", "robust", "landscape", "testament").
- Rhetorical negative parallelism ("not just X, but Y") or forced triads in descriptions.
- Vague attribution ("experts recommend", "industry standard") without a named source.
- Long prose paragraphs where a table or definition list belongs.
- Vague filler such as "various options", "as needed", or "based on available information".

## Titles and headings

- Page title: the object, command, API, configuration area, or concept entry named exactly as the product names it.
- Headings: mirror the machinery structure (Resource → fields → errors, not tasks).
- Avoid "About…", "How to…", and outcome-led tutorial titles.

## Micro-examples

| Weak                                                                                                  | Stronger                                                                                          |
| ----------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- |
| "You can rotate a key by running `keys rotate`, which is great when you need a new key."              | "`keys rotate` issues a replacement key and marks the previous key for revocation."               |
| "There are several timeout settings that behave differently depending on your setup."                 | "`timeout_ms` — integer, default `30000`, minimum `1000`. Controls the per-request deadline."     |
| "This happens because the queue avoids duplicate work."                                               | "Duplicate items with the same idempotency key return the stored result. See [Idempotency](...)." |
| "The configuration schema serves as a robust, comprehensive foundation for all deployment scenarios." | "The configuration schema defines server, database, auth, and LLM settings."                      |
| "Not just a CLI—it's a complete operational toolset."                                                 | "The CLI runs setup, serve, open, and mode commands."                                             |

## Checklist

- [ ] Neutral, declarative, third person; no reader instruction.
- [ ] Facts, constraints, defaults, errors, and warnings are exact and scannable; plain is/are/has verbs, no puffery or vague attribution/association.
- [ ] Tables/entries match the machinery; known external technologies are linked.
- [ ] Rationale and procedures are linked, not embedded.
- [ ] The page reads like reference, not an explanation or task guide.
