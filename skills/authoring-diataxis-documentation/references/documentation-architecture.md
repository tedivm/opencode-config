# Documentation Architecture

Design the information architecture around user needs, not the org chart or the feature list. This file covers persona sub-sites, navigation, naming, URLs, metadata, generated content, archives, and incremental migration.

## Contents

- [Principles](#principles)
- [Persona sub-site model](#persona-sub-site-model)
- [Default greenfield layout](#default-greenfield-layout)
- [Shared content and cross-persona links](#shared-content-and-cross-persona-links)
- [Adapting to existing projects](#adapting-to-existing-projects)
- [Directory and page rules](#directory-and-page-rules)
- [Docs home as portal entry](#docs-home-as-portal-entry)
- [Navigation model](#navigation-model)
- [Naming and URLs](#naming-and-urls)
- [Frontmatter and metadata](#frontmatter-and-metadata)
- [Search and breadcrumbs](#search-and-breadcrumbs)
- [Cross-link blocks](#cross-link-blocks)
- [Visual assets](#visual-assets)
- [Generated reference and archives](#generated-reference-and-archives)
- [Redirectless platforms](#redirectless-platforms)
- [Migrating feature-first or form-first IA](#migrating-feature-first-or-form-first-ia)
- [Example target tree](#example-target-tree)

## Principles

- Organize first by **persona sub-site**, then by **Diátaxis form** inside each persona. This gives each audience a coherent, self-contained path through the documentation.
- Every content page has exactly one primary form, defined in [diataxis-model.md](diataxis-model.md).
- Each persona gateway is both the sub-site home and the role-based wayfinding layer; the form sections provide the need-based layer.
- Let structure emerge from real pages. Do not scaffold empty persona or form directories.
- Preserve existing URLs and conventions unless the user approves a change. Read the project's docs config before proposing a layout.
- Keep one canonical copy of shared content. Cross-persona links are cheaper and safer than duplicated pages.

## Persona sub-site model

A persona sub-site has this default shape:

```text
<docs-root>/<persona-slug>/
  index.md          # persona gateway and sub-site home
  tutorials/
  how-to/
  reference/
  explanation/
```

- `index.md` is the persona gateway. It explains who the sub-site serves, opens with a high-level `Overview` of the system from that persona's perspective (linking core Understand pages), and organizes the pages serving that persona under Learn, Do, Reference, and Understand. Use cases stay in planning records, not a published gateway table; low-level facts stay in Reference/Understand pages, not gateway bullets.
- Each form directory belongs to that persona's sub-site and contains only pages whose primary form matches it.
- A persona sub-site may contain only the forms that have real pages. A persona with one how-to guide has `index.md` and `how-to/`; do not create empty sibling directories.
- The docs home at `<docs-root>/index.md` routes readers to the persona sub-sites. It is not itself a persona gateway.
- A persona sub-site is not a separate deployment by default. It is a self-contained section with its own home, navigation branch, URLs, and form structure; the site may render it as a top-level navigation section, a tab, a dropdown, or a separate site when the framework supports that.

## Default greenfield layout

**Astro Starlight is the preferred framework for a new docs site.** In Starlight, `<docs-root>` is `src/content/docs/`, static assets live under `public/assets/`, and the sidebar is configured in `astro.config.mjs`. See [starlight-and-preview.md](starlight-and-preview.md) for the project layout, frontmatter, route-link, asset, Mermaid, and preview rules. Read `docs/` in the example below as `<docs-root>` (`src/content/docs/` in a Starlight site).

Use this layout when no established docs structure exists:

```text
docs/                         # or src/content/docs/ in Astro Starlight
  index.md
  deployer/
    index.md
    tutorials/
    how-to/
    reference/
    explanation/
  application-developer/
    index.md
    tutorials/
    how-to/
    reference/
    explanation/
  end-user/
    index.md
    how-to/
```

- `<docs-root>` is `src/content/docs/` for a Starlight site, `docs/` for a simple Markdown site, or the repository's existing docs content directory (`documentation/`, `website/docs/`, or the framework's convention) when one exists.
- Create a persona sub-site when that persona has at least one real page or a verified/assumed gateway with a documented use-case path.
- Create a form directory only when it contains at least one real page.

## Shared content and cross-persona links

Some pages serve more than one persona. Do not duplicate the full page in every sub-site by default.

- Choose one **owning persona** for the page, usually the primary persona whose workflow or examples drive the content, and place the canonical page in that persona's sub-site.
- Have other persona gateways link across to the canonical page under the matching need section:

```markdown
## Do

- [Rotate ingestion keys](../application-developer/how-to/rotate-ingestion-keys.md) — Replace an ingestion key while senders keep delivering events.

## Reference

- [CLI reference](../application-developer/reference/cli.md) — Inspect releases and manage keys from the command line.

## Understand

- [Key rotation and overlap](../application-developer/explanation/key-rotation.md) — Why two keys overlap during a rotation.
```

- A content page serving secondary personas lists their gateways under **Who this is for** using `../../<other-persona>/index.md`.
- Create a separate persona-specific variant only when the examples, permissions, environment, prerequisites, or sequence genuinely differ. Link variants to each other through their gateways or a note, and keep each variant in its own sub-site.
- Shared reference pages, especially generated API reference, usually belong to the developer/integrator persona sub-site and are linked from other gateways. Generated output may stay at a generator-mandated path if it cannot be configured; see [Generated reference and archives](#generated-reference-and-archives).

## Adapting to existing projects

- **Established framework:** Follow the framework's content directory, nav config, slug rules, and component conventions. Apply the persona sub-site model inside that root.
- **Existing form-first docs (`docs/tutorials/`, `docs/how-to/`, and so on):** Do not move everything at once. Map pages to an owning persona, create gateway homes, add cross-persona links first, and move each page to its persona sub-site only when redirects and inbound links are ready. Follow the base workflow with the [migrate-existing-docs.md](migrate-existing-docs.md) supplement.
- **Existing `docs/personas/` directory:** The gateway pages can become the persona sub-site homes, or new `docs/<persona-slug>/index.md` homes can link to them during a transition. Do not maintain two competing gateways for one persona; plan the move/redirect explicitly.
- **Small docs sets:** A project with a handful of pages may have two persona sub-sites with one or two pages each. Keep them flat inside the sub-site; avoid redundant index pages.
- **Multi-product sites:** Prefix the sub-site path with the product when products have distinct audiences or release cycles: `<docs-root>/<product>/<persona-slug>/`. If one persona uses several products as one workflow, keep one persona sub-site and link across product sections. Do not mix two products' pages in one form section without clear titles and breadcrumbs.
- **Monorepos:** Choose the authoritative docs root for user-facing documentation. Component-local READMEs remain development notes unless the ecosystem expects package docs there. If packages have genuinely separate docs sites, link them from the owning persona gateways instead of creating competing trees. Record the authoritative root and any secondary roots in `00-brief.md`.
- **Versioned docs:** Current-version sub-sites follow the standard layout. Place older versions in the framework's versioned directory or `docs/archive/<version>/`. Select versions through the framework's version control, not through duplicated live persona folders.
- **Localized docs:** Mirror the persona sub-site layout under the existing locale structure and keep slugs and structure aligned across languages. Do not rename slugs per locale unless the framework requires it.

## Directory and page rules

- **No empty directories.** Do not create locale-specific placeholder pages or "coming soon" stubs to populate a persona or form section.
- **Docs home:** `<docs-root>/index.md` or the framework home route is the portal entry. It explains what the product is in plain user-facing terms, presents core concepts and copies of key links, then persona cards/sections and orientation by need. It does not replace persona gateways. See [Docs home as portal entry](#docs-home-as-portal-entry).
- **Persona gateway home:** `<docs-root>/<persona-slug>/index.md` opens with a high-level `Overview` giving the persona a mental model of the system, then organizes that persona's pages under Learn, Do, Reference, and Understand. It is not a tutorial, reference, or explanation page, does not publish a use-case table, and does not dump toolchain lists, config tables, endpoint rules, or evidence/status metadata. See [formatting-and-structure.md](formatting-and-structure.md).
- **Form index pages:** Optional inside a persona sub-site when the sub-site has enough pages that navigation is not enough. Index pages summarize and route; they do not contain procedures or duplicated reference material.
- **One page per slug:** A content page has one primary form, one owning persona, and one canonical path. Split mixed pages rather than placing one page in two sub-sites.

## Docs home as portal entry

The docs home is an entryway, not a flat link list. A visitor may arrive from a shared link with no idea what the product is. Make the page rich enough that they can understand what the product is, recognize their role, see the main concepts, and jump to a real article without guessing. Load [voice-gateway.md](voice-gateway.md) for docs-home/gateway language.

- **Explain what the product is first.** Before the role directory, add a concise, plain-language section titled "What is `<product>`?" or similar. Answer in user-facing terms: what it is, who it is for, what people do with it, and why it exists. Avoid tech-stack descriptions, feature inventories, and marketing copy. A stranger should understand the product without reading developer docs.
- **Make the hero describe the product.** The splash hero/tagline should say what the product is or helps people do, not only "Find the right guide for your role."
- **Give the main concepts a small orientation.** Add a compact core-ideas table or short list (for example Organization, Channel, Agent, Loop) with plain-language definitions and links to deeper explanations. Where a simple flow clarifies how the product works, include one small user-facing diagram with a natural caption and accessible description in prose/markup—never a visible "Text equivalent" label. Keep this at orientation depth; detailed mechanics belong on Understand pages.
- **Start by role.** After the product orientation, give each persona a card or compact section with:
  - the persona name as a link to that persona's overview gateway (the role heading/card title itself must link to `/persona/` or the gateway route);
  - one or two sentences describing who the persona is (role, environment, goal, or constraint), not just a list of features;
  - two to four concrete example links to real articles they will use, with titles and short outcome notes (for example a first tutorial, a common task, and a reference or explanation).
- **Offer orientation by need.** A short "Learn / Do / Reference / Understand" section or links to representative pages helps readers choose the right kind of help. Keep it subordinate to the role entry, not a duplicate directory.
- **Keep the product section user-facing.** Do not explain the product through its language, framework, architecture, or deployment stack. Do not turn the docs home into marketing or a full explanation page; link to the gateway and Understand pages for depth.
- **Use the framework's richer layout.** In Astro Starlight, a splash home page with `CardGrid`/`Card` or `LinkCard` components works well; keep the description and example links in each card. In plain Markdown, use clear role headings and short link lists. See [starlight-and-preview.md](starlight-and-preview.md) and [templates.md](templates.md).
- **Give each persona a high-level orientation, not just links.** The role card/section and its gateway overview should describe the system from that persona's perspective and main boundary/concept, with links to core Understand pages. Keep toolchain/config/endpoint detail out of gateways.
- **Keep it reader-facing.** Do not expose internal authoring terms or file names (`index.md`, `docs/`, "sub-site", "use-case matrix", link-plan files) in the portal text, and do not publish evidence/status metadata (`Status: assumed`, research sources). Link to pages by their reader-facing titles and routes.
- **Keep it honest.** Do not advertise pages that do not exist; link only real articles and describe the persona from verified workspace evidence without publishing internal status labels.

## Navigation model

Order each persona sub-site's navigation by reader need, not alphabetically or by team:

1. Persona gateway / overview (`<persona-slug>/index.md`).
2. Tutorials.
3. How-to guides.
4. Reference.
5. Explanation.
6. Archive or legacy section, visually separated and excluded from primary navigation where the framework allows.

Top-level navigation exposes the docs home and the persona sub-sites. Use the framework's natural pattern: top-level sections, a persona selector, tabs, or cards on the docs home. Keep labels and order consistent across the docs home, sidebar, and breadcrumbs. Within a form, order pages by persona priority and frequency from [content-matrix.md](content-matrix.md), then alphabetically for ties.

If a persona sub-site is rendered as a separate site, the docs home must still link to it clearly and the sub-site must link back to the docs home and shared content. Do not hide a sub-site behind an unlabelled dropdown.

## Naming and URLs

- Use lowercase kebab-case for persona slugs and filenames with ASCII letters and digits.
- URL shape: `/<persona-slug>/<form>/<page-slug>/` (with the project's route prefix and trailing-slash convention).
- Name pages by the user's task or concept, not by code symbol or ticket number:
  - Tutorials: an achievable first task (`first-deployment.md`).
  - How-to guides: a `How to …` goal (`configure-sso.md`, `restore-from-backup.md`).
  - Reference: the subject described (`configuration-options.md`, `cli.md`, `api/`).
  - Explanations: the concept discussed (`architecture.md`, `security-model.md`).
- Omit the persona name from page slugs inside its own sub-site; the sub-site path carries it. Do not repeat the product name inside a single-product docs site.
- Omit dates and version numbers from live page slugs; use the framework's version directories for versioned copies.
- Treat published URLs as stable. Do not rename a page or move it between persona sub-sites without a redirect or approved URL-preservation plan.
- When a page changes form, move it to the new form directory inside the owning persona sub-site and redirect the old URL. When a page moves between persona owners, add a redirect from the old persona path and update every gateway and inbound link.

## Frontmatter and metadata

Metadata is optional and must not break the existing static site generator or lint rules.

- Preserve every existing frontmatter key and convention. Do not replace an established schema to impose Diátaxis metadata. Starlight requires a frontmatter `title` on every docs page and renders that title, so omit a duplicate body H1; see [starlight-and-preview.md](starlight-and-preview.md).
- If the framework supports custom fields and the project lacks a contract, use only these optional keys where the site can render or validate them: `title`, `description`, `diataxis_form` (`tutorial`, `how-to`, `reference`, `explanation`), `personas` (slug list), `use_cases` (stable IDs or slugs), and `topics` (slug list).
- Keep form and persona metadata accurate when present. Never let frontmatter contradict the page's location and form.
- Do not add metadata keys the site does not render or validate. Do not encode internal planning notes, draft status, or scratch paths in published frontmatter.
- See [cross-linking.md](cross-linking.md) for the matching metadata example and [templates.md](templates.md) for page headers.

## Search and breadcrumbs

- Give every page a specific `title` and a one-sentence `description` that name the task or subject and the product.
- Include the persona and form in breadcrumbs: Home / Deployer / How-to guides / Upgrade Larkspur. Use the same labels as navigation.
- Ensure site search covers every persona sub-site and can be filtered or grouped by persona where the framework supports it.
- Exclude archive and scratch content from search where the framework supports it. Never index persona gateway status notes or internal planning references.

## Cross-link blocks

Every content page ends with a compact, human-visible block (or the project's established equivalent):

```markdown
**Who this is for:** [Deployer](../index.md)

**Prerequisites:** [Required page title](../tutorials/<slug>.md)

**Related**

- **Learn:** [Tutorial title](../tutorials/<slug>.md)
- **Do:** [How-to guide title](../how-to/<slug>.md)
- **Reference:** [Reference title](../reference/<slug>.md)
- **Understand:** [Explanation title](../explanation/<slug>.md)
```

Use the correct relative paths for the page's location:

- From `docs/<persona>/how-to/<page>.md`, the own gateway is `../index.md`, sibling forms are `../tutorials/...`, `../reference/...`, `../explanation/...`, and another persona's gateway is `../../<other-persona>/index.md`.
- From `docs/<persona>/index.md`, its pages are `tutorials/...`, `how-to/...`, `reference/...`, `explanation/...`, and another persona's gateway is `../<other-persona>/index.md`.

Include only applicable links to real pages. Link to persona gateways, prerequisites, and adjacent forms for the same use case. Use descriptive link text; never use "click here" or raw URLs. When the page names external technologies, standards, protocols, frameworks, or services, link them to official docs/specs/repo in the body or a short External references section; external linking is expected coverage. Follow the full contract in [cross-linking.md](cross-linking.md).

**Framework link style:** in Astro Starlight, translate those logical links to site-absolute doc routes (`/deployer/how-to/upgrade-larkspur/`) because Starlight does not rewrite relative `.md` links. Use the route for the `index.md` gateway (`/deployer/`). The persona/matrix/link-plan relationships stay the same; only the rendered href style changes.

## Visual assets

- Keep Mermaid diagrams inline in the page source where they are authored; they are text, reviewable in git, and need no separate asset file. In Starlight, verify the Mermaid rendering choice described in [starlight-and-preview.md](starlight-and-preview.md).
- Store shared custom SVGs and screenshots under the docs assets convention. In a greenfield Starlight tree, use `public/assets/diagrams/<topic>.svg` and `public/assets/screenshots/<topic>-<view>.png` (or `src/assets/` with relative links if using processed images); in a plain Markdown tree use `docs/assets/...`. Keep editable SVG sources beside them under `.../diagrams/src/` when future edits are expected. Use the framework's static/image directory if one already exists.
- Store temporary visuals under a clear temp path with a visible label, for example `docs/assets/diagrams/temp-<topic>.svg` or `docs/assets/screenshots/temp/<request-id>-<topic>.svg`.
- Keep screenshot requests in `<run-workspace>/findings/screenshot-requests.md`; they are internal planning artifacts, not published docs. If the project keeps a persistent visual-request location, copy outstanding requests there and record the location in `09-report.md`.
- Shared visuals have one canonical asset; link or embed it from other persona pages rather than copying it. Follow [visuals-and-diagrams.md](visuals-and-diagrams.md).

## Generated reference and archives

- **Generated API reference:** Prefer placing generated output under the owning persona's sub-site, typically `docs/application-developer/reference/` or `docs/application-developer/reference/api/`, using the generator's conventional subdirectory or route. If the generator mandates a fixed top-level path, keep the generator path and link it from the owning sub-site; do not hand-edit generated files. Adjust generator config or source comments instead.
- **Generated leaf pages:** A generated leaf page may be exempt from the manual footer only when the generator provides no template hook. Link every generated page from a hand-written reference hub or persona gateway, and record the exemption in `06-decisions.md` and `07-link-plan.md`.
- **Hand-written material:** Add short hand-written reference hubs or explanation pages for concepts that link into generated entries, and link from how-to guides to the exact generated page. Keep generated and hand-written facts consistent.
- **Archive and legacy docs:** Put superseded pages under `docs/archive/` or the framework's legacy mechanism. Add a banner stating that the page is unsupported or historical, link to the replacement, and remove the page from primary navigation and search where possible. Keep archive pages out of live persona sub-sites so matrix checks do not treat them as current coverage.

## Redirectless platforms

If the docs platform has no redirect mechanism, keep the existing URL and rewrite the page in place rather than physically moving it. Only with explicit user approval may a retired URL become a minimal stub with a link to the canonical page, canonical metadata, `noindex` where supported, and exclusion from navigation. Never duplicate full content at two URLs. Record the decision in `06-decisions.md`.

## Migrating feature-first or form-first IA

Do not perform a big-bang rewrite. Migrate incrementally:

1. Inventory existing paths, URLs, and inbound links.
2. Establish personas and create persona gateway homes using existing content without moving files. Gateways may temporarily link to legacy paths.
3. Classify the most important pages and rewrite or split them one vertical slice at a time, keeping current paths until each slice is ready.
4. Move a page to its persona sub-site form directory only when the content is ready, then add redirects or use the redirectless policy and update navigation, gateways, and cross-links in the same change.
5. Retire a legacy section once empty, after confirming redirects and inbound links.

Follow the 10 phases in [generate-from-scratch.md](generate-from-scratch.md) with the [migrate-existing-docs.md](migrate-existing-docs.md) supplement, and use [content-matrix.md](content-matrix.md) for coverage tracking.

## Example target tree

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
    how-to/
      roll-back-a-release.md
    reference/
      cli.md
    explanation/
      delivery-guarantees.md
  application-developer/
    index.md
    tutorials/
      build-your-first-integration.md
    how-to/
      rotate-ingestion-keys.md
    reference/
      api/
        rest-endpoints.md
    explanation/
      key-rotation.md
  end-user/
    index.md
    how-to/
      filter-events.md
```

Navigation for this tree: Home → persona directory (Deployer, Platform operator, Application developer, End user) → within each sub-site: Overview → Tutorials → How-to guides → Reference → Explanation. The docs home links to all four persona gateways; each sub-site links back to the docs home and its shared pages. Archive pages, if added, live in `docs/archive/` and appear only in a separate navigation group.
