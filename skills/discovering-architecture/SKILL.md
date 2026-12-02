---
name: discovering-architecture
description: Use when defining high-level system architecture by reading personas and planning docs, exploring the codebase, and working with the developer to produce `./planning/architecture.md`. Run by the architect agent. Don't use for component-level design (use robs-design), code review, or UI/UX decisions.
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/opencode-config
---

## Quick start

Research the project's personas from `./planning/personas/`, any other planning artifacts in `./planning/`, and the codebase. Identify gaps through targeted questions. Produce a draft `./planning/architecture.md`. Refine through propose → refine cycles until the architecture is solid.

## Workflow

### Phase 1: Research

Gather every signal about what the system is, who it serves, and what it already looks like.

1. **Read existing planning artifacts** — Load everything in `./planning/`:
   - `./planning/personas/*.md` — every persona document (primary source of user needs)
   - Any other files in `./planning/` (e.g., existing `architecture.md`, feature lists, roadmap notes)
   - Note what exists and what is missing

2. **Explore the codebase** — If the project has code, launch an `explore` subagent (using the `exploring-code` skill) with a prompt focused on architectural signals:
   - Current architecture patterns (layering, module boundaries, dependency direction)
   - All user-facing interfaces (CLI commands, API routes, MCP tools, web endpoints, TUI screens)
   - Data models and persistence (databases, file storage, caches, message queues)
   - Configuration and settings (what is tunable, what is hardcoded)
   - Deployment artifacts (Docker files, compose files, CI/CD pipelines, infrastructure configs)
   - Integration points (external APIs, third-party services, webhooks)

3. **Read existing architecture documentation** — If `docs/dev/architecture.md` exists, read it in full. This is the current system of record for architectural decisions.

4. **Synthesize a research brief** — Write `./tmp/architecture-research.md` capturing what you know:
   - Confirmed personas and their needs (from `./planning/personas/`)
   - Existing interfaces and their capabilities
   - Current data stores and data flow patterns
   - Known constraints (technical, operational, team)
   - Gaps — what you cannot determine from available artifacts

### Phase 2: Targeted Questions

Before proposing, close the gaps. The questions below are starting points — ask anything else that surfaces from your research if the answer would change the architecture. If a question's answer wouldn't affect the outcome, don't ask it. Batch related questions together and wait for answers.

1. **Group questions by dimension** — interface questions together, data questions together, deployment questions together. Do not mix dimensions in a single batch.

2. **Lead with what you found, then ask what you don't know** — "The code shows a CLI with admin and user subcommands and a FastAPI backend with PostgreSQL. I don't see any web interface — is there one planned, or is this CLI + API only?"

3. **Ask about scale and audience** — Much of this may already be inferable from persona docs (their roles, environments, frequency of use). Ask only to confirm or fill gaps: how many users? What happens if it goes down? Is this internal, customer-facing, or open source with unknown adoption? These answers determine whether the architecture should be simple or redundant.

4. **Ask about constraints** — Hosting cost budget, hosting environment, compliance requirements. These shape every architectural decision.

5. **Ask about future trajectory** — What is likely to grow? What features are known to come later? This informs where to keep boundaries clean vs. where to defer.

