# Worked Example

## Contents

- Scenario
- Brief and coverage decisions
- Personas, topics, and use cases
- Content matrix excerpt
- Target structure
- Docs home excerpt
- Voice across the forms
- Persona gateway excerpt
- Page links
- External references
- Formatting and visuals
- Review notes
- What this example demonstrates

## Scenario

**Larkspur** is a fictional self-hosted event ingestion service. It has:

- a web UI where end users view and filter events;
- a workspace admin UI for members, roles, and retention settings;
- a REST API and SDK for application developers;
- a CLI and Kubernetes chart for deployers and platform operators;
- a backup/restore command and monitoring endpoints.

The task is to create a documentation set from scratch. This example stays small: five personas, four substantive topics, and a vertical slice before fan-out. OpenSpec specs, planning notes, and the underlying tests establish current behavior; open and closed issues and the admin UI establish personas and recurring reader questions.

## Brief and coverage decisions

```text
Mode: generate
Goal: first complete docs set for Larkspur 2.x
Primary audience for pilot: deployer
Docs root: docs/ (new; persona sub-sites below it)
Sources: planning notes/wireframes, OpenSpec specs/change proposals under openspec/, CLI/API/UI code and tests, open and closed tickets
Framework: Markdown site with sidebar, build/link checks, redirects supported
Non-goals: contributor docs, SDK reference generation, localized docs
```

Coverage checklist recorded in `03-personas.md`:

| Category                             | Applicable? | Reason                                                                                                    |
| ------------------------------------ | ----------- | --------------------------------------------------------------------------------------------------------- |
| Front-end end users                  | yes         | View and filter events in the web UI                                                                      |
| Front-end admins/editors/analysts    | yes         | Workspace admins manage members, roles, retention                                                         |
| Application developers / integrators | yes         | REST API and SDK consumers                                                                                |
| Deployers / platform operators       | yes         | Install, upgrade, monitor, recover                                                                        |
| Maintainers / contributors           | no          | Public contribution guide is out of scope for this release                                                |
| Security / compliance / support      | no          | No dedicated security reviewer persona yet; security tasks are handled by platform operators in this pass |
| Automation / machine consumers       | yes         | CI pipelines create and rotate ingestion keys; covered under application developers for this pass         |

Non-applicable categories are recorded with reasons rather than omitted.

## Personas, topics, and use cases

| Persona                                         | Group        | Status                      | Evidence                                                                  | Priority  |
| ----------------------------------------------- | ------------ | --------------------------- | ------------------------------------------------------------------------- | --------- |
| Deployer (`deployer`)                           | System-level | Verified by owner interview | Helm chart, install docs stub, deployment issues                          | Primary   |
| Platform operator (`platform-operator`)         | System-level | Partially verified          | CLI rollback/restore commands, monitoring config, closed incident tickets | Primary   |
| Application developer (`application-developer`) | System-level | Partially verified          | REST API, SDK examples, API tests, key-rotation planning notes            | Primary   |
| Workspace admin (`workspace-admin`)             | Front-end    | Assumed from admin UI       | Users/roles screens and permission tests                                  | Secondary |
| End user (`end-user`)                           | Front-end    | Partially verified          | Event search UI, UI tests, support questions                              | Secondary |

Topic inventory excerpt (from planning notes, OpenSpec designs, wireframes, code/tests, and tickets):

| Topic                            | Status  | Key sources                                            | Reader question the Understand page answers                              | Personas                               |
| -------------------------------- | ------- | ------------------------------------------------------ | ------------------------------------------------------------------------ | -------------------------------------- |
| Deployment and upgrade model     | shipped | architecture notes, Helm chart, rollout tests          | How does a rollout move from build to healthy without losing events?     | deployer, platform-operator            |
| Delivery guarantees and rollback | shipped | OpenSpec ingestion spec, queue tests, incident tickets | What happens to in-flight events during a rollback, and why?             | platform-operator, deployer            |
| Ingestion key rotation           | shipped | key-rotation design note, API tests, support tickets   | How can old and new keys overlap safely, and what are the tradeoffs?     | application-developer, workspace-admin |
| Event search and filtering       | shipped | wireframes, UI tests, filter planning notes            | How are filters applied and why do some event fields behave differently? | end-user, workspace-admin              |

