# Voice: Gateways and Docs Home

Load this with [voice-and-style.md](voice-and-style.md), [formatting-and-structure.md](formatting-and-structure.md), and [cross-linking.md](cross-linking.md). Universal language, accessibility, and link rules still apply.

## Voice signature

A gateway or docs home is wayfinding, not a manual. It speaks directly to the reader ("you"), names their situation, and gets them to the right page. The docs home also orients a total stranger to the product before routing by role.

- **Stance:** audience-aware, concise, high-level.
- **Person:** second person for the persona/gateway; docs home uses plain product-facing third person for "What is…?" then second person for role cards.
- **Rhythm:** short overview, core ideas, then scannable link lists/cards.
- **Density:** orientation only; no procedures, option tables, low-level facts, or authoring metadata.
- **Tone:** clear, grounded, inviting. Not marketing, not breathless, not a feature catalog.

## Language moves

- **Docs home:** hero/tagline describes what the product is in plain terms; a "What is `<product>`?" section explains what it is, who it is for, and what people do with it in user-facing terms; a compact core-ideas table (and one simple flow diagram where it helps) comes before role cards. Make each role header/card title link to its persona overview gateway, with starter articles in the body.
- **Persona gateway:** open with `Overview` giving a mental model from that persona's perspective: responsibilities, main parts they touch, key boundary/concept, links to core explanations.
- Link pages by outcome with a short one-line description. Use plain _is/are/has_; say "You deploy and operate Larkspur" not "You serve as the operator responsible for Larkspur".
- Use short sections: Learn, Do, Reference, Understand.

## Avoid

- Low-level toolchain/config/endpoint dumps in the gateway or docs home.
- Use-case matrices, evidence/status metadata, or internal authoring terms in published text.
- Marketing adjectives, feature inventories, or role cards that only name features.
- Significance puffery ("pivotal", "seamless", "powerful", "transformative", "the future of", "shaping the landscape", "built for the modern…") in product or role intros.
- Vague claims without a concrete referent ("Teams use Larkspur to collaborate at scale") or rhetorical contrasts ("It's not just chat—it's a new way to work").
- Forced triads of benefits or adjectives in card text.
- Teaching, procedures, or full explanations inside the gateway.
- "Start here" lists duplicating the need sections.

## Titles and headings

- Persona gateway title: the persona name ("Platform operator", "Agent developer").
- Need sections: `Learn`, `Do`, `Reference`, `Understand`.
- Docs-home headings: "What is `<Product>`?", "Core ideas", "Start by role", optional "Find the right kind of help".

## Micro-examples

| Weak                                                                                           | Stronger                                                                                                                                                                 |
| ---------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| "Platform engineers who use deployment features."                                              | "You deploy and operate Larkspur in Kubernetes: install, upgrade, monitor, and recover it."                                                                              |
| Gateway opens with "Toolchain: Go 1.27, Node 26, Helm, Docker, …"                              | "Larkspur runs as a Kubernetes workload with an API, workers, and a queue-backed store. Start with the deployment model, then use the guides for upgrades and recovery." |
| Docs home jumps straight to role cards.                                                        | A "What is Larkspur?" section explaining that Larkspur is a self-hosted service that collects events, followed by core ideas and role cards.                             |
| "Larkspur isn't just a database—it's a transformative platform for the modern data landscape." | "Larkspur stores events in PostgreSQL and delivers them to downstream systems."                                                                                          |
| "Powerful, flexible, and secure."                                                              | "Runs as one process, stores data in PostgreSQL or SQLite, and terminates TLS at your reverse proxy."                                                                    |

## Checklist

- [ ] Gateway/docs-home voice is wayfinding and orientation, not teaching or reference.
- [ ] Docs home explains the product in user-facing terms before role cards; no puffery, vague claims, negative parallelism, or forced triads.
- [ ] Gateway overview is high-level; detailed facts live in Reference/Understand.
- [ ] Short, outcome-oriented links; no use-case table or authoring metadata.
- [ ] The page reads like a helpful front door, not a template or feature list.