6. **Follow your instincts** — If the codebase reveals something unexpected (an undocumented integration, an unusual data pattern, a constraint you didn't anticipate), ask about it. The goal is to surface everything that affects architectural decisions before you propose.

7. **Wait for answers before proceeding** — Do not produce a proposal until you have answers to the blocking questions. Non-blocking gaps can be noted as assumptions.

### Phase 3: Draft Proposal

Produce the initial `./planning/architecture.md` using the template from [references/architecture-template.md](references/architecture-template.md).

1. **Write the full document** — Fill in every section of the template. For areas where you made assumptions, mark them explicitly with `[ASSUMPTION — verify]`.

2. **Include a mermaid architecture diagram** — The primary visual. Show all interfaces as peers, the service layers, data stores, and external dependencies. Use `graph LR` with `subgraph` groupings.

3. **Map each persona to the interfaces they use** — Every primary persona should have at least one interface. If a persona has no interface, flag it as a gap.

4. **Be proportional** — Match the architecture to the system's actual class. For most solo-dev open source projects, target a single-instance deployment with clean boundaries that allow scaling later if adoption grows. Keep it flexible without going overboard — the default is simple with escape hatches, not enterprise infrastructure.

5. **Present the draft to the developer** — Share the document and ask for corrections. Focus the review on:
   - Is the system class correct? (internal tool, customer-facing, mission-critical)
   - Are all personas accounted for with appropriate interfaces?
   - Are the layer boundaries right?
   - Is the data strategy appropriate for the expected scale?
   - Are there assumptions that are wrong?

### Phase 4: Refine

Iterate until the architecture is solid. Expect 2-4 rounds.

1. **Apply corrections surgically** — Edit the sections that changed. Do not rewrite the whole document each round.

2. **Resolve assumptions** — As the developer answers, replace `[ASSUMPTION — verify]` markers with confirmed values.

3. **Check for internal consistency** — After each round, verify:
   - Every persona has a path to their needed functionality through the documented interfaces
   - Data flows match the layering (interfaces → service → data, no shortcutting)
   - Deployment topology matches the component boundaries
   - Scaling strategy matches the expected load profile

4. **Confirm completion** — When the developer has no further corrections and all assumptions are resolved (or explicitly accepted as deferred), the architecture document is done.

## Architecture dimensions

Every architecture document covers these six dimensions. They are not independent — changes in one affect the others.

### Interfaces

All user-facing entry points into the system. Interfaces are peers — none sits in front of another.

- **CLI** — Commands, arguments, output format, sync vs. async behavior
- **REST API** — Endpoints, authentication, versioning, rate limiting
- **Web** — Frontend framework, rendering strategy (SSR, CSR, SSG), real-time needs
- **MCP** — Tools, resources, prompts exposed to AI agents
- **TUI** — Screen layout, navigation, real-time updates
- **Workers / background** — Scheduled tasks, event-driven processing, queues
- **Other** — gRPC, GraphQL, websockets, SDKs, webhooks

### Layers

The internal structure and how components communicate.

- **Interface layer** — Each interface type (CLI, API, web) with its framework and conventions
- **Service layer** — Business logic, the single source of truth for data access and domain rules
- **Data access layer** — ORM, query patterns, transaction management
- **Infrastructure layer** — Configuration, logging, monitoring, caching
- **Cross-cutting concerns** — Authentication, authorization, error handling, validation

### Components

The named, bounded pieces of the system. Each component has a single responsibility and clear interfaces.

- **Identify each component** — Name it, state its responsibility, note which layer it lives in
- **Define component boundaries** — What lives inside each component? What does it expose? What does it depend on?
- **Map components to interfaces** — Which component serves which interface? Can one component serve multiple interfaces?
- **Note inter-component communication** — How do components talk to each other? Direct calls, events, messages?
- **Flag components that are too broad or too narrow** — A component that does everything is a smell. A component that does one tiny thing may be premature decomposition.

### Data

How data is stored, accessed, and protected.

- **Primary store** — Database type, why it was chosen, what it stores
- **Secondary stores** — Caches, search indexes, object storage, message queues
- **Data model** — Key entities, their relationships, cardinality
- **Data flow** — How data moves through the system (ingestion → processing → storage → consumption)
- **Consistency** — Where strong consistency is required vs. where eventual consistency is acceptable
- **Retention and archival** — How long data lives, what gets purged, what gets archived

### Deployment

How the system is packaged, delivered, and run.

- **Packaging** — Containerized, bare metal, serverless, hybrid
- **Orchestration** — Docker Compose, Kubernetes, managed services, none
- **Environment strategy** — How dev, staging, production differ
- **Configuration** — Environment variables, config files, secrets management
- **CI/CD** — Build, test, deploy pipeline
- **Observability** — Logging, metrics, tracing, alerting

### Scale

How the system grows and what breaks first.

- **Expected load** — Users, requests per second, data volume, growth rate
- **Scaling strategy** — Horizontal, vertical, neither (and why)
- **Bottlenecks** — What breaks first under load and how to address it
- **Escape hatches** — Which boundaries are kept clean for future scaling, which are deferred
- **Redundancy** — Where redundancy is needed now vs. where it can wait

## Key principles

- **Personas drive interfaces.** Every primary persona needs a path to their goals. If a persona has no interface, the architecture is incomplete.
- **Interfaces are peers.** The CLI is not "less than" the API. The MCP tools are not an afterthought. Each interface serves a different persona with different constraints.
- **Proportional engineering.** Match the architecture to the system's actual class. Simplicity is the default — complexity requires justification.
- **Assumptions are marked, not hidden.** `[ASSUMPTION — verify]` is better than a confident wrong statement.
- **The document is iterative.** The first draft is a proposal, not a decree. Refinement is expected and built into the workflow.
- **This is high-level, not implementation.** You define the shape, the boundaries, the flow. You do not write service code, define schemas, or design migrations. That is `robs-design`'s job.
