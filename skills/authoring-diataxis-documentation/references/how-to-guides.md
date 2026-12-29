# Writing How-to Guides

A how-to guide directs a competent user through a real-world task toward a goal. It is **goal-oriented**, written from the user's problem perspective, and assumes the reader knows what they want to achieve. Official source: [Diátaxis — How-to guides](https://diataxis.fr/how-to-guides/).

**Form voice:** load [voice-how-to.md](voice-how-to.md) alongside [voice-and-style.md](voice-and-style.md). Writers must not blend how-to voice with tutorial or explanation voice; use a separate writer per form on multi-form work.

## Contents

[Reader state](#reader-state-and-need) · [Voice](#voice-and-grammar) · [Titles](#titles) · [Anatomy](#anatomy-and-template) · [Prerequisites](#prerequisites) · [Decision points](#judgment-and-decision-points) · [Verification](#verification) · [Cleanup](#cleanup-and-rollback) · [Linking](#linking-rules) · [Variation](#real-world-variation) · [Safety](#safety) · [Testing](#testing-and-verification) · [Failure modes](#common-failure-modes) · [Examples](#good-and-bad-micro-examples) · [Boundary](#boundary-with-tutorials) · [Checklist](#final-checklist) · [Related](#related-references) · [Official URLs](#official-urls)

## Reader state and need

- The reader is **at work**: applying existing skill to accomplish a task.
- The reader is already competent in the domain and knows the goal, even if they do not know the product's steps.
- The reader owns the situation, including its variations and risks. The guide prepares them for the unexpected rather than eliminating it.
- A how-to guide is **not** a procedure manual for the machinery. "To shut off the water, turn the tap clockwise" is not guidance; the reader needs to know how much, how fast, and for what purpose.

Define each guide by a **use case**: a human outcome, not a product operation. "How to rotate signing keys without downtime" is a goal; "Using the rotate command" is machinery. See [personas-and-use-cases.md](personas-and-use-cases.md).

## Voice and grammar

| Element               | Rule                                                                                                                 |
| --------------------- | -------------------------------------------------------------------------------------------------------------------- |
| Mood                  | Use **conditional imperatives**: "If you want X, do Y." "To achieve W, do Z."                                        |
| Opening               | State the goal: "This guide shows you how to…".                                                                      |
| Person                | Address the reader as "you" with imperative steps. Avoid "we" (that is tutorial voice).                              |
| Tense                 | Present tense for actions and results.                                                                               |
| Explanation           | Exclude it. Link to explanation for "why".                                                                           |
| Reference             | Exclude it. Link to reference for options; state only the value needed for this goal.                                |
| Teaching, digressions | Exclude both. The reader is already competent; every paragraph advances the goal or is a necessary warning/decision. |

The guide is a contract: "If you face this situation, work through these steps and you reach the result." State the situation and result honestly so the contract holds.

## Titles

Use **"How to …"** titles that name the user's outcome exactly; good titles are also search-friendly. Use "How to configure reconnection back-off policies" or "How to rotate signing keys without downtime". Avoid "Integrating application performance monitoring" (nominalized; may be about whether to integrate), "Application performance monitoring" (a topic, not a goal), and "How to build a web application" (too broad; no specific problem or completion point). If the page helps the reader decide whether to do something, it is explanation, not a how-to. See [diataxis-model.md](diataxis-model.md).

## Anatomy and template

````markdown
# How to <achieve a specific outcome>

This guide shows you how to <outcome> in <context>. It assumes <one-line scope>.

## Before you start

- <Permissions, access, or state required>
- <Minimum version; backup or maintenance-window requirement>

## Steps

### 1. <Action>

<Conditional imperative: "To … , run …".>

```bash
<exact command>
```

**If** <condition>, **then** <specific action>. For <other condition>, see
[<reference page>](../reference/<page>.md).

### 2. <Action>

<Continue.>

## Verify the result

<Command or check and the expected output that proves the goal is met.>

## Clean up

<Remove temporary resources, restore settings, stop services, revoke credentials.>

**Who this is for:** [<Persona name>](../index.md)

**Prerequisites:** [<Required setup page>](../how-to/<setup-slug>.md)

**Related**

- **Reference:** [<Reference page for options>](../reference/<page>.md)
- **Understand:** [<Explanation of why this works>](../explanation/<topic>.md)
- **Learn:** [<Tutorial>](../tutorials/<page>.md) (only when prerequisites are missing)
````

## Prerequisites

State only what this task requires, and assume competence elsewhere. List required permissions, roles, access, and starting state. State version constraints when behavior depends on them. Warn before irreversible or scope-changing prerequisites: backups, maintenance windows, disabled autoscaling, drained traffic. Link setup or teaching prerequisites rather than reproducing them ("If you have not configured SSO, see How to configure SSO", with the page title linked). Do not teach basics in "Before you start"; if the reader lacks them, link a tutorial. See [tutorials.md](tutorials.md). Include the starting state explicitly so the reader can tell whether the guide applies.

## Judgment and decision points

A how-to is not always linear. Real tasks branch, overlap, and require judgment; address thinking as well as doing.

- Use explicit conditions for forks: "**If** your cluster uses managed certificates, skip to step 4." "**For** staging, use the staging endpoint."
- State decisions in the imperative and give the criterion, not the theory: "Choose the smaller instance size if your test suite runs in under two minutes."
- Support multiple entry and exit points; link to prerequisite portions rather than duplicating them.
- Tie alternatives to a goal-relevant criterion; do not list every option. For many options, send the reader to reference with a pointer to the relevant choice.
- Give ordering rationale where order is not obvious: "Rotate the primary before updating clients so sessions are not dropped."
- A decision is a step if the reader must act on it.

## Verification

Every how-to guide tells the reader how to confirm success. Give a concrete check: command, UI location, status field, or log line. Show the expected result, including exact values or patterns where stable. If multiple outcomes are valid, state how to distinguish success from failure. Put verification after the step or group that produced the result, and add a final verification section for the overall goal. Include pointers for likely failures rather than troubleshooting essays; link a troubleshooting how-to for deeper cases.

## Cleanup and rollback

Include cleanup when the guide changes shared or persistent state. Remove temporary files, users, tokens, containers, firewall rules, or test data created by the guide. Restore settings changed temporarily (maintenance mode, draining, feature flags, DNS weights). Give the rollback for irreversible or high-impact operations, or state that rollback is impossible and what to do beforehand. Separate optional cleanup from required cleanup; do not let cleanup obscure a successful result. Keep cleanup short and safe to rerun.

## Linking rules

Do not embed reference or explanation in a how-to guide. Link out at the point of need.

- **Options and full lists:** "For the full list of supported flags, see Configuration reference" (link the title). State only the value used here.
- **Why this works:** "This keeps old sessions valid during the swap; see Session continuity" (link the title).
- **Visuals:** use a Mermaid/SVG flow when a step depends on a diagram, or a verified screenshot when the reader must recognize the UI. Follow [visuals-and-diagrams.md](visuals-and-diagrams.md); do not add banners or screenshots that merely repeat the step.
- **Learning the basics:** link a tutorial, not a lecture.
- **Adjacent tasks:** link other how-to guides a user at this goal commonly needs next.
- **Persona gateway:** link the gateway(s) this guide serves under **Who this is for** (`../index.md`, plus `../../<other-persona>/index.md` when shared).
- **Verification and safety:** link other how-tos rather than duplicating warning sequences.
- **External tools and platforms:** link named technologies, platforms, standards, and vendor services to official docs where they affect the task; keep required steps safe and local instead of outsourcing them.
- Use descriptive link text naming the outcome or concept; never "here" or "click here". See [cross-linking.md](cross-linking.md).

## Real-world variation

A guide useful only in the author's exact environment is rarely valuable. Remain open to variation without losing focus.

- Parameterize genuine variation at the top: platforms, versions, deployment targets, or scale tiers. State defaults and the scope the steps were tested in.
- Use clearly marked and defined placeholders (`$REGION`, `YOUR_ORG`) when values must vary; use literal values when one value keeps instructions copy-pasteable.
- Give the general pattern and one concrete example when environments vary widely, rather than enumerating every environment; point to environment-specific guides when variation is substantial. When variation changes the goal, safety posture, or verification, split into separate how-to guides. Do not combine unrelated goals with "Option A / Option B" at the top.

## Safety

The user owns the risk in a how-to guide; the author must make that risk visible.

- Put warnings **before** the action, not after: data loss, downtime, cost, security exposure, irreversibility, quota or rate limits. State preconditions for safe execution: backup, dry-run, maintenance window, least-privilege credentials.
- Avoid embedding real secrets, tokens, or personal data; use placeholders and point to a secret-management how-to.
- Prefer reversible operations and least-privilege scope; call out when a step widens access. For destructive steps, include confirmation checks (list the target, check the environment) and a rollback or recovery path.
- Do not omit risky details to keep the guide short; state them plainly and link deeper safety material.

## Testing and verification

See [verifying-technical-claims.md](verifying-technical-claims.md).

- Execute every step in an environment matching the stated prerequisites, on each platform or version claimed.
- Exercise every branch and decision point, including fallback paths.
- Check that each prerequisite is sufficient and correctly stated; verify version-specific behavior against the target version.
- Confirm the verification step passes from a clean start and fails detectably when a step is skipped.
- Test cleanup and rollback; confirm the environment is restored.
- Re-test after product, UI, or command changes; update outputs and conditions.
- Check that links resolve and that linked pages cover what the guide claims.

## Common failure modes

| Failure                                        | Fix                                                        |
| ---------------------------------------------- | ---------------------------------------------------------- |
| Title names a topic or noun ("Authentication") | Retitle as "How to <outcome>".                             |
| Page teaches basics or explains concepts       | Extract to tutorial/explanation; link instead.             |
| Reference tables embedded in steps             | Move to reference; keep only the needed value.             |
| Steps mirror the UI instead of the user's goal | Rewrite from the problem perspective; organize by outcome. |
| Linear steps for a task with real branches     | Add explicit conditions and alternate paths.               |
| No verification step                           | Add a success check and expected result.                   |
| No cleanup or rollback                         | Add cleanup or state explicitly that it is not reversible. |
| Warnings appear after destructive steps        | Move warnings before the action.                           |
| "Simply", "just", "obviously"                  | Delete; replace with the actual step or condition.         |

## Good and bad micro-examples

```text
Problem perspective
Bad:  Click Rotate. A modal appears. Click Confirm.
Good: To replace a compromised signing key without invalidating active sessions,
      publish a secondary key first, then retire the old key after the session
      lifetime. This guide shows you how.

Conditional imperative
Bad:  Now we'll configure the retry policy. Retries are important because
      transient network failures happen in distributed systems...
Good: To retry transient failures, set `retries` to `5`. For the full list of
      retry settings, see [Retry configuration reference](../reference/retries.md).

Decision point
Bad:  Configure the storage backend as appropriate for your environment.
Good: If your cluster runs in a single region, use `local` storage. If it spans
      regions, use `replicated` and continue to step 4.

Verification and cleanup
Bad:  The deployment should now work.
Good: Run `acme status --deployment payments` and confirm the output reports
      `healthy: true` and `readyReplicas: 3`. Then remove the temporary admin
      token with `acme tokens revoke $TEMP_TOKEN`.
```

## Boundary with tutorials

How-to guides and tutorials are the most commonly conflated forms because both direct action and both use steps. Distinguish by need: tutorial = study, how-to = work. Official comparison: [The difference between a tutorial and how-to guide](https://diataxis.fr/tutorials-how-to/).

| Signal           | Tutorial                        | How-to guide                   |
| ---------------- | ------------------------------- | ------------------------------ |
| Reader knowledge | May be new; learning the domain | Competent; knows the goal      |
| Opening          | "We will build…"                | "This guide shows you how to…" |
| Voice            | "We" + imperative               | Conditional imperative, "you"  |
| Path             | One managed path, no choices    | Branches, conditions, judgment |
| Environment      | Contrived and controlled        | Real world and variable        |
| Success measure  | Expected output at every step   | Success check for the goal     |

**Convert or split when:**

- The page starts by teaching concepts or setting up a learning environment for a newcomer → it is a tutorial; move it or link one as a prerequisite.
- A single how-to guide serves several distinct goals or audiences → split by goal; keep one goal per guide.
- A guide accumulates "if you want to learn about X, see…" narrative → extract explanation.
- A guide accumulates full option catalogs → extract reference.
- A tutorial's optional branches and variations should be preserved → extract them as how-to guides and leave one path in the tutorial.
- The task is genuinely open-ended ("build a web application") with no specific problem or end state → it is not a how-to; replace with bounded guides or a tutorial.

When splitting or converting, update persona gateways and inbound links. See [diataxis-model.md](diataxis-model.md), [tutorials.md](tutorials.md), and [cross-linking.md](cross-linking.md).

## Final checklist

- [ ] One primary form: how-to guide. Title is "How to <specific outcome>".
- [ ] Opening sentence states the task and scope from the user's problem perspective.
- [ ] Reader is assumed competent; no teaching, no explanation, no option catalogs.
- [ ] "Before you start" lists necessary permissions, state, versions, and backups.
- [ ] Steps use conditional imperatives and include decision points where the task branches; steps are concise and scannable, not dense prose.
- [ ] Formatting fits content: numbered steps, tables for option sets/decisions, a Mermaid/SVG flow when order/branches/state are non-obvious, callouts for warnings, code blocks for commands. No mega-bullets or prose walls.
- [ ] Warnings appear before risky or destructive actions; recovery or rollback is given.
- [ ] Each step or phase includes a way to confirm the result; cleanup is included or irreversibility is stated.
- [ ] Reference and explanation are linked, not embedded; persona gateway and adjacent pages linked. Named external tools/platforms/standards link to official docs where relevant.
- [ ] Variation is parameterized or scoped; distinct goals are split into separate guides.
- [ ] Verification and cleanup were tested in a realistic environment; every claimed command works and links resolve.

## Related references

[tutorials.md](tutorials.md) · [reference.md](reference.md) · [explanation.md](explanation.md) · [personas-and-use-cases.md](personas-and-use-cases.md) · [formatting-and-structure.md](formatting-and-structure.md) · [cross-linking.md](cross-linking.md) · [templates.md](templates.md) · [verifying-technical-claims.md](verifying-technical-claims.md) · [quality-review.md](quality-review.md)

## Official URLs

https://diataxis.fr/how-to-guides/ · https://diataxis.fr/tutorials-how-to/ · https://diataxis.fr/map/ · https://diataxis.fr/compass/