Each substantive topic gets all four forms by default—a short page in each form is fine. The end-user search topic has a small tutorial (first filtered search), a how-to, a filter reference, and an explanation of how indexing and filters work. No form is marked `not-needed` merely because another form mentions the same facts.

Representative use cases:

```text
UC-001 | deployer | Deploy Larkspur to Kubernetes for the first time | P0
Trigger: Initial evaluation or production install
Success: Workspace is reachable and the smoke event appears in the UI
Topic: Deployment and upgrade model

UC-002 | platform-operator | Roll back a failed release without losing events | P0
Trigger: Failed upgrade or unhealthy rollout
Success: Previous version is serving and event delivery resumes
Topic: Delivery guarantees and rollback

UC-003 | application-developer | Rotate an ingestion key without dropping events | P1
Trigger: Scheduled rotation or suspected credential exposure
Success: New key works before old key is revoked
Topic: Ingestion key rotation

UC-004 | end-user | Find events from one source in a time range | P1
Trigger: Investigating recent activity
Success: Filtered result shows the expected events
Topic: Event search and filtering
```

## Content matrix excerpt

Cell format is `<status> \`<path>\`` per [content-matrix.md](content-matrix.md).

| ID    | Persona               | Topic                            | Use case / reader question                       | Priority | Learn (Tutorial)                                              | Do (How-to)                                                    | Reference                                         | Understand (Explanation)                                      | Notes                                                 |
| ----- | --------------------- | -------------------------------- | ------------------------------------------------ | -------- | ------------------------------------------------------------- | -------------------------------------------------------------- | ------------------------------------------------- | ------------------------------------------------------------- | ----------------------------------------------------- |
| T-001 | deployer              | Deployment and upgrade model     | Deploy to Kubernetes for the first time          | P0       | needed `deployer/tutorials/first-deployment.md`               | planned `deployer/how-to/upgrade-larkspur.md`                  | needed `deployer/reference/helm-values.md`        | planned `deployer/explanation/deployment-model.md`            | Pilot slice covers all four forms                     |
| T-002 | platform-operator     | Delivery guarantees and rollback | Roll back a failed release without losing events | P0       | needed `platform-operator/tutorials/rollback-drill.md`        | needed `platform-operator/how-to/roll-back-a-release.md`       | needed `platform-operator/reference/cli.md`       | needed `platform-operator/explanation/delivery-guarantees.md` | Shared reference owned here; cross-link from deployer |
| T-003 | application-developer | Ingestion key rotation           | Rotate an ingestion key without dropping events  | P1       | needed `application-developer/tutorials/rotate-key-safely.md` | needed `application-developer/how-to/rotate-ingestion-keys.md` | needs-update `platform-operator/reference/cli.md` | planned `application-developer/explanation/key-rotation.md`   | Shared CLI reference needs cross-persona links        |
| T-004 | end-user              | Event search and filtering       | Find events from one source in a time range      | P1       | needed `end-user/tutorials/first-filtered-search.md`          | needed `end-user/how-to/filter-events.md`                      | needed `end-user/reference/filter-options.md`     | needed `end-user/explanation/search-and-filtering-model.md`   | Short pages in each form; no filler                   |

Gaps are explicit and prioritized. Thin pages are acceptable; manufactured padding is not. Each cell's path includes its owning persona sub-site.

## Target structure

```text
docs/
  index.md
  deployer/
    index.md
    tutorials/
      first-deployment.md
    how-to/
      upgrade-larkspur.md
    reference/
      helm-values.md
    explanation/
      deployment-model.md
  platform-operator/
    index.md
    tutorials/
      rollback-drill.md
    how-to/
      roll-back-a-release.md
    reference/
      cli.md
    explanation/
      delivery-guarantees.md
  application-developer/
    index.md
    tutorials/
      rotate-key-safely.md
    how-to/
      rotate-ingestion-keys.md
    explanation/
      key-rotation.md
  workspace-admin/
    index.md
  end-user/
    index.md
    tutorials/
      first-filtered-search.md
    how-to/
      filter-events.md
    reference/
      filter-options.md
    explanation/
      search-and-filtering-model.md
```

The pilot slice is topic T-001 for the deployer across all four forms: `deployer/tutorials/first-deployment.md`, `deployer/how-to/upgrade-larkspur.md`, `deployer/reference/helm-values.md`, `deployer/explanation/deployment-model.md`, and the `docs/deployer/index.md` gateway. Once that slice builds, links, and passes review, the other pages fan out by topic, persona, or form. Shared pages such as the CLI reference stay in one owning sub-site (`platform-operator/`) and are linked from the other gateways.

