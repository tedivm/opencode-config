# Visuals, Diagrams, and Screenshots

## Contents

- [Why visuals](#why-visuals)
- [Choose the medium](#choose-the-medium)
- [Mermaid diagrams](#mermaid-diagrams)
- [Captions and accessible descriptions](#captions-and-accessible-descriptions)
- [Custom SVG](#custom-svg)
- [Screenshots](#screenshots)
- [Screenshot request list](#screenshot-request-list)
- [When a screenshot is not ready](#when-a-screenshot-is-not-ready)
- [Placement, naming, and sharing](#placement-naming-and-sharing)
- [Verification and accessibility](#verification-and-accessibility)
- [Visual checklist](#visual-checklist)

## Why visuals

Diagrams, illustrations, and screenshots can make relationships, state, sequence, and UI paths much easier to understand than prose or tables alone. Use them deliberately, not decoratively.

- A visual should answer a specific reader question: what connects to what, what happens first, where the user clicks, which state changes, or what the screen should look like.
- Keep text as the source of truth. A reader who cannot see the visual must still be able to understand and complete the task from the prose, code blocks, captions, and accessible descriptions.
- **Use the usefulness test in both directions.** Add a Mermaid/SVG diagram when relationships, state, sequence, boundaries, or ownership are genuinely easier to understand visually than as steps or prose—do not omit one when a reader would otherwise have to hold a non-trivial graph in their head. Skip the diagram when a simple linear sequence, short table, or few sentences already make the point; do not add one just because material has a flow. Missing a useful diagram and adding a redundant one are both review findings.
- **Avoid visual clutter.** Use one strong visual per reader question; do not repeat the same diagram on several pages (link the canonical one), duplicate an adjacent table or step list, or add decoration with no informational job.
- Every visual must be accurate for the documented version or state. Verify it against OpenSpec and the underlying code/tests or the live UI, and update it when behavior changes.
- This guide covers visual media; tables, comparisons, callouts, and code layouts live in [formatting-and-structure.md](formatting-and-structure.md). Use them together: a diagram explains the flow, a table states the options, short prose explains the tradeoff.

## Choose the medium

| Medium         | Use when                                                                                                                        | Prefer / avoid                                                                                                                          |
| -------------- | ------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| **Mermaid**    | Relationships, flows, sequences, state machines, decision trees, ER/class diagrams, deployment topology, architecture overviews | Default for conceptual and structural diagrams; lives as reviewable text in git; avoid diagrams too dense to read on a laptop or mobile |
| **Custom SVG** | Precise layout, branded or polished visuals, wireframes, annotated UI layouts, or a diagram Mermaid cannot express              | Use when visual design or exact geometry matters; keep editable source and accessible SVG markup; do not fake a product screenshot      |
| **Screenshot** | The reader needs to see the real UI's layout, controls, visual state, or output                                                 | Only when actual appearance matters; never for code/terminal output (use code blocks), decoration, or information already clear in text |
| **No visual**  | Steps, prose, or a table already make the relationship clear                                                                    | Do not add a diagram just to fill space, repeat surrounding text, or mirror an adjacent step list                                       |

A useful decision order:

1. Would the reader otherwise have to hold a multi-step, branching, stateful, or ownership relationship in their head? Use a **Mermaid diagram**—do not skip it just because the page is technically writable in prose.
2. Is the point about exact layout, annotated geometry, or visual identity that Mermaid cannot express? Use a **custom SVG**.
3. Does the reader need to recognize the actual product UI or confirm what they should see on screen? Use a **screenshot**, requested through the screenshot list if you cannot capture it yourself.
4. Is the material a simple linear sequence or already clear from steps/table/prose? Skip the visual; do not add a redundant diagram.
5. Otherwise explain in prose, a table, or a code block.

## Mermaid diagrams

Mermaid is the default diagram medium because its source is plain text, reviewable in diffs, and stored beside the docs.

### When to use which Mermaid diagram

| Need                                     | Mermaid type         | Example use                                                  |
| ---------------------------------------- | -------------------- | ------------------------------------------------------------ |
| Process, branching, decision, boundaries | `flowchart`          | How a deployment moves from build to healthy rollout         |
| Ordered interactions between actors      | `sequenceDiagram`    | A request passing through gateway, auth service, and backend |
| Lifecycle or transitions                 | `stateDiagram-v2`    | Job states from queued to complete or failed                 |
| Data relationships                       | `erDiagram`          | Configuration entities and their ownership                   |
| Code/type relationships                  | `classDiagram`       | Public interfaces and extension points                       |
| Timeline or release phases               | `timeline` / `gantt` | Migration stages or delivery phases                          |

Use a diagram type the repository's renderer supports. Do not add a Mermaid plugin or dependency without approval.

### Mermaid rules

- Keep the source in a fenced `mermaid` block in the page (or the repository's established diagram source location). Do not paste rendered SVG as a substitute for the source. In Astro Starlight, a `mermaid` fence renders as a code block by default; use a configured Mermaid integration or local Mermaid script with `<pre class="mermaid">` content per [starlight-and-preview.md](starlight-and-preview.md), and verify the result in the browser.
- Keep one message per diagram. Split diagrams that exceed a readable size (roughly 15 nodes or multiple unrelated flows) or that need scrolling to understand.
- Use the product's exact terminology, labels, and casing. Label edges with the action or condition, not just an arrow.
- Make flow direction obvious; keep layout direction consistent within a docs set. Avoid color-only meaning; use labels and line styles as well.
- Keep labels short; put explanation in the caption or surrounding prose, not in dense node paragraphs.
- Prefer the docs theme's styling. If you add classes or theme variables, confirm readability in light and dark themes and on narrow screens.
- Validate rendering with the repository's docs build or Mermaid tooling. If no tooling exists, validate syntax with an available renderer and record the check; do not install packages unasked.
- Give each diagram a natural caption and ensure its meaning is also carried by nearby prose and/or semantic markup—not by a visible "Text equivalent" label. See [Captions and accessible descriptions](#captions-and-accessible-descriptions).
- Do not use Mermaid for pixel-accurate UI layouts or fake screenshots; use a custom SVG or a real screenshot.

Example:

````markdown
The rollback controller stops new delivery before it swaps the active version, so events received during the switch are queued for replay.

```mermaid
flowchart LR
    A[Stop new delivery] --> B[Switch active version]
    B --> C[Verify health]
    C -->|Healthy| D[Resume delivery]
    C -->|Unhealthy| E[Restore previous version]
```

_Rollback flow. If health checks fail after the switch, the controller restores the previous version before resuming delivery._
````

## Captions and accessible descriptions

Accessibility is part of the document, not a visible badge. Do not label prose "Text equivalent", "Accessibility description", or similar compliance tags.

- Use a normal caption below the figure or diagram when it helps: state what the visual shows and what to notice. Plain captions, `<figcaption>`, or the framework's caption component are fine.
- Before or after the visual, write prose that carries the relationships in ordinary language. For a simple diagram, one concise sentence may suffice; for a complex one, explain the key relationships and consequences rather than transcribing every node and arrow.
- Associate the description semantically where the framework supports it: `<figure>` with `<figcaption>`/`aria-describedby`, image alt text, or SVG `<title>`/`<desc>`. For Mermaid rendered by a Markdown fence, use the surrounding prose/caption as the accessible explanation and add a semantic wrapper when the site supports one.
- Do not duplicate the same explanation in a caption, a separate labeled paragraph, and surrounding prose. One natural caption plus prose/accessible description is enough.
- Essential instructions must not live only in the visual; code, steps, and warnings belong in text.
- Keep descriptions accurate and product-specific, and update them with the diagram. If a reader cannot understand the relationship from the text/caption/accessible description, improve that content rather than adding a labeled transcript.

## Custom SVG

Use a custom SVG when Mermaid cannot express the visual clearly or the docs need a designed, annotated figure.

- Keep SVG files under the project's assets convention. In a greenfield Starlight site, use `public/assets/diagrams/<topic>.svg` (served at `/assets/diagrams/<topic>.svg`) or `src/assets/` with relative links for processed images. In a plain Markdown tree, use `docs/assets/diagrams/<topic>.svg`. Use the framework's per-persona asset directory if the site scopes assets by section.
- Keep editable source files (`.drawio`, `.excalidraw`, `.fig`, or hand-authored `.svg`) beside the published SVG when future edits are expected, typically `docs/assets/diagrams/src/`.
- Prefer semantic SVG text over text converted to outlines so labels remain searchable and localizable.
- For a standalone SVG referenced as an image, include `<title>` and `<desc>` and a meaningful `viewBox`. For inline SVG, add `role="img"` and `aria-labelledby` pointing to unique title/description IDs. Use `alt` on the Markdown image as well.
- Do not embed scripts, remote resources, tracking, foreignObject HTML, or external fonts that the site cannot load. Sanitize exported SVGs and check them in the docs build.
- **Treat dark mode as an accessibility requirement.** Make every custom SVG legible in both light and dark themes; do not assume a white card or dark text is acceptable in dark mode.
  - **Transparent background where it makes sense.** For line, node, and label diagrams, omit a full-canvas background so the SVG sits on either page background. Add a background panel only when the figure needs a specific field or must cover busy content; if a panel is required, give each theme an appropriate panel color.
  - **Check contrast in both themes.** Verify text, strokes, arrowheads, and filled shapes against the actual page background in light and dark mode. Use the project's contrast standard (at least 4.5:1 for normal text and 3:1 for large text/graphics unless the project sets a stricter bar). Never rely on color alone to carry meaning.
  - **Pick an adaptation strategy:**
    1. **Inline SVG with theme tokens:** use `currentColor` or the site's CSS custom properties so the SVG inherits theme colors. This is the most seamless option when the docs framework supports inline SVG.
    2. **One transparent SVG that works on both:** use a palette and typography with sufficient contrast on both themes. Simple line/box diagrams often work this way; verify rather than assume.
    3. **Two variants:** ship `<topic>-light.svg` and `<topic>-dark.svg` and select the right one from the site theme. Use the framework's theme-aware component/CSS selector when available. In Astro Starlight, the site sets `data-theme` on the `<html>` element; `<picture media="(prefers-color-scheme: dark)">` only follows the OS preference and may not match the site theme toggle, so verify the actual toggle. Keep both files updated together, give them the same alt text/caption, and hide the inactive variant with `display: none` so assistive technology does not announce both.
  - **Asset naming:** use consistent `-light` and `-dark` suffixes when using two variants, and keep editable source files for both.
- Match the docs typography and palette where practical; test light/dark themes, high-DPI scaling, and narrow widths. Do not rely on color alone to carry meaning.
- Label every important region, arrow, and control. Use a natural caption and semantic description (`<title>`/`<desc>`, alt text, or nearby prose) that conveys the relationships without a visible "Text equivalent" label.
- Never use an SVG to imitate a real product screenshot. A wireframe or schematic must look clearly schematic or be labeled as a temporary placeholder.

## Screenshots

Screenshots are high-value and high-maintenance. Use them when the reader must recognize a real screen, control, or visual state.

### Good screenshot use

- A how-to step where the control location or resulting screen is the point.
- A UI state that is easier to show than to describe (empty state, warning banner, multi-column layout).
- A before/after visual when the UI changed.

### Avoid screenshots for

- Commands, logs, terminal output, code, or API payloads — use text code blocks.
- Information already stated clearly in prose, a table, or a diagram.
- Decorative hero images or marketing screenshots.
- Screenshots containing real credentials, personal data, customer data, internal hostnames, or secrets.
- Screenshots of an unreleased or unverified UI that could mislead readers.

### Screenshot standards

- Capture the current supported version and theme, with synthetic or approved data. Redact sensitive values before capture where possible; never rely on blurring alone.
- Use consistent viewport width, zoom, locale, and theme across a docs set. Crop to the relevant region; include browser chrome only when the URL or browser state matters.
- Keep annotations minimal, high-contrast, and explained in the caption or surrounding text. Do not put essential instructions only inside the image.
- Use stable filenames such as `public/assets/screenshots/<topic>-<view>.png` in Starlight or `docs/assets/screenshots/<topic>-<view>.png` in a plain tree (or the framework's convention); keep original captures if the project tracks them.
- Provide descriptive alt text that states the purpose, not "screenshot of settings". Add a caption that tells the reader what to notice.
- Optimize image size without making UI text unreadable. Use PNG or WebP per project convention; avoid huge uncompressed files.
- Recheck every screenshot affected by a UI change. If you cannot recapture it, mark it stale or replace it with a clearly labeled temporary visual or commented request and add it to the screenshot request list.

## Screenshot request list

When documentation needs UI screenshots that you cannot capture yourself (no running UI, no credentials, or the developer owns the environment), create or update the request list at:

```text
<run-workspace>/findings/screenshot-requests.md
```

Create it for any task that adds or changes UI documentation, even if the final status is "none needed". Include only requests the developer can act on. Do not publish this file as a documentation page. If the project keeps a persistent docs planning location, copy the outstanding requests there when the run ends and record the destination in `09-report.md`; otherwise report the workspace path and include the outstanding list in the final handoff.

### Request-list template

```markdown
# Screenshot Requests — <task> — <run-id>

| ID     | Target page and location                           | Screen / route                            | Role and account state                                 | Data / state to show                           | Viewport, theme, locale    | Crop / annotations                         | Redaction / privacy                          | Target filename                                        | Alt-text intent                                                   | Priority | Status    | Notes                 |
| ------ | -------------------------------------------------- | ----------------------------------------- | ------------------------------------------------------ | ---------------------------------------------- | -------------------------- | ------------------------------------------ | -------------------------------------------- | ------------------------------------------------------ | ----------------------------------------------------------------- | -------- | --------- | --------------------- |
| SR-001 | `docs/deployer/how-to/upgrade-larkspur.md`, step 3 | Cluster overview page at `/clusters/demo` | Workspace admin; demo workspace with one outdated node | One node showing update available, one current | 1440px, light theme, en-US | Crop to status table; arrow on **Upgrade** | Replace workspace name with `demo-workspace` | `docs/assets/screenshots/upgrade-cluster-overview.png` | Cluster overview showing the Upgrade action for one outdated node | P0       | requested | Needed before release |
```

Status vocabulary:

- `requested` — described to the developer, not yet supplied.
- `provided` — developer supplied the file or link but it is not placed/reviewed yet.
- `placed` — integrated into the docs, alt text/caption added, verified, and reviewed.
- `declined` — developer or owner says it will not be supplied; document the fallback.
- `not-needed` — the need disappeared or was solved by another medium.

Keep instructions exact: page/step, route or screen, role/permissions, fixture data, theme/viewport, what to crop or annotate, what to redact, target filename, and what the alt text should convey. One request per image. Update statuses during integration and carry outstanding requests into `09-report.md`.

## When a screenshot is not ready

Choose one of these interim options. Never publish a fake screenshot that could be mistaken for the real product.

### Option A: commented request (default)

Keep the page accurate in text and leave a hidden HTML comment at the intended insertion point:

```markdown
<!-- SCREENSHOT REQUEST SR-001: cluster overview with one outdated node; see findings/screenshot-requests.md -->
```

Add a visible text or caption fallback if the reader would otherwise miss the visual. Do not leave broken image links or an empty figure. Comments are not visible in rendered docs, so never put required instructions only in a comment.

### Option B: useful temporary visual

Use a temporary visual when the page is materially weaker without one before the screenshot arrives:

- Create a genuinely useful **Mermaid diagram**, **SVG wireframe**, or **placeholder card** that explains the flow, layout, or state. A wireframe should show labeled controls and be obviously schematic.
- If an image-generation tool is used, limit it to clearly stylized diagrams/illustrations or placeholder cards—never a realistic synthetic screenshot of the product UI.
- Mark it visibly and in the alt text: `Temporary — screenshot pending (SR-001)`.
- Store a published temporary visual under an assets path with a `temp-` prefix (for example `docs/assets/diagrams/temp-upgrade-flow.svg` or `docs/assets/screenshots/temp/sr-001-upgrade.svg`). If the user has not approved publishing a temporary visual, keep it in the run workspace and use Option A instead.
- Record the request ID and temp filename in `findings/screenshot-requests.md`.
- When the real screenshot arrives, verify it, add alt text/caption, replace the temporary visual, update the request status, and remove the temp file as part of the same change.

## Placement, naming, and sharing

- Put Mermaid diagrams inline in the page that needs them; do not create a separate diagram page unless the diagram is itself a reference or explanation topic.
- Place screenshots near the step or explanation they support. Prefer one screenshot per step or meaningful state.
- Use descriptive alt text and a caption. Do not repeat the caption verbatim as alt text; alt text communicates purpose, the caption explains what to notice.
- Link to a larger version of a dense image if the docs framework supports lightbox or image links.
- Keep shared diagrams and screenshots in one canonical location (usually the owning persona sub-site or shared `docs/assets/`); other persona pages link to that asset instead of copying it.
- Do not link to scratch images. Promote visuals into docs assets before publishing.

## Verification and accessibility

- **Diagrams:** verify nodes, edges, labels, and sequences against OpenSpec, code/tests, or observed behavior. Check the render at desktop and mobile widths. Confirm natural caption/prose or semantic accessible description and contrast; reject visible "Text equivalent" labels.
- **Screenshots:** verify the screen matches the current UI and supported version. Check for secrets/PII, legibility, alt text, caption, file size, and broken links. Test in the docs theme if screenshots are framed by components.
- **Color and themes:** never rely on color alone; add text labels, patterns, or line styles. Check custom SVGs in both light and dark themes, including transparent backgrounds and both variants when paired; verify the actual theme toggle, not only the OS preference.
- **Text fallback:** essential information must remain available when images fail to load or a reader uses a screen reader.
- **Localization:** avoid baking critical instruction text into images. Keep captions and surrounding text translatable; prefer diagram labels matching the product vocabulary.
- **No fabrication:** no synthetic screenshot, no placeholder labeled as final, no diagram that implies behavior the product does not have.

## Visual checklist

- [ ] The visual answers a specific reader question and earns its place; useful diagrams for non-obvious flow/state/boundaries/relationships are present, and redundant diagrams that merely repeat steps/table/prose are absent.
- [ ] The medium is appropriate: Mermaid for maintainable diagrams, custom SVG for precise layout/design, screenshot for actual UI appearance.
- [ ] The diagram, SVG, or screenshot is verified against the product and documented version.
- [ ] Natural captions, labels, and accessible descriptions (prose or semantic markup) convey the meaning; no visible "Text equivalent" labels or performative compliance tags.
- [ ] No secrets, personal data, customer data, or misleading/fake screenshots are present.
- [ ] Mermaid/SVG renders in the project's docs tooling and remains legible in both light and dark themes; custom SVGs use transparent backgrounds where appropriate or paired light/dark variants, with verified contrast and only one active image announced.
- [ ] The asset is stored in the docs assets location, not scratch; updated visuals replace stale ones.
- [ ] `findings/screenshot-requests.md` has every missing/stale screenshot with exact instructions and status.
- [ ] Any temporary visual is visibly labeled `Temporary — screenshot pending (<ID>)` and has a replacement path.
- [ ] Visuals and request statuses are reported in `08-review.md` and `09-report.md`.
