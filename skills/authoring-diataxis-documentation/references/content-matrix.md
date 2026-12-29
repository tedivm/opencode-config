# Content Matrix

## Contents

- [Purpose](#purpose)
- [Template](#template)
- [Status vocabulary](#status-vocabulary)
- [Coverage rules](#coverage-rules)
- [Prioritization](#prioritization)
- [Worked example](#worked-example)
- [Gap analysis and coverage checks](#gap-analysis-and-coverage-checks)
- [Coverage report format](#coverage-report-format)
- [Maintaining the matrix](#maintaining-the-matrix)
- [Workspace integration](#workspace-integration)

## Purpose

The matrix maps **personas × topics/use cases × the four forms**. It is the single source for gap analysis, authoring order, and the link plan. Its job is to expose missing coverage—especially missing **Understand** pages—before publication.

Topics come from the topic inventory in [topic-inventory.md](topic-inventory.md) and `04-use-cases.md`. Personas come from [personas-and-use-cases.md](personas-and-use-cases.md). Form definitions come from [diataxis-model.md](diataxis-model.md).

## Template

One row per persona × topic/use case. Include the topic name, not only a task outcome. One column per form. Put the docs-relative page path (including owning persona sub-site) with the status when known. For shared pages, record the owning sub-site in Notes.

```markdown
# Content Matrix

| ID    | Persona               | Topic               | Use case / reader question                      | Priority | Learn (Tutorial)                                               | Do (How-to)                                                 | Reference                                                     | Understand (Explanation)                                    | Notes                                                     |
| ----- | --------------------- | ------------------- | ----------------------------------------------- | -------- | -------------------------------------------------------------- | ----------------------------------------------------------- | ------------------------------------------------------------- | ----------------------------------------------------------- | --------------------------------------------------------- |
| T-001 | platform-operator     | Deployment topology | Deploy service to production for the first time | P0       | drafted `platform-operator/tutorials/first-deployment.md`      | needed `platform-operator/how-to/deploy-service.md`         | exists `platform-operator/reference/configuration-options.md` | planned `platform-operator/explanation/deployment-model.md` |                                                           |
| T-002 | application-developer | Key rotation        | Rotate API credentials without downtime         | P0       | needed `application-developer/tutorials/rotate-credentials.md` | exists `application-developer/how-to/rotate-credentials.md` | exists `application-developer/reference/cli.md`               | needed `application-developer/explanation/key-rotation.md`  | Cross-form coverage expected; shared reference owned here |
| T-003 | end-user              | Event search        | Export a report as CSV                          | P1       | not-needed: no learning path for a single CSV export           | needed `end-user/how-to/export-report.md`                   | needed `end-user/reference/export-options.md`                 | needed `end-user/explanation/report-data-model.md`          |                                                           |

## Non-applicable categories

- <category>: <reason>
```

Cell values use the status token first, followed by a backticked path when known. Use `—` only in planning notes, not in the matrix. Use cases and topics are internal planning tools; published persona gateways present the resulting pages under Learn / Do / Reference / Understand, not as a use-case table.

## Status vocabulary

| Status           | Meaning                                                                                                |
| ---------------- | ------------------------------------------------------------------------------------------------------ |
| `needed`         | This substantive topic requires this form and no page or plan exists yet.                              |
| `planned`        | A path is chosen and authoring is queued, but no draft exists.                                         |
| `drafted`        | A draft exists in the run workspace or branch and has not been published or verified.                  |
| `exists`         | A published page serves the topic in this form and is believed current.                                |
| `needs-update`   | A page exists but is stale, incomplete, inaccurate, or mixed with another form for this topic.         |
| `not-needed`     | This form genuinely has no distinct job for this topic; add the reason in Notes.                       |
| `not-applicable` | The persona or topic does not apply to this product; use on a whole row or in the non-applicable list. |

Use these tokens exactly across the matrix, workspace files, and reports. Promote a cell only when its condition is met: `planned` requires a path, `drafted` requires a file, `exists` requires a published, verified page.

## Coverage rules

These rules override minimal-coverage instincts:

- **Default all four forms for every substantive topic.** Every substantive topic gets a real Learn, Do, Reference, and Understand candidate unless a form has no meaningful job. Do not treat a form as optional because it seems hard or because another page mentions the topic.
- **Every major topic needs an Understand page.** Subsystems, domain models, lifecycle/state machines, security boundaries, integration seams, frontend behavior, and design tradeoffs all need explanation pages. A reference or how-to that mentions the concept does not satisfy the understanding need.
- **Cross-form duplication is expected and valuable.** The same topic appears in all four forms with different framing and detail. Never mark a cell `not-needed` because "covered by another form" or "covered elsewhere." Do not delete an explanation because a reference page states the same facts.
- **Same-form duplication is different.** Two pages of the same form serving the same persona and topic should be merged or one made canonical. Do not copy a single form page across persona sub-sites without a persona-specific reason.
- **Thin is fine; filler is not.** A short explanation or compact reference can be excellent. The page must serve its own reader need; it should not duplicate another page's paragraphs.
- **Use `not-needed` sparingly and explicitly.** Legitimate examples: a trivial single-step UI task with no learning path or conceptual model of its own; a very narrow utility where a tutorial would be manufactured padding. The reason must explain why the form has no distinct job, not just "not needed."
- **Topics with only reference/how-to coverage are a warning.** Mark them as coverage gaps and revisit the topic inventory before declaring the docs set finished.
- **Planned/future topics are not current coverage.** Keep them out of the current matrix or label them separately as planned; do not count future planning pages as shipped Understand coverage.

## Prioritization

Assign each row `P0`, `P1`, or `P2` using criticality, frequency, risk, and gap severity from [personas-and-use-cases.md](personas-and-use-cases.md):

- `P0`: critical, high-risk, or security/data-loss topics with missing or wrong required forms—especially missing explanations or references.
- `P1`: frequent core topics with weak or missing forms.
- `P2`: lower-frequency or lower-risk improvements or polish on existing coverage.

Author P0 required cells first, then P0 recommended, then P1. Understanding pages are not automatically lower priority than how-tos for P0 topics.

## Worked example

```markdown
| ID    | Persona               | Topic                    | Use case / reader question                | Priority | Learn (Tutorial)                                               | Do (How-to)                                              | Reference                                                   | Understand (Explanation)                                       | Notes                                                                              |
| ----- | --------------------- | ------------------------ | ----------------------------------------- | -------- | -------------------------------------------------------------- | -------------------------------------------------------- | ----------------------------------------------------------- | -------------------------------------------------------------- | ---------------------------------------------------------------------------------- |
| T-010 | end-user              | Sign-in and data sources | Sign in and connect a data source         | P0       | exists `end-user/tutorials/connect-source.md`                  | needed `end-user/how-to/connect-source.md`               | needs-update `end-user/reference/connectors.md`             | needed `end-user/explanation/source-connections.md`            | Reference omits OAuth scopes                                                       |
| T-011 | end-user              | Account recovery         | Recover access after losing an MFA device | P1       | not-needed: urgent recovery is a task/procedure, not a lesson  | needed `end-user/how-to/recover-account.md`              | needed `end-user/reference/recovery-options.md`             | needed `end-user/explanation/account-recovery-model.md`        | Support ticket recurring issue                                                     |
| T-012 | platform-operator     | Backup and restore       | Back up and restore state                 | P0       | needed `platform-operator/tutorials/first-backup-restore.md`   | exists `platform-operator/how-to/restore-from-backup.md` | needed `platform-operator/reference/recovery-manifest.md`   | needed `platform-operator/explanation/recovery-model.md`       | Restore manifest undocumented                                                      |
| T-013 | plugin-author         | Publishing plugins       | Publish a plugin                          | P1       | drafted `plugin-author/tutorials/first-plugin.md`              | needed `plugin-author/how-to/publish-plugin.md`          | exists `application-developer/reference/plugin-manifest.md` | needed `plugin-author/explanation/plugin-lifecycle.md`         | Shared reference owned by application-developer; tutorial draft needs verification |
| T-014 | application-developer | Rate limits              | Understand rate-limit behavior            | P2       | needed `application-developer/tutorials/handle-rate-limits.md` | needed `application-developer/how-to/retry-requests.md`  | exists `application-developer/reference/rate-limits.md`     | needed `application-developer/explanation/rate-limit-model.md` | Clients need retry model                                                           |
```

In this excerpt, each substantive topic has an Understand cell; T-011 omits only a tutorial because urgent MFA recovery is not learned through a lesson. A row with only reference/how-to would be flagged for missing explanation.

## Gap analysis and coverage checks

Run these checks before authoring and after each authoring wave:

- **Topic coverage:** Every topic in the topic inventory appears in the matrix; every major topic has an Understand cell at least `planned`.
- **Required-form gaps:** Every active row has all four forms at `drafted`, `exists`, `needs-update`, or a reason-bearing `not-needed`. Remaining `needed` or `planned` cells are explicit gaps with an owner or deferral decision.
- **Understanding coverage:** Count Understand pages versus Reference and How-to pages. If explanations are a small token handful relative to the rest of the set, revisit the topic inventory; add missing explanation topics rather than folding them into how-tos or reference pages.
- **Explanations without coverage:** Flag any topic that appears only as a reference/how-to or only as a section inside another page; decide whether it needs a bounded Understand page.
- **Priority gaps:** No P0 required cell remains `needed` or `planned` in a finished docs change unless the final report records why.
- **Pending updates:** Every `needs-update` cell has a note describing the defect and a plan to fix it.
- **Orphan pages:** List content pages not referenced by any matrix cell. Assign each page to a topic/use case and form, link it from the right persona sub-site, convert it to the correct form, or flag it for archive with approval.
- **Orphan personas:** List active persona sub-sites/gateways with no topics/use cases or no linked live pages. Remove the gateway, add coverage, or mark its status honestly.
- **Shared-page ownership:** Flag pages serving multiple personas. Each must have one owning sub-site and cross-persona links from the other gateways, or a documented reason for a separate persona variant.
- **Same-form duplicate coverage:** Find cells where two live pages of the same form claim the same persona + topic + form. Merge them or assign one canonical page and link the other. Do not confuse this with healthy cross-form coverage.
- **Formatting/richness plan:** For each authored row, note the intended structured elements (table, diagram, callout, comparison, example) where the material calls for them; pages should not default to prose blobs.
- **Page purity:** Flag any page serving a topic without a single primary form, or serving a form cell from the wrong directory.

## Coverage report format

Report matrix status at phase boundaries and in the final handoff. Keep it compact.

```text
Content matrix coverage — <project> — <run-id>

Personas: <n> active; non-applicable categories: <list with reasons>
Topics: <n> total (<n> P0, <n> P1, <n> P2); no-Understand topics: <list or none>
Use cases: <n> total (<n> P0, <n> P1, <n> P2)

Form         exists  needs-update  drafted  planned  needed  not-needed
Tutorial         3              0        1        0       2           7
How-to           4              1        0        1       3           5
Reference        5              2        0        0       2           5
Explanation      8              0        1        0       1           1

Gaps requiring action:
- P0 T-003 explain: restore/recovery model — needed
- P1 T-011 reference: MFA recovery options — needed

Understanding coverage:
- Topics with no Understand page: <list> (must be resolved or explicitly deferred)
- Topics only mentioned inside another page: <list>

Pending updates:
- T-010 end-user/reference/connectors.md: missing OAuth scopes

Orphans:
- end-user/how-to/legacy-export.md: not linked from any persona gateway or topic

Same-form duplicates:
- T-002 how-to: application-developer/how-to/rotate-keys.md and platform-operator/how-to/credential-rotation.md (choose one owner)

Decisions and deferrals:
- T-014 explanation deferred to P2; rationale recorded in 06-decisions.md
```

## Maintaining the matrix

- **Generation:** Seed rows from the topic inventory and persona use cases. Set all four substantive forms to `needed`; mark a form `not-needed` only with a reason. Record an owning persona sub-site for every path. As drafts appear in the run workspace, set `drafted`; only the parent sets `exists` after publication and verification.
- **Update:** When behavior, API, UI, or config changes, set every affected cell to `needs-update` and add the specific defect. Update the topic inventory if the change introduces or removes a concept, not just a task. Do not remove an explanation because a reference now mentions the same behavior.
- **Migration:** Map existing pages to rows and forms, mark them `exists` or `needs-update`, mark missing forms—especially missing Understand pages—`needed`, and expand the topic inventory from planning/OpenSpec where legacy docs are thin. Never mark a cell `exists` for a page still containing mixed forms.
- **After review:** Apply review findings to statuses, update the coverage report, and carry unresolved choices into the final report.

The matrix is a planning and review artifact, not a published page. Do not link it from docs.

## Workspace integration

- `03-personas.md`: persona list, categories considered, non-applicable reasons, gateway status and evidence.
- `04-use-cases.md`: **topic inventory** plus persona use cases with outcome, trigger, frequency/criticality, evidence, success evidence, and form needs.
- `05-content-matrix.md`: the matrix, statuses, gaps, understanding coverage, and coverage report.
- `07-link-plan.md`: derived from the matrix; every page in an `exists`, `drafted`, or `planned` cell gets its owning persona gateway link, any secondary persona gateway links, prerequisites, and adjacent-form links—including same-topic links across all four forms. Every persona sub-site gateway lists the pages from its rows, including shared cross-persona pages.

Update the matrix before revising the link plan so links never point to pages the matrix does not account for. See [scratch-workspace.md](scratch-workspace.md) for the file lifecycle and [cross-linking.md](cross-linking.md) for link block rules.
