# Astro Starlight and Local Preview

## Contents

- [Why Starlight](#why-starlight)
- [Greenfield Starlight layout](#greenfield-starlight-layout)
- [Starlight authoring rules](#starlight-authoring-rules)
- [Rich portal home page](#rich-portal-home-page)
- [Launching a preview](#launching-a-preview)
- [Preview script usage](#preview-script-usage)
- [Framework detection and ports](#framework-detection-and-ports)
- [Troubleshooting](#troubleshooting)
- [Checklist](#checklist)

## Why Starlight

**Astro Starlight is the preferred documentation framework for a new docs site.** It is a maintained docs theme built on Astro with navigation, sidebar groups, search, dark mode, accessibility, and code rendering out of the box. It replaces older static docs generators such as MkDocs for greenfield work.

- **Greenfield project:** use Starlight unless the user or host environment requires another framework.
- **Existing project:** keep the established docs framework and conventions. Do not migrate frameworks as a side effect of a documentation content task; propose a framework migration separately.
- **No framework and no approval to scaffold:** write plain Markdown with relative links and ask before adding a site toolchain or installing packages.

Official references: [Starlight documentation](https://starlight.astro.build/), [Manual setup](https://starlight.astro.build/manual-setup/), [Sidebar](https://starlight.astro.build/guides/sidebar/).

## Greenfield Starlight layout

A Starlight project keeps docs content under `src/content/docs/`, so that directory is `<docs-root>` for the persona sub-site model:

```text
site/                          # Astro project root (repo root or docs/site/)
├── astro.config.mjs           # Starlight integration, sidebar, title
├── package.json
├── public/
│   └── assets/
│       ├── diagrams/          # static SVGs available at /assets/diagrams/...
│       └── screenshots/       # served at /assets/screenshots/...
├── src/
│   ├── assets/                # optional bundled images
│   ├── content.config.ts      # docsLoader + docsSchema
│   ├── content/docs/          # docs root
│   │   ├── index.md           # docs home: persona sub-site directory
│   │   └── <persona-slug>/
│   │       ├── index.md       # persona gateway / sub-site home
│   │       ├── tutorials/
│   │       ├── how-to/
│   │       ├── reference/
│   │       └── explanation/
│   └── styles/custom.css      # optional
└── tsconfig.json
```

- The persona sub-site structure is unchanged; only `<docs-root>` moves to `src/content/docs/`.
- `src/content.config.ts` must declare the Starlight docs collection:

```ts
import { defineCollection } from "astro:content";
import { docsLoader } from "@astrojs/starlight/loaders";
import { docsSchema } from "@astrojs/starlight/schema";

export const collections = {
  docs: defineCollection({ loader: docsLoader(), schema: docsSchema() }),
};
```

- Configure the site and sidebar in `astro.config.mjs` with `starlight({ ... })` from `@astrojs/starlight`. Use groups for personas and nested groups/autogenerate entries for the four forms so the structure is visible in navigation:

```js
import { defineConfig } from "astro/config";
import starlight from "@astrojs/starlight";

export default defineConfig({
  integrations: [
    starlight({
      title: "Product Docs",
      sidebar: [
        { label: "Home", link: "/" },
        {
          label: "Deployer",
          items: [
            { label: "Overview", link: "/deployer/" },
            {
              label: "How-to guides",
              items: [{ autogenerate: { directory: "deployer/how-to" } }],
            },
            {
              label: "Reference",
              items: [{ autogenerate: { directory: "deployer/reference" } }],
            },
          ],
        },
      ],
    }),
  ],
});
```

- Add only the form groups that contain real pages. Do not create empty directories or placeholder groups.
- Use the current Starlight/Astro versions in `package.json`; do not guess versions. Install dependencies only with user approval, using the project's package manager.

## Starlight authoring rules

- **Frontmatter title is required.** Every Starlight docs page needs frontmatter such as `---\ntitle: How to upgrade Larkspur\n---`. Starlight renders the page title from frontmatter; do not add a duplicate Markdown H1 in the body. This is a framework adaptation of the generic page templates.
- **Internal links use Starlight doc routes, not `.md` paths.** For a page at `src/content/docs/deployer/how-to/upgrade-larkspur.md`, the route is `/deployer/how-to/upgrade-larkspur/`. An `index.md` at `src/content/docs/deployer/index.md` is `/deployer/`; the docs home is `/`. Starlight does not rewrite relative `../index.md` Markdown links into routes—they remain `.md` hrefs and break in navigation. Translate the logical persona/footer link relationships into site-absolute doc routes. Include any configured `base` path.
- **Sidebar groups mirror the persona sub-sites and forms.** Configure persona groups in `astro.config.mjs`; keep the docs home and each persona gateway reachable.
- **Assets:** use `public/assets/...` with absolute URLs (for example `/assets/diagrams/deployment-topology-light.svg`) for plain static files, or `src/assets/...` with relative Markdown paths for Astro-processed images. Choose the project convention and keep it consistent. For custom SVGs, prefer transparent backgrounds or paired `-light`/`-dark` variants switched from Starlight's `data-theme` attribute; remember that `<picture media="(prefers-color-scheme: dark)">` follows the OS setting, not necessarily the Starlight theme toggle. See [visuals-and-diagrams.md](visuals-and-diagrams.md).
- **Mermaid:** Starlight's Expressive Code package renders a ` ```mermaid ` fence as a syntax-highlighted code block, not a diagram, by default. Either add a supported Mermaid integration (only with approval and current compatible versions) or include a local Mermaid script and author diagrams as `<pre class="mermaid">...</pre>` blocks. Verify the rendered page; do not assume the fence renders itself.
- **Screenshot requests:** with `public/assets/screenshots/`, target filename paths are `public/assets/screenshots/<name>.png` in `findings/screenshot-requests.md` and are served at `/assets/screenshots/<name>.png`.
- **URLs and redirects:** keep persona sub-site paths stable. Use Starlight/Astro's redirect support or a host redirect mechanism when a page moves; on platforms without redirects, rewrite in place as the base workflow requires.
- **Search and pagefind:** Starlight indexes the docs tree automatically at build time; no extra search setup is needed for a basic site.

## Rich portal home page

Starlight's splash template and card components make a richer documentation entryway than a flat link list.

- Use `index.mdx` with `template: splash` and a `hero` (`title`, `tagline`, optional actions). The tagline should say what the product is, not only how to navigate the docs.
- Before the role directory, add a plain-language **"What is `<product>`?"** section: what it is, who it is for, what people do with it, and why it exists. Do not open with role cards alone; a visitor from a shared link needs to learn what the product is. Avoid tech-stack language and marketing copy.
- Add a compact **Core ideas** table or list with plain-language definitions and links to deeper explanations, plus one simple flow diagram when it helps a newcomer understand what happens—with a natural caption and any accessible description in surrounding prose/markup, never a visible "Text equivalent" label.
- Import `Card`, `CardGrid`, and/or `LinkCard` from `@astrojs/starlight/components` for the role directory.
- Give each persona card:
  - a role heading/title that **links to that persona's overview gateway** (`/deployer/`, `/contributor/`, etc.);
  - one or two sentences describing who the persona is (role, environment, goal, or constraint), not just features;
  - two to four links to real articles they will use, with titles and short outcome notes (for example a tutorial, a common task, and a reference or explanation).
- Optionally add an orientation-by-need section (Learn / Do / Reference / Understand) linking representative pages; keep it subordinate to the role entry.
- Keep the portal reader-facing: do not mention `index.md`, `docs/`, "sub-site", "use-case matrix", or link-plan files. Do not link pages that do not exist.
- Example shape:

````mdx
---
title: Larkspur Documentation
template: splash
hero:
  title: Larkspur
  tagline: A self-hosted event ingestion service for teams that need to collect, route, and replay events.
  actions:
    - text: Deploy Larkspur
      link: /deployer/
      icon: right-arrow
---

import { Card, CardGrid } from "@astrojs/starlight/components";

## What is Larkspur?

Larkspur is a self-hosted service that collects events from applications, routes them through queues, and delivers them to downstream systems. Teams run it when they need control over where event data lives and how it is replayed after failures.

## Core ideas

| Concept       | What it means                                    |
| ------------- | ------------------------------------------------ |
| **Event**     | A single record sent by an application.          |
| **Queue**     | Buffered events waiting for delivery.            |
| **Workspace** | An organization's isolated Larkspur environment. |

```mermaid
flowchart LR
  A["Application sends an event"] --> B["Larkspur queues it"] --> C["Worker delivers it"]
```

_Event flow. Applications send events; Larkspur buffers and delivers them. The surrounding prose explains that a worker delivers each queued event downstream._

## Start by role

<CardGrid>
  <Card title='<a href="/deployer/">Deployer</a>' icon="rocket">
    **Who it's for:** Platform engineers installing, upgrading, and configuring Larkspur in Kubernetes.

    **Start with:** [Deploy your first instance](/deployer/tutorials/first-deployment/), [Upgrade Larkspur](/deployer/how-to/upgrade-larkspur/), and the [Helm values reference](/deployer/reference/helm-values/).

  </Card>
</CardGrid>
````

See [templates.md](templates.md) for the generic docs-home/persona-directory template and [personas-and-use-cases.md](personas-and-use-cases.md) for persona presentation guidance.

## Launching a preview

Do not run a docs server by hardcoding a port. Use the bundled script:

```text
skills/authoring-diataxis-documentation/scripts/preview_docs.py
```

The script:

- detects Astro/Starlight projects (preferred) or MkDocs projects, or runs an explicit command;
- selects an available loopback port dynamically unless `--port` is explicitly provided;
- starts the server in the background by default, waits for HTTP readiness, and prints URL, PID, log path, and the stop command;
- supports multiple projects at once because each launch gets its own free port and PID;
- can open the browser, return JSON for agents, use a custom log file, run in the foreground, or stop a tracked PID.

### Quick commands

```bash
# From a Starlight project root (or pass --project path/to/site)
python3 <skill-dir>/scripts/preview_docs.py --project <starlight-project> --open

# Agent-friendly output
python3 <skill-dir>/scripts/preview_docs.py --project <starlight-project> --json

# Stop a preview using the PID printed at launch
python3 <skill-dir>/scripts/preview_docs.py --stop <pid>
```

The script prints a URL such as `http://127.0.0.1:54321/`. Report that URL, PID, and stop command to the user; do not guess or reuse a port from another run.

## Preview script usage

```text
preview_docs.py [--project PATH] [--framework auto|astro|mkdocs|command]
                [--command "CMD {host} {port}"] [--host HOST]
                [--port PORT] [--foreground] [--open] [--timeout SECONDS]
                [--log-file FILE] [--json] [--stop PID]
```

| Option           | Behavior                                                                                                                                            |
| ---------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| `--project PATH` | Starting path for framework detection. Defaults to current directory; the script walks up toward a project root.                                    |
| `--framework`    | `auto` (default) prefers Astro/Starlight, then MkDocs. Override with `astro`, `mkdocs`, or `command`.                                               |
| `--command`      | Explicit command for another framework. Supports `{host}`, `{port}`, and `{url}` placeholders; the best escape hatch when detection does not apply. |
| `--host`         | Bind host, default `127.0.0.1` (loopback). Use a LAN host only when the user asks.                                                                  |
| `--port`         | Optional explicit port. Omit it to let the script choose a free port. A busy explicit port fails with a clear message.                              |
| `--foreground`   | Keep the server attached to the terminal instead of backgrounding it.                                                                               |
| `--open`         | Open the readiness URL in the default browser after the server responds.                                                                            |
| `--timeout`      | Maximum seconds to wait for HTTP readiness (default 60).                                                                                            |
| `--log-file`     | Write server output to a project or temporary file of your choice.                                                                                  |
| `--json`         | Print machine-readable info: framework, project, url, host, port, pid, log, command.                                                                |
| `--stop PID`     | Send SIGTERM to the tracked process group, wait, then SIGKILL only if needed. Stop only a PID you launched.                                         |

Examples for other frameworks:

```bash
# Explicit command for a custom dev server
python3 preview_docs.py --project ./docs-site \
  --command "npm run docs:dev -- --host {host} --port {port}"

# MkDocs project (existing site)
python3 preview_docs.py --project ./docs-site --framework mkdocs --open

# Foreground for debugging server startup
python3 preview_docs.py --project ./site --foreground
```

Requirements: Python 3 standard library (no extra packages) and the project's own dependencies installed. Never install dependencies or scaffold a site without approval.

## Framework detection and ports

- **Astro/Starlight detection:** a `package.json` with `astro` or `@astrojs/starlight` in dependencies/devDependencies and a dev script (`dev`, `docs:dev`, `start`, or `docs`). Package manager is selected from `pnpm-lock.yaml`, `yarn.lock`, `bun.lock`/`bun.lockb`, or default `npm`.
- **Astro 7 background behavior:** `astro dev` may detach and let the wrapper process exit with status 0 after printing a background PID and server URL. The script treats process exit 0 as successful only after the URL responds (or the background PID is parsed from the log). Do not treat a zero exit as a crash. Stop the server with the printed PID.
- **MkDocs detection:** `mkdocs.yml` or `mkdocs.yaml`; runs `mkdocs serve --dev-addr <host>:<port>`.
- **Explicit command:** use when the project has another framework or custom docs scripts. The command runs in the project directory.
- **Port selection:** the default chooses an OS-assigned free TCP port on the bind host. This avoids collisions when several projects are previewed at the same time. Never hardcode a port in skill guidance, scripts, or workflows. Use `--port` only when the user or environment requires a specific port, and fail clearly if it is busy.
- **Readiness:** the script polls the URL and succeeds on any response with HTTP status below 500, so a project mounted under a base path is still recognized as running; inspect the returned URL and add the base path in your report if needed.
- **Logs:** by default logs go to the system temp directory (`tempfile.gettempdir()`, which respects `TMPDIR`/harness temp settings) with a unique file per project/port. Use `--log-file` to override.
- **Multiple projects:** each launch has its own port and PID; do not stop a server by port or kill an unknown process. Use `--stop <pid>` or close it from the same project with the framework's stop command.

## Troubleshooting

- **Server exited before ready:** read the log path printed by the script. For Astro/Starlight, missing dependencies (`node_modules`) or an invalid `astro.config.mjs` are common; run the project's package manager install command only with approval.
- **Port busy:** omit `--port` so a free port is selected. Never kill a process solely because it holds a port.
- **Wrong framework detected:** run from the docs project root or pass `--project`; use `--framework` to force MkDocs/Astro, or `--command` for other tools.
- **Links go to `.md` instead of rendered pages in Starlight:** convert internal links to Starlight doc routes; see [Starlight authoring rules](#starlight-authoring-rules).
- **Mermaid appears as code in Starlight:** add a configured Mermaid renderer or use `<pre class="mermaid">` with the Mermaid script; verify in the browser.
- **Dev server already running for the same project:** use the existing URL/status where known, or stop the tracked server before launching another. Astro may keep a per-project dev-server lock.
- **Browser does not open:** open the printed URL manually; headless/remote environments may not have a default browser.

## Checklist

- [ ] Use Astro Starlight for a new docs site unless the user or environment requires another framework.
- [ ] Keep persona sub-sites under `src/content/docs/<persona-slug>/`; add only real pages.
- [ ] Add frontmatter `title` to every Starlight page and omit duplicate H1 headings.
- [ ] Use Starlight doc routes for internal links; verify navigation in the browser.
- [ ] Configure the sidebar by persona and form; check docs home and gateway pages are reachable.
- [ ] The splash home explains what the product is in user-facing terms, orients core ideas (and a simple flow diagram where useful), and then routes by role/need; it is not a role-only directory.
- [ ] Put static visuals under `public/assets/` or processed images under `src/assets/`; verify Mermaid rendering.
- [ ] Launch with `scripts/preview_docs.py`, omit `--port` unless required, and report URL, PID, and stop command.
- [ ] Stop previews by tracked PID; never kill by port.
- [ ] Do not install dependencies or scaffold a framework without approval.
