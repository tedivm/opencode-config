---
name: discovering-personas
description: Use when discovering, creating, or updating user personas and their user stories. Guides through codebase exploration, persona identification, developer interrogation, and producing structured persona documents in `./planning/personas/`. Works for blank projects and mature codebases. Don't use for technical architecture review, code review, or UI/UX design.
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/opencode-config
---

## Quick start

Guide the agent through discovering who uses (or will use) the system, then produce structured persona documents with their user stories and acceptance criteria in `./planning/personas/`. The workflow adapts to whatever context exists — a blank directory, a bootstrapped skeleton, or a mature product with existing planning docs.

## Workflow

1. **Check for existing planning artifacts** — Look for `./planning/personas/` and any existing persona or story files. Note what exists and what looks stale.

2. **Explore the codebase for user signals** — Launch an `explore` subagent (using the `exploring-code` skill) to understand the system. Ask it to pay special attention to:
   - User-facing interfaces (web UI, CLI commands, API endpoints, MCP tools)
   - Authentication and authorization patterns (who can do what)
   - Domain models and entities (what concepts the system revolves around)
   - Configuration options that imply different user roles (admin flags, feature toggles)
   - Documentation, README, and any existing user-facing text (help messages, error messages)
   - Existing `./planning/` artifacts that reference personas or user stories

3. **Synthesize initial persona candidates** — From the codebase exploration, identify every role that interacts with the system. Group them into persona candidates. For each, note:
   - What interface they use (CLI, web, API, admin panel)
   - What actions they take (create, read, update, delete, configure, monitor)
   - What domain concepts they work with
   - What the code or docs suggest about their context

4. **Identify missing personas** — Look for gaps:
   - Who receives outputs but has no interface? (e.g., downstream consumers, recipients of notifications)
   - Who maintains the system but is not modeled? (e.g., ops, support, administrators)
   - Who uses the system in edge cases? (e.g., first-time users, people with limited permissions, people in constrained environments)
   - Are there personas implied by the domain but absent from the code? (e.g., an "approver" in a workflow system that only implements "submitter")

5. **Interrogate the developer** — Present the persona candidates and identified gaps. Ask focused questions to fill missing knowledge. Group questions by persona. Do not ask one question at a time — batch related questions and wait for answers.

   **Questions to ask for blank or sparse projects:**
   - What is this system and what problem does it address?
   - Who do you imagine using it? Who would you want to use it?
   - What are they trying to accomplish when they use it?
   - What are they doing right now that is painful or broken?
   - What context are they in? (environment, tools, time pressure, authority)
   - Are there different types of users with different needs?
   - Who sets it up and maintains it? Is that the same person who uses it day to day?
   - Are there users who receive outputs from the system without directly interacting with it?
   - What would "success" look like for each type of user?
   - What constraints do they operate under? (technical proficiency, hardware, connectivity, organizational)

   **Questions to ask for mature projects:**
   - Which of these personas reflects actual users? Which are assumptions?
   - What do support requests, issue reports, or user feedback tell us about real pain points?
   - Are there personas we thought we'd have but never materialized? (Candidates for removal.)
   - Are there personas that have emerged organically but are not documented?
   - What behaviors do users exhibit that the system does not support? (Workarounds, hacks, unsupported patterns.)
   - Which personas are primary — the ones you'd optimize for if you could only serve one?
   - What constraints do users operate under that the system does not account for?

6. **Define each persona** — For every confirmed persona, create or update its document at `./planning/personas/<name>.md`. Use the template from [references/persona-template.md](references/persona-template.md).

   - Name files with the persona's role in lowercase, hyphenated: `warehouse-manager.md`, `system-admin.md`, `content-contributor.md`
   - Fill in every section of the template
   - Mark the verification status honestly: `assumed`, `partially-verified`, or `verified`
   - Set priority: `primary`, `secondary`, or `out-of-scope`

7. **Create user stories for each persona** — Within each persona document, populate the User Stories section. For each story:
   - Write in the format: "As a [persona], I need to [action], so that [outcome]"
   - Include exactly one "so that" — if there are multiple outcomes, create multiple stories
   - Write acceptance criteria for each story
   - Mark story status: `backlog`, `defined`, or `implemented`

8. **Surface persona conflicts** — After all personas are documented, review them for conflicts. Where do persona needs contradict? Note these in each affected persona document under the Conflicts section.

9. **Present the results** — Summarize what was created or updated: which personas, how many stories, what remains assumed vs. verified. Flag any areas where more developer input is needed.

## Working with existing personas

When `./planning/personas/` already has files:

- **Read every existing persona document** before exploring the codebase. This gives you a baseline of what is already known.
- **Compare existing personas against the current codebase.** Has the system grown new interfaces, roles, or capabilities that the personas don't reflect?
- **Flag stale personas.** If a persona's stories and acceptance criteria no longer match the code, mark the document as needing review.
- **Update in place.** Edit existing files rather than creating duplicates. Add new stories to the bottom of the User Stories section. Update fields that have changed.
- **Remove out-of-scope personas only with confirmation.** If a persona is no longer relevant, ask the developer before deleting their document. Archive to `./planning/personas/archive/` if they may be needed later.

## Interrogation guidance

The developer may not have thought about their users systematically. Your job is to draw out that knowledge without making it feel like an interrogation.

- **Start with what you found.** "The code shows a CLI with admin and user subcommands — does that match how you expect people to use this?"
- **Present candidates, not blanks.** "I see three potential personas from the code: [X], [Y], [Z]. Do these look right? Is anyone missing?"
- **Ask for stories, not abstractions.** "Walk me through what a typical user does on their first day." Not "describe the user journey."
- **Probe for constraints.** "What happens if they're on a slow connection?" "What if they're not technical?" "What if they're doing this under time pressure?"
- **Accept uncertainty.** Not everything needs to be resolved now. Mark assumptions as `assumed` and flag them for later validation.
- **Stop asking when you have enough to draft.** The first draft of personas is a starting point, not a finished artifact. It can be refined as the project evolves.

## Key principles

- **Personas are working models, not marketing.** They are practical representations of real (or anticipated) users with real constraints. Accuracy matters more than polish.
- **Stories trace to personas.** Every user story belongs to exactly one persona. If a story could belong to multiple personas, it is probably two stories.
- **Assumptions are flagged, not hidden.** An assumed persona with clear assumptions is more useful than a vague persona that pretends to be verified.
- **The planning directory is the source of truth.** `./planning/personas/` is where persona and story data lives. Other agents (the product-owner, the architect) reference it.
- **This skill creates and updates; it does not implement.** The output is documentation, not code.
