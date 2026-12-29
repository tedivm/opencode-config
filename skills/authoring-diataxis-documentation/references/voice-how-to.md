# Voice: How-to Guides

Load this with [voice-and-style.md](voice-and-style.md) and [how-to-guides.md](how-to-guides.md). Universal language, accessibility, and link rules still apply.

## Voice signature

A how-to guide sounds like a competent colleague giving a crisp procedure. Address the reader as **"you"**, usually through direct imperatives, and keep the focus on the goal and the situation.

- **Stance:** the reader is already competent and wants the task done.
- **Tense and mood:** present tense, conditional imperatives ("To rotate the key, create a replacement first").
- **Rhythm:** goal and scope in one or two sentences, prerequisites as needed, then focused steps with decisions and verification.
- **Density:** action-first. Every paragraph advances the task, gives a necessary warning, or helps choose a branch.
- **Tone:** direct, practical, neutral. No teaching voice, no "we", no motivational copy.

## Language moves

- Open with the task: "This guide shows you how to rotate an ingress key without dropping events."
- Use "To X, do Y", "If …, then …", "Use X when …".
- Put conditions at the point of choice rather than in a long preamble.
- Give concrete verification: "Confirm that `GET /health` returns 200."
- Point to exact reference values and explanation pages instead of embedding them.
- Warn before harmful actions, with the consequence stated plainly.
- Use plain _is_, _are_, _has_, and direct verbs. Say "The command writes a key file", not "The command serves as the key-provisioning mechanism". State the actual conditions and counts; do not inflate three examples into a generic triad.

## Avoid

- "We" and tutorial-style guided discovery.
- Conceptual background, history, design rationale, or "why this works" paragraphs.
- Exhaustive option tables, API schemas, or feature catalogs; link reference instead.
- "Simply", "just", "easy", "obviously", or vague advice like "be careful".
- A wall of steps without checkpoints or cleanup.
- Puffery or inflated vocabulary ("powerful", "seamless", "robust", "pivotal"), vague authority ("best practice"), and rhetorical contrasts ("not just X, but Y" / "not X—it's Y").
- Generic "challenges and future outlook" endings; state concrete limits, side effects, and follow-up links instead.

## Titles and headings

- Page title: "How to `<specific outcome>`".
- Headings: goal/action oriented ("Prepare the target cluster", "Rotate the active key").
- Avoid noun-only topic titles, tutorial promises, and broad "How to build an app" titles.

## Micro-examples

| Weak                                                                                     | Stronger                                                                                                                                              |
| ---------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| "In this guide, we will explore how keys work and then look at rotation."                | "This guide shows you how to replace an ingress key while senders keep delivering events."                                                            |
| "You should probably check that the service is healthy."                                 | "Run `curl -fsS http://localhost:8080/health`. A 200 response with `status: ok` confirms the service is healthy."                                     |
| "Keys can overlap for a while because old sessions remain valid during the swap."        | "If a sender still uses the old key, create its replacement before revoking the old one. See [Key rotation and overlap](...) for the overlap window." |
| "This robust procedure serves as a seamless way to ensure your deployment stays secure." | "To harden the deployment, set `auth.jwt_secret` and terminate TLS at the proxy."                                                                     |
| "Not just a deployment—it's a resilient operational foundation."                         | "The deployment runs three containers: the app, PostgreSQL, and Redis."                                                                               |
| "Despite its simplicity, deployment faces challenges. Future work could improve it."     | "The single-process design requires a restart for configuration changes. See [Scaling out](...) for multi-instance limits."                           |

## Checklist

- [ ] Second-person, intent-focused, conditional imperatives.
- [ ] Steps are concise and ordered; branches and verification are clear.
- [ ] Explanation and exhaustive reference are linked, not embedded.
- [ ] No tutorial voice ("we"), no teaching detours, no filler.
- [ ] Plain is/are/has verbs; no significance puffery, vocabulary clusters, vague authority/association, rhetorical negative parallelism, forced triads, or speculative outlook endings.
- [ ] The page reads like a task procedure, not a concept essay or API manual.