## Docs home excerpt

`docs/index.md` opens with what Larkspur is before it asks the reader to pick a role:

````markdown
# Larkspur Documentation

## What is Larkspur?

Larkspur is a self-hosted service that collects events from applications, queues
them, and delivers them to downstream systems. Teams run it themselves when they
need control over where event data lives and how failed deliveries are replayed.

Applications send events through the API or SDK. Larkspur buffers each event,
applies delivery rules, and retries failed deliveries without requiring the
sender to stay connected.

## Core ideas

| Concept           | What it means                                     |
| ----------------- | ------------------------------------------------- |
| **Event**         | A single record an application sends to Larkspur. |
| **Queue**         | Buffered events waiting for delivery or retry.    |
| **Workspace**     | An organization's isolated Larkspur environment.  |
| **Delivery rule** | How and where a queued event is sent.             |

## From event to delivery

```mermaid
flowchart LR
  A["Application sends an event"] --> B["Larkspur queues it"]
  B --> C["Worker delivers it"]
  C -->|Failure| D["Retry with backoff"]
  D --> C
```

_Event delivery flow. Workers deliver queued events and retry failed deliveries with backoff._

## Start by role

Role cards for deployer, application developer, workspace admin, and end user follow. Each role header links to its persona overview—for example, `### [Deployer](deployer/)` in Markdown or a linked card title in Starlight—with starter articles in the body.
````

The docs home does not try to be a full explanation page: it gives a stranger the product in user-facing terms, the handful of concepts needed to orient, and then routes to role cards and real articles. Technical details stay in reference and explanation pages.

## Voice across the forms

Each form is drafted against its own dedicated voice reference ([voice-tutorial.md](voice-tutorial.md), [voice-how-to.md](voice-how-to.md), [voice-reference.md](voice-reference.md), [voice-explanation.md](voice-explanation.md)) and, in multi-writer runs, by a separate writer subagent per form. These openings cover related material without mixing forms.

| Form            | Example                                                                                                                                                                                                            |
| --------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Tutorial        | "In this tutorial, we will install Larkspur on a local Kubernetes cluster and send a first event. Along the way, we will create a workspace, apply the chart, and confirm that the event appears in the web UI."   |
| How-to guide    | "To rotate an ingestion key without dropping events, create a replacement key, update the sender, and then revoke the old key."                                                                                    |
| Reference       | "`larkspur keys rotate` issues a replacement ingestion key and marks the previous key for revocation after the configured overlap period."                                                                         |
| Explanation     | "Key rotation limits the impact of a leaked credential by giving senders an overlap window in which both keys are accepted. The tradeoff is a short period in which a revoked credential can still ingest events." |
| Persona gateway | "You are a deployer. Use Learn to deploy your first instance, Do to upgrade or roll back, Reference for exact Helm values, and Understand for the deployment model."                                               |

Bad blending to reject:

- A tutorial section titled "All Helm values" → move to `deployer/reference/helm-values.md` and link it.
- A how-to that explains delivery guarantees for four paragraphs → move the rationale to `platform-operator/explanation/delivery-guarantees.md` and keep a one-line link.
- An explanation that walks through every rollback command → extract the steps to `platform-operator/how-to/roll-back-a-release.md`.
- A reference page with "why we chose this default" → move rationale to explanation and keep the default as a fact.

## Persona gateway excerpt

`docs/deployer/index.md`:

```markdown
# Deployer

You install, upgrade, and maintain Larkspur in Kubernetes environments. You
usually work from the CLI and Helm chart, and you need exact version and value
constraints before changing a live installation.

## Overview

Larkspur is an event ingestion service that runs as a Kubernetes workload with
an API gateway, ingestion workers, and a queue-backed event store. As a
deployer, you own how those parts are installed, upgraded, and kept healthy.

Rollouts are reversible: a new version is verified before event delivery
resumes. The key boundary to understand is that **deployment health and event
delivery are separate concerns**—the chart configures the workload, while the
controllers decide when delivery resumes. Start with [Deployment and rollback
model](explanation/deployment-model.md) for the full picture.

## Learn

- [Deploy your first Larkspur instance](tutorials/first-deployment.md) — Build a working instance and send a first event.

## Do

- [Upgrade Larkspur](how-to/upgrade-larkspur.md) — Upgrade a release without losing queued events.

## Reference

- [Helm values reference](reference/helm-values.md) — Configuration values, defaults, and constraints.

## Understand

- [Deployment and rollback model](explanation/deployment-model.md) — Why rollouts are reversible and where events wait.

## Related personas

- [Platform operator](../platform-operator/index.md) — takes over monitoring and recovery after deployment.

## Scope

- Kubernetes deployments for Larkspur 2.x; local development is covered by the contributor docs.
```

