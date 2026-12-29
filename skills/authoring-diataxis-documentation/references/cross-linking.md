# Cross-Linking Documentation

## Contents

- [The link graph](#the-link-graph)
- [Paths in persona sub-sites](#paths-in-persona-sub-sites)
- [Required link blocks](#required-link-blocks)
- [Persona gateway links](#persona-gateway-links)
- [Shared pages and cross-persona links](#shared-pages-and-cross-persona-links)
- [Adjacent-form links](#adjacent-form-links)
- [External references](#external-references)
- [Generated reference exception](#generated-reference-exception)
- [Planning links in scratch](#planning-links-in-scratch)
- [Auditing and fixing links](#auditing-and-fixing-links)

## The link graph

Cross-linking is a first-class part of the documentation architecture, not a final polish step. Links turn separate pages into usable paths. Every page must connect the reader to:

- the persona gateway for the sub-site it belongs to;
- any secondary persona gateways the page serves;
- the other Diátaxis forms that serve the same use case or topic;
- prerequisites needed to follow the page;
- the docs home and navigation, so no page is an orphan;
- authoritative external sources for named technologies, standards, protocols, frameworks, platforms, services, and for claims that depend on them.

Every published page should be reachable from at least one persona gateway and the site navigation. Every content page must appear in at least one gateway or be explicitly classified as a non-Diátaxis artifact (for example, a legal notice, changelog, or generated reference leaf page covered by the generated-reference exception) with a navigation path.

Do not use links to avoid fixing the wrong form. A tutorial that needs a long explanation should link to an explanation page rather than explain inline; it should still include the minimum explanation the learner needs to finish the tasks. Move misplaced material, then link it.

## Paths in persona sub-sites

Persona sub-sites change relative paths. Use this table before writing or checking links.

| From                              | To                                              | Relative link                                   |
| --------------------------------- | ----------------------------------------------- | ----------------------------------------------- |
| `docs/<persona>/how-to/<page>.md` | Own persona gateway (`docs/<persona>/index.md`) | `../index.md`                                   |
| `docs/<persona>/how-to/<page>.md` | Tutorial in the same sub-site                   | `../tutorials/<slug>.md`                        |
| `docs/<persona>/how-to/<page>.md` | Reference in the same sub-site                  | `../reference/<slug>.md`                        |
| `docs/<persona>/how-to/<page>.md` | Explanation in the same sub-site                | `../explanation/<slug>.md`                      |
| `docs/<persona>/how-to/<page>.md` | Another persona's gateway                       | `../../<other-persona>/index.md`                |
| `docs/<persona>/how-to/<page>.md` | Page owned by another persona                   | `../../<other-persona>/<form>/<slug>.md`        |
| `docs/<persona>/index.md`         | Own page                                        | `tutorials/<slug>.md`, `how-to/<slug>.md`, etc. |
| `docs/<persona>/index.md`         | Another persona's gateway                       | `../<other-persona>/index.md`                   |
| `docs/<persona>/index.md`         | Page owned by another persona                   | `../<other-persona>/<form>/<slug>.md`           |
| `docs/index.md`                   | A persona gateway                               | `./<persona-slug>/index.md`                     |

Follow the project's actual path style (relative Markdown links, root-relative links, or reference-style links). Use relative links when the renderer supports them so forks and local previews work. Verify the docs framework's base path and trailing-slash behavior before finalizing.

**Astro Starlight adaptation:** Starlight does not rewrite relative `.md` links into routes; use site-absolute doc routes in page footers and gateway sections instead. Translate the logical paths above: `../index.md` from a persona form page becomes `/deployer/` for `deployer/index.md`; a sibling page becomes `/deployer/how-to/<slug>/`; another persona becomes `/other-persona/`. Include the configured base path if any. Keep the same relationship in `07-link-plan.md` and verify the rendered hrefs in the browser. See [starlight-and-preview.md](starlight-and-preview.md).

## Required link blocks

Use the repository's established footer or frontmatter convention. When no convention exists, add a compact, human-visible block at the bottom of every content page. For a page at `docs/deployer/how-to/deploy-with-helm.md`:

```markdown
**Who this is for:** [Deployer](../index.md) · [Platform operator](../../platform-operator/index.md)

**Prerequisites:** [Install the CLI](../tutorials/install-and-connect.md)

**Related**

- **Learn:** [Deploy your first service](../tutorials/deploy-your-first-service.md)
- **Do:** [Roll back a deployment](../how-to/roll-back-a-deployment.md)
- **Reference:** [Deployment configuration reference](../reference/deployment-config.md)
- **Understand:** [How deployments are rolled out](../explanation/deployment-lifecycle.md)
```

Rules:

- **Who this is for** is required. Link the owning persona's gateway first with `../index.md`; link every secondary persona gateway with `../../<other-persona>/index.md`. Do not list personas the page does not serve.
- **Prerequisites** is required when the page assumes setup, access, a version, or prior learning. Link the prerequisite page (same sub-site or another persona's sub-site) or external requirement. If the page has a "Before you start" section, the footer link can point to the same prerequisite page; do not duplicate long prerequisite instructions.
- **Related** is required when any other applicable form page exists. Use the form labels `Learn` (tutorial), `Do` (how-to), `Reference` (reference page), and `Understand` (explanation). Omit the current page's own form when there is no peer page.
- Do not include a page in its own Related list.
- Keep the block short. A page with ten unrelated links probably needs a gateway or index page, not a link dump.
- For a posts-and-pages framework that conditionally renders footers from frontmatter, generate the same links from metadata and keep the visible block as the fallback.

Optional frontmatter metadata, only when the static site generator supports custom fields, is:

```yaml
---
diataxis_form: how-to
personas: [deployer, platform-operator]
use_cases: [deploy-to-kubernetes]
topics: [deployment, kubernetes]
---
```

Use `diataxis_form` (not `diataxis`) and the same optional schema in [documentation-architecture.md](documentation-architecture.md). Persona gateway pages do not need `diataxis_form`; they may use `personas: [<persona-slug>]`. Do not introduce frontmatter that breaks a generator that does not support it. The human-visible block remains the portable contract.

## Persona gateway links

A persona gateway is the sub-site home and the primary navigation page for a persona. Frame it around the four needs—**Learn**, **Do**, **Reference**, and **Understand**—not around a use-case table. Use cases are internal planning tools in the content matrix; in the published gateway they disappear into the articles and the link text.

```markdown
# Deployer

You deploy and operate Larkspur in Kubernetes environments.

## Learn

- [Deploy your first Larkspur instance](tutorials/first-deployment.md) — Build a working instance and send a test event.

## Do

- [Upgrade Larkspur](how-to/upgrade-larkspur.md) — Upgrade a release without losing queued events.

## Reference

- [Helm values reference](reference/helm-values.md) — Configuration values, defaults, and constraints.

## Understand

- [Deployment and rollback model](explanation/deployment-model.md) — Why rollouts are reversible and where events wait.

## Related personas

- [Platform operator](../platform-operator/index.md) — handles monitoring and recovery after a deployment.
```

Rules:

- Open the gateway with a high-level `Overview` (2–4 short paragraphs or high-level points) that gives the persona a mental model of the system: responsibilities, main parts they touch, key boundary/concept, and links to core Understand pages. It is orientation, not a low-level fact dump; toolchain lists, config tables, endpoint rules, migration mechanics, and evidence/status metadata belong elsewhere (or not in published docs at all).
- Use the section headings `Learn` (tutorials), `Do` (how-to guides), `Reference` (reference pages), and `Understand` (explanation). These correspond to the four forms in the content matrix.
- Under each heading, list the pages of that form serving the persona. Include shared pages owned by another persona sub-site using a cross-persona link. Link text should name the outcome or article; an optional one-line description can explain why the reader would open it.
- Omit a section when the persona has no real pages for that need. Do not create empty headings, `—` rows, or placeholder pages; record the missing form as a gap in the content matrix and decisions instead.
- Do not publish a use-case matrix or a `Start here` list in addition to these sections. The four need sections are the gateway's primary framing; keep any lead-in to one or two sentences plus the Overview.
- Every content page linked from the gateway must list the gateway under **Who this is for**. The gateway must link every page serving the persona, including pages owned by other persona sub-sites (use cross-persona links).
- Keep the persona summary short and link to pages for details. The gateway is wayfinding plus high-level orientation, not a tutorial, reference, explanation, or checklist. See [formatting-and-structure.md](formatting-and-structure.md).
- Link related personas with a reason for the handoff when the relationship matters (for example, deployer ↔ platform operator).

## Shared pages and cross-persona links

- A shared page lives in one owning persona's sub-site. Other persona gateways link across rather than duplicating the page. Do not copy the full content into multiple sub-sites.
- A page serving two personas lists both gateways:

```markdown
**Who this is for:** [Application developer](../index.md) · [Platform operator](../../platform-operator/index.md)
```

- From a persona gateway, link a shared page in another sub-site with `../<other-persona>/<form>/<slug>.md` under the matching need heading:

```markdown
## Do

- [Rotate ingestion keys](../application-developer/how-to/rotate-ingestion-keys.md) — Replace an ingestion key while senders keep delivering events.

## Reference

- [CLI reference](../application-developer/reference/cli.md) — Inspect releases and manage keys from the command line.

## Understand

- [Key rotation and overlap](../application-developer/explanation/key-rotation.md) — Why two keys overlap during a rotation.
```

- Create a persona-specific variant only when examples, permissions, prerequisites, or sequence genuinely differ. Put the variant in that persona's sub-site and link the variants through their gateways.
- If a page moves between owning personas, redirect the old URL (or rewrite in place on redirectless platforms), update both gateways, update backlinks in every sub-site, and record the change in `07-link-plan.md`.

## Adjacent-form links

Use the compass to determine which form pages naturally connect. Required when the page exists:

| Current page form | Must link to                                                                                                | Why                                       |
| ----------------- | ----------------------------------------------------------------------------------------------------------- | ----------------------------------------- |
| Tutorial          | How-to guide for the real task; explanation for the concept; reference only when a step needs exact values  | Learning → doing and understanding        |
| How-to guide      | Reference for options and constraints; explanation for why; tutorial when the user lacks prerequisite skill | Doing → exact facts and deeper background |
| Reference         | How-to guides for real tasks; explanation for context                                                       | What → how and why                        |
| Explanation       | Tutorial/how-to for practice; reference for precise facts                                                   | Why → doing and looking up                |
| Persona gateway   | Every page serving the persona, grouped under Learn/Do/Reference/Understand, including cross-persona pages  | Wayfinding and high-level orientation     |

If an expected adjacent page does not exist, do not create a placeholder. Record the gap in `05-content-matrix.md`; add the link when the page exists.

Bidirectional consistency:

- Gateway → page is mandatory; page → gateway is mandatory.
- If page A says "Continue with page B" or "See page B for the task," page B should link back through its Related block or persona gateway when the reader benefit is mutual.
- Not every link must be reciprocal. A reference page can link to a how-to without the how-to linking back, as long as both link to the shared gateway and the how-to links to the reference. Record exceptions in `07-link-plan.md` if someone later audits them.

## External references

External links are expected coverage, not optional garnish. When documentation names a technology, framework, library, database, platform, protocol, standard, API, or external service, link it to the official documentation, specification, or source repository. If the docs say "we use these technologies," show readers where to read about them.

Common external-link targets:

- languages, runtimes, frameworks, libraries, and databases;
- deployment platforms, containers, infrastructure tools, and hosting services;
- protocols, standards, RFCs, and specifications;
- vendor APIs and external services the product integrates with;
- versioned release notes, migration guides, security advisories, and upstream repositories.

| Instead of                               | Write                                                                                     |
| ---------------------------------------- | ----------------------------------------------------------------------------------------- |
| "The service stores data in PostgreSQL." | "The service stores data in [PostgreSQL](https://www.postgresql.org/docs/)."              |
| "Agents run with DPoP-bound sessions."   | "Agents run with [DPoP](https://www.rfc-editor.org/rfc/rfc9449)-bound sessions."          |
| "Errors use RFC 9457 problem details."   | "Errors use [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) problem details."          |
| "Deploy with Helm on Kubernetes."        | "Deploy with [Helm](https://helm.sh/docs/) on [Kubernetes](https://kubernetes.io/docs/)." |

Rules:

- **Link named technologies.** On the first useful mention per page, link the name to official docs/specs; or put links in a compact table ("Technology | Version | Use | Docs") or a short "External references" section when a page names several. Do not repeat the same link in every paragraph.
- **Use official primary sources.** Prefer project docs, standards/RFCs, vendor docs, release notes, advisories, and source repositories. Avoid blogs, search results, redirects, aggregators, and tracking links.
- **Link the specific page.** Prefer the relevant guide/spec section over a bare home page, unless the home page is the intended destination.
- **Name the source in the link text.** Link the technology or standard name; never "here", "this", or "click here".
- **Verify and scope.** Fetch every URL you add; confirm it resolves to the intended content and supports the claim. State the version or scope for time-sensitive facts (for example, "as of v3.2"). Never invent URLs from memory.
- **Keep core instructions local.** State the required fact or step in the page and link out for depth or prerequisites. Do not outsource essential safety or setup steps to a volatile external page.
- **No stable public source? Say so.** For internal or proprietary tools, name the tool without a fake link and note that docs are internal; do not leave a misleading placeholder.
- **Plan and track.** Add an `external` row in `07-link-plan.md` for each named technology/standard and the pages where it is linked. Record verified URLs in `findings/` or the review.
- **Check coverage, not only validity.** Enumerate the technologies, frameworks, standards, and services the product uses from dependencies, config, code, and planning; verify each is linked where docs discuss it. Missing external links for a toolchain or architecture page are a review finding.
- Keep external links out of scratch-only notes. Put the authoritative URL in the page or `07-link-plan.md` before promotion.
- Check external links during review. Replace broken links or cite another authoritative source if the original disappeared.

See [verifying-technical-claims.md](verifying-technical-claims.md) for source precedence and verification steps.

## Generated reference exception

Generated API leaf pages are reference pages, but generators often cannot render a per-page persona footer. If the generator supports template hooks, add the footer links there. If it does not:

- Do not hand-edit generated output.
- Link every generated leaf page from a hand-written reference hub (`docs/<owning-persona>/reference/index.md`) or the owning persona gateway (`docs/<owning-persona>/index.md`), and list the generated pages under the gateway's `Reference` section or in a linked form index.
- Add cross-links to the generated reference from the relevant hand-written how-to guides and explanations.
- Record the exemption and the hub path in `06-decisions.md` and `07-link-plan.md`.
- In review, verify that every generated page is reachable from the hub or gateway and that the hub links to persona gateways and adjacent forms.

## Planning links in scratch

Before drafting, create `07-link-plan.md` from the content matrix. At minimum:

| ID  | Source page                                         | Target or relation                                      | Type          | Required | Bidirectional? | Owner  | Status  |
| --- | --------------------------------------------------- | ------------------------------------------------------- | ------------- | -------- | -------------- | ------ | ------- |
| L1  | `deployer/index.md`                                 | `deployer/how-to/upgrade-larkspur.md`                   | persona       | yes      | yes            | parent | planned |
| L2  | `deployer/how-to/upgrade-larkspur.md`               | `deployer/index.md`                                     | persona       | yes      | yes            | parent | planned |
| L3  | `deployer/how-to/upgrade-larkspur.md`               | `deployer/reference/helm-values.md`                     | adjacent      | yes      | no             | parent | planned |
| L4  | `platform-operator/index.md`                        | `application-developer/how-to/rotate-ingestion-keys.md` | cross-persona | yes      | yes            | parent | planned |
| L5  | `application-developer/explanation/key-rotation.md` | `https://www.rfc-editor.org/rfc/rfc9449`                | external      | yes      | no             | parent | planned |

Update the plan whenever a page is added, renamed, split, merged, moved between persona sub-sites, or dropped. When a target path changes during migration, update both the source and target rows and the redirect record.

## Auditing and fixing links

Run link checks after every authoring or migration wave, as a dedicated cross-link gate before review, and again before handoff:

1. **Run the project's link checker/build.** Fix broken internal links, anchors, images, and redirects. If no checker exists, use an independent subagent to scan every changed page and validate targets; report the check as unavailable in the run workspace.
2. **Check gateway coverage both ways.** For each persona gateway, confirm every linked page exists and lists the gateway in return. Confirm every page owned by the sub-site and every cross-persona page serving the persona is linked from the gateway.
3. **Find orphans.** Search the content tree for pages not linked from any gateway, form index, docs home, or navigation entry. Classify and route them or retire them with approval.
4. **Check adjacent forms.** For each changed use case, confirm the matrix's required forms are linked in the appropriate direction. Mark missing pages as gaps.
5. **Check reachability.** A reader should reach any page in a few sensible clicks from the docs home or persona gateway, without relying on search.
6. **Check cross-persona and external links.** Verify shared pages list all gateways, cross-persona relative paths resolve, and every new or changed external link is live and relevant. Compare the external-link map against pages that name technologies, frameworks, standards, or services; flag named technologies left unlinked and pages with no external references despite discussing an external stack.
7. **Check generated hubs.** Confirm generated reference pages are reachable through their hand-written hub or gateway, and that the exemption is recorded.
8. **Check for scratch leakage.** Search published docs for `<scratch-root>`, `diataxis/`, `drafts/`, `findings/`, placeholders, TODO markers, and machine-local paths.

Record unresolved issues in `08-review.md` with severity and owner. Blockers and highs must be fixed before handoff; waived issues need a recorded reason and user acceptance.