The gateway opens with a high-level mental model, not a toolchain dump: exact Helm values and flags stay in `reference/helm-values.md`, and rollout rationale lives in the explanation. Evidence status stays in `03-personas.md`, not in the published page. Use cases remain in `04-use-cases.md` and the content matrix; the gateway presents the resulting articles directly under the four needs.

## Page links

`docs/deployer/tutorials/first-deployment.md` footer after a valid build:

```markdown
**Who this is for:** [Deployers](../index.md)

**Prerequisites:** [Install kubectl and Helm](https://helm.sh/docs/intro/install/) (external example; verify the actual project prerequisites before use)

**Related**

- **Do:** [Upgrade Larkspur](../how-to/upgrade-larkspur.md)
- **Reference:** [Helm values reference](../reference/helm-values.md)
- **Understand:** [Deployment and rollback model](../explanation/deployment-model.md)
```

The gateway links to the tutorial; the tutorial links back to the gateway; the adjacent forms are connected. If `how-to/upgrade-larkspur.md` does not exist yet, the Related block links only to pages that exist and the matrix records the gap. A shared page would add the other persona gateway with `../../<other-persona>/index.md`.

## External references

Named technologies in Larkspur pages link to official docs, inline or in a table. For example, the contributor stack reference uses:

| Technology | Version | Use                    | Docs                                                      |
| ---------- | ------- | ---------------------- | --------------------------------------------------------- |
| Go         | 1.27    | Server and CLI         | [go.dev/doc](https://go.dev/doc/)                         |
| PostgreSQL | 17      | Production event store | [PostgreSQL 17 docs](https://www.postgresql.org/docs/17/) |
| Kubernetes | 1.30+   | Deployment target      | [Kubernetes docs](https://kubernetes.io/docs/)            |
| Helm       | 3       | Chart packaging        | [Helm docs](https://helm.sh/docs/)                        |

A line such as "Deploy the chart with Helm on Kubernetes" links both tool names to their official docs; it does not leave them as bare product names. Provisional examples on the docs home are the exception: the home introduces the product in user-facing terms and leaves the stack table to the contributor reference.

## Formatting and visuals

Formatting follows content shape. For example, the Helm values reference uses a table rather than a mega-bullet:

```markdown
| Value                 | Default    | Required | Effect                                                                   |
| --------------------- | ---------- | -------- | ------------------------------------------------------------------------ |
| `replicaCount`        | `2`        | no       | Number of ingestion worker replicas                                      |
| `queue.maxInFlight`   | `100`      | no       | Events held per worker during rollout pause                              |
| `delivery.resumeMode` | `verified` | no       | `verified` waits for health checks; `immediate` resumes on pod readiness |
```

The deployment explanation uses a diagram for the flow, a short callout for the key boundary, and short paragraphs for the tradeoff:

````markdown
The controller checks the new version before it resumes event delivery. If the check fails, it restores the previous version first.

```mermaid
flowchart LR
    A[Apply new version] --> B[Verify cluster health]
    B -->|Healthy| C[Resume delivery]
    B -->|Unhealthy| D[Restore previous version]
    D --> E[Resume delivery]
```

_Upgrade and rollback flow. Delivery stays paused until one version is verified healthy._

> **Key boundary:** Deployment health and event delivery are controlled separately. A healthy rollout does not by itself mean queued events are draining.
````

The upgrade how-to also needs a screenshot of the cluster status table. The author cannot capture the admin UI, so the run workspace contains:

```markdown
# Screenshot Requests — Larkspur docs — 20261228-1530-example

| ID     | Target page and location                           | Screen / route                    | Role and account state                                 | Data / state to show                   | Viewport, theme, locale    | Crop / annotations                             | Redaction / privacy                          | Target filename                                        | Alt-text intent                                            | Priority | Status    | Notes                 |
| ------ | -------------------------------------------------- | --------------------------------- | ------------------------------------------------------ | -------------------------------------- | -------------------------- | ---------------------------------------------- | -------------------------------------------- | ------------------------------------------------------ | ---------------------------------------------------------- | -------- | --------- | --------------------- |
| SR-001 | `docs/deployer/how-to/upgrade-larkspur.md`, step 3 | Cluster overview `/clusters/demo` | Workspace admin; demo workspace with one outdated node | One outdated node and one current node | 1440px, light theme, en-US | Crop to the status table; arrow on **Upgrade** | Replace workspace name with `demo-workspace` | `docs/assets/screenshots/upgrade-cluster-overview.png` | Cluster overview showing **Upgrade** for one outdated node | P0       | requested | Needed before release |
```

Until SR-001 arrives, the step uses an HTML comment at the insertion point plus a clear text description of the table; the diagram is not replaced by a fake screenshot. When the developer supplies the image, it is verified, placed at the target path, given alt text and a caption, and SR-001 is marked `placed`.

## Review notes

Typical findings the review should produce for this example:

| Severity | Finding                                                                                     | Action                                                                                                                       |
| -------- | ------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| Blocker  | `deployer/reference/helm-values.md` lists a default that disagrees with `chart/values.yaml` | Correct the reference and add a verification row                                                                             |
| High     | `deployer/index.md` links to `how-to/upgrade-larkspur.md` before it exists                  | Remove the link or create the page in the same wave; keep `planned` in the matrix                                            |
| High     | Event search explanation was omitted because the how-to listed the filters                  | Add `end-user/explanation/search-and-filtering-model.md`; facts in a how-to do not satisfy understanding                     |
| Medium   | Deployment explanation is a six-paragraph prose wall describing the rollout                 | Replace the flow description with a Mermaid diagram, add the boundary callout, cut repeated restatements                     |
| Medium   | Gateway `Overview` lists Helm versions and every CLI flag                                   | Keep a high-level system model in the overview; move the facts to Reference/Understand                                       |
| Medium   | Docs home opens directly with role cards and never explains what Larkspur is                | Add a plain-language "What is Larkspur?" section and core-ideas table before the role cards                                  |
| Medium   | Contributor stack page names PostgreSQL, Kubernetes, and Helm without links                 | Link each name to official docs or add a Docs column in the stack table                                                      |
| Medium   | Deployment explanation reproduces every Helm value validation rule and error string         | Move the field rules/error table to the Helm values reference; keep the deployment model conceptual and link it              |
| Medium   | Diagram is followed by a visible "Text equivalent:" paragraph that repeats every node       | Remove the compliance label; use a natural caption and surrounding prose/semantic description that explains the relationship |
| Medium   | Tutorial includes a two-paragraph history of Helm                                           | Move to deployment explanation or cut to one sentence plus link                                                              |
| Medium   | External prerequisite link is unverified                                                    | Fetch and verify, or replace with a repo-supported prerequisite                                                              |
| Low      | Related block uses "Read more" as link text                                                 | Replace with descriptive link titles                                                                                         |

The review closes only after blockers/highs are fixed and re-checked in `08-review.md`; `09-report.md` records the build/link results, remaining P1 gaps, and the scratch root/workspace path.

## What this example demonstrates

- The docs home explains what the product is in user-facing terms and orients core ideas before presenting role cards; a visitor from a shared link can understand the project without opening a gateway.
- Personas, topics, and use cases exist before pages as planning inputs; the topic inventory draws from planning, OpenSpec, code/tests, and tickets.
- Every substantive topic gets all four forms by default; short pages are fine, but missing explanations are not.
- The persona gateway opens with a high-level overview and stays wayfinding, not a fifth form or a fact dump.
- The same subject has distinct voices in each form and links between them; each writer loads the form's dedicated voice guide and separate subagents write different forms.
- Formatting matches content: tables for option sets, useful diagrams for non-obvious flows/state/boundaries (neither missing nor redundant), natural captions/accessible descriptions without visible "Text equivalent" labels, callouts for key boundaries, concise prose. Explanations stay conceptual rather than reproducing reference tables or spec-level rules.
- Named technologies and standards link to verified official docs/specs/repos—inline on first useful mention, in a Docs-column table, or a short External references section—not just to internal pages.
- Links are planned as part of the matrix, not added after publishing.
- Verification, not prose polish, decides whether a page is ready.
