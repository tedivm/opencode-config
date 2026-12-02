---
name: robs-design
description: "Use when designing software architecture or new features: producing technical design documents with model definitions, service code, API contracts, migration strategies, and testing plans. Works alongside OpenSpec proposals or stands alone for feature design. This is NOT the `design.md` UI design system format (colors, typography, components) — this is purely for engineering architecture documentation."
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/opencode-config
---

## Quick start

Every `design.md` is a comprehensive technical document that an implementer can follow without guessing. It includes full model definitions, complete service code, API contracts, migration order, testing strategy, documentation plan, and risk analysis. The implementer should never need to ask "what does this look like?"

## Document structure

Write the document in this exact order. Omit sections that don't apply.

1. **`# Design: <name>`** — Title line with change name and brief scope
2. **`## Context`** — Current state, existing conventions, what this builds on
3. **`## References`** — Documentation reviewed during design: links with one-sentence descriptions
4. **`## Goals / Non-Goals`** — Two subsections: `**Goals:**` (bulleted) and `**Non-Goals:**` (bulleted)
5. **`## Decisions`** — Numbered decisions (D1, D2, ...) with full code
6. **`## Data Storage`** — Full model/entity definitions for every new or changed persistence structure
7. **`## Data Structures`** — Input and output schema definitions
8. **`## Interfaces`** — All user-facing interfaces: REST APIs, CLI commands, MCP tools, TUI screens, GUI components
9. **`## Implementation Detail`** — Full service code, background tasks, CLI, settings
10. **`## Migrations`** — Creation order, dependencies, compatibility notes
11. **`## Testing Philosophy`** — Prose sections (not bullets) per test area
12. **`## Documentation Plan`** — Prose sections (not tables) per doc file
13. **`## Risks / Trade-offs`** — Prose sections with **Risk:** and **Mitigation:** paragraphs

## Language adaptation

This skill defines **language-agnostic design patterns**. The structure, discipline, and level of detail apply regardless of technology stack.

**Always adapt code examples to the project's language and conventions:**

- Use the project's ORM, schema library, web framework, CLI library, and task runner — not Python defaults
- Follow the project's existing file structure, naming conventions, import patterns, and type annotations
- If the project uses Go, write Go structs, Go handlers, Go CLI commands. If Rust, write Rust structs, Axum routes, clap commands. If TypeScript, write TypeScript interfaces, Express/Fastify routes, etc.
- Reference files in this skill are **Python-specific**. Load them only for Python projects using those libraries

**Before writing the design:**

1. Read `docs/dev/architecture.md` if it exists — it defines the project's actual conventions
2. Scan existing source files to understand naming, structure, and patterns
3. Write all code examples in the project's language matching its style

### Context example

```markdown
## Context

The project has infrastructure scaffolding (web framework, ORM, background task runner, Docker Compose) but zero domain functionality. No models, no routes, no business logic. This design establishes the first complete data flow.

The architecture follows the existing template's conventions: [describe the project's actual conventions — ORM patterns, config system, CLI framework, routing pattern].
```

### References example

```markdown
## References

- [Library X docs](https://example.com/) — Defines how [capability] behaves, informing the [strategy].
- [Framework Y docs](https://example.com/) — Validates the [pattern] for [use case].
- [Library Z docs](https://example.com/) — Informs how [component] is wired into [other component].
```

### Goals / Non-Goals example

```markdown
## Goals / Non-Goals

**Goals:**

- 7 domain models with migration
- URL normalization for source uniqueness
- Global article deduplication by URL
- Feed fetching service using [library] + [http client]
- REST API: CRUD for sources, list/detail for articles
- CLI commands: `fetch` and `seed`
- Settings: `default_fetch_interval`, `feed_fetch_timeout`

**Non-Goals:**

- User authentication, reactions, or preferences (Phase 2)
- AI summaries, embeddings, breaking news (Phase 3)
- Per-source fetch intervals — global default only
- Translation logic (structural placeholder only)
- Frontend, MCP server (future phases)
```

## Decision format

Each decision is a numbered subsection: `### D1: <name>`, `### D2: <name>`, etc.

Every decision must include:

1. **Decision statement** — What was chosen and why, in prose
2. **Code** — Full, working code. Not pseudocode. Not stubs. Include file path comments matching the project's conventions
3. **Alternatives considered** — `**Alternative considered:**` followed by what was rejected and why
4. **Rationale** — Inline prose explaining the choice
5. **Trade-offs** — Note any downsides, deferred work, or future migration needs

Decisions are separated by `---` (horizontal rule).

### Decision example — with code

````markdown
### D1: URL normalization

**Decision:** Source URLs are normalized before storage and uniqueness checks. Normalization: lowercase scheme and host, strip trailing path slashes, remove default ports (`:80` for HTTP, `:443` for HTTPS), drop query and fragment.

```[language]
// package/services/feed.[ext]
// Normalize a URL for consistent storage and deduplication.
func normalizeURL(raw string) string {
    u, err := url.Parse(raw)
    if err != nil {
        return raw
    }
    u.Scheme = strings.ToLower(u.Scheme)
    u.Host = strings.ToLower(u.Host)
    // Remove default ports
    if (u.Scheme == "http" && u.Port() == "80") ||
       (u.Scheme == "https" && u.Port() == "443") {
        u.Host = u.Hostname()
    }
    u.Path = strings.TrimRight(u.Path, "/")
    if u.Path == "" {
        u.Path = "/"
    }
    u.RawQuery = ""
    u.Fragment = ""
    return u.String()
}
```
````

[Describe the chosen library or stdlib approach and why it was selected over alternatives. Note any edge cases it handles.]

**Alternative considered:** [Alternative library or approach]. Rejected — [reason].

### Decision example — architecture (no code)

```markdown
### D2: In-memory state only for Phase 1

**Choice:** Entity state is held in memory for the duration of a session. It is not persisted between sessions.

**Alternatives considered:**

- Database persistence from day one: locks us into a schema before we understand the full shape of state.
- JSON file storage: commits to a serialization format prematurely.

**Rationale:** We cannot design the DB schema without knowing the full shape of state first. Building the in-memory model first validates the data model before committing it to migrations.
```

## Code-level detail requirements

### Data Storage models

Write the complete class/structure with every field:

- **Identity:** Primary key (e.g., UUID) with auto-generation
- **References:** All foreign key / reference columns with appropriate cascade behavior
- **Timestamps:** `created_at` / `updated_at` with timezone-aware datetime types
- **Constraints:** Unique constraints (composite or single-column) where needed
- **Docstrings / comments:** Explaining purpose and any future-expansion notes

Do not defer FK constraints to "later" unless the referenced table genuinely doesn't exist yet. If a FK target doesn't exist, create the column as a plain nullable ID with a comment noting the future FK.

Adapt the syntax to the project's ORM or data-access layer. Use the project's existing conventions for types, nullability, and defaults.

**See [references/sqlalchemy-models.md](references/sqlalchemy-models.md) for Python/SQLAlchemy projects.**
**See [references/in-memory-models.md](references/in-memory-models.md) for Python dataclass patterns (adapt the structure to your language's equivalent).**

### Data Structures

Write complete input and output schemas. Separate input from output — never reuse the same model for both. Include field descriptions, defaults, and type annotations matching the project's conventions.

```[language]
// Input schema — what the client sends
type SourceCreate struct {
    URL  string `json:"url"   description:"Feed URL. Normalized before storage."`
    Name *string `json:"name,omitempty" description:"Optional display name."`
}

// Output schema — what the client receives
type SourceRead struct {
    ID            uuid      `json:"id"`
    URL           string    `json:"url"`
    Name          *string   `json:"name,omitempty"`
    IsDefault     bool      `json:"is_default"`
    AddedAt       time.Time `json:"added_at"`
    LastFetchedAt *time.Time `json:"last_fetched_at,omitempty"`
}
```

For complex discriminated unions (condition trees, step types, event types), use your language's equivalent of tagged unions or sealed types with a discriminator field.

**See [references/pydantic-schemas.md](references/pydantic-schemas.md) for Python/Pydantic projects.**
**See [references/discriminated-unions.md](references/discriminated-unions.md) for Python/Pydantic discriminated union patterns (adapt the structure to your language's equivalent).**

### Service classes

Write the complete class with all methods:

- Constructor with configuration from settings
- Core business logic methods (upsert, fetch, parse, etc.)
- Helper methods (prefixed or named conventionally for the language)
- Custom exception / error types
- Error handling and logging

Include the full method body — not just signatures. Every public method gets a docstring or equivalent documentation comment. Use the project's standard logger.

### Background tasks

Bridge async service code from sync task runners using a wrapper pattern. Never scatter ad-hoc async-runtime calls through task bodies — define a reusable bridge function and thin sync helpers for cache/DB operations.

Structure: bridge function + sync cache/DB wrappers + async implementation function + decorated sync entry point that calls the bridge.

**See [references/celery-tasks.md](references/celery-tasks.md) for Python/Celery projects.**

### CLI commands

Show the full command function with the async bridge decorator (or equivalent pattern for the language).

**See [references/typer-cli.md](references/typer-cli.md) for Python/Typer projects.**

### Settings

Show the exact field definitions with `default` and `description` matching the project's configuration system:

```[language]
// package/config/settings.[ext]
DefaultFetchInterval int    `env:"DEFAULT_FETCH_INTERVAL" default:"30" description:"Interval in minutes between automatic fetches."`
FeedFetchTimeout     int    `env:"FEED_FETCH_TIMEOUT"     default:"30" description:"Timeout in seconds for individual HTTP requests."`
```

### Interfaces

Document every user-facing interface. Use tables or structured lists for each interface area. Include error responses.

The Interfaces section covers all applicable types — use the table/list format appropriate to each:

- **REST APIs** — Method, path, request, response, description + error response table
- **CLI commands** — Command name, arguments, description, exit codes
- **MCP tools** — Tool name, parameters, return type, description
- **TUI screens** — Screen name, options, navigation
- **GUI components** — Component name, properties, events

```markdown
### REST API — Sources

| Method | Path            | Request        | Response       | Description         |
| ------ | --------------- | -------------- | -------------- | ------------------- |
| `GET`  | `/sources`      | —              | `SourceRead[]` | List all sources    |
| `POST` | `/sources`      | `SourceCreate` | `SourceRead`   | Create a new source |
| `GET`  | `/sources/{id}` | —              | `SourceRead`   | Get source by ID    |

### CLI Commands

| Command | Arguments | Description                    |
| ------- | --------- | ------------------------------ |
| `fetch` | —         | Trigger a fetch of all sources |
| `seed`  | —         | Seed default sources           |

### MCP Tools

| Tool           | Parameters | Returns        | Description      |
| -------------- | ---------- | -------------- | ---------------- |
| `list_sources` | —          | `SourceRead[]` | List all sources |
```

**See [references/fastapi-routes.md](references/fastapi-routes.md) for Python/FastAPI projects.**
**See [references/typer-cli.md](references/typer-cli.md) for Python/Typer projects.**

### Accessibility

Every user-facing interface requires an accessibility section. Use `## Accessibility` as a top-level section after `## Interfaces`. Cover each interface type with actionable requirements, not aspirational language.

```markdown
## Accessibility

### Visual Design

- **Color contrast:** All text meets WCAG 2.1 AA minimum contrast ratios (4.5:1 for normal text, 3:1 for large text and UI components). Verify with automated tools during development.
- **Color as the only indicator:** No information conveyed by color alone. Status indicators include icons, text labels, or patterns in addition to color.
- **Focus indicators:** All interactive elements have visible focus indicators with sufficient contrast against their background. Do not remove or style `outline: none` without providing an alternative.
- **Motion and animation:** Respect `prefers-reduced-motion`. Disable non-essential animations when the user's OS preference is set. Provide static fallbacks.

### Screen Reader Support

- **Semantic HTML:** Use native elements (`<button>`, `<nav>`, `<main>`, `<header>`) over generic `<div>` wrappers. Apply ARIA roles only when native semantics are insufficient.
- **Labels and descriptions:** Every interactive element has an accessible name. Use `aria-label`, `aria-labelledby`, or visible labels — never rely on placeholder text alone.
- **Live regions:** Dynamic content updates (notifications, data loading, errors) use `aria-live` regions with appropriate politeness (`polite` for updates, `assertive` for errors).
- **Status messages:** Form validation, success confirmations, and error states are announced to screen readers via `role="alert"` or `aria-live` regions.

### Keyboard Navigation

- **Complete keyboard access:** Every interactive function is operable using keyboard alone. No keyboard traps — users can tab forward and backward through all elements.
- **Logical tab order:** Tab order follows visual reading order. Use DOM order rather than `tabindex` positive values. Skip links provide navigation past repeated content.
- **Custom keyboard shortcuts:** If shortcuts exist, they are documented, configurable, and do not conflict with browser or screen reader shortcuts. Provide visual indicators of active shortcuts.

### TUI-Specific Requirements

- **Terminal color support:** Use ANSI color codes that work on both light and dark terminal backgrounds. Do not assume a specific terminal theme.
- **Braille display compatibility:** Ensure text output does not rely on Unicode graphics characters (block elements, drawings) for conveying information. Provide fallback text.
- **Resize behavior:** The interface degrades gracefully when the terminal is resized. Content reflows or truncates without breaking layout.

### CLI-Specific Requirements

- **Help text:** Every command and flag has descriptive help text accessible via `--help`. Output is parseable and readable without color.
- **Error messages:** Errors include actionable guidance, not just codes. Messages are descriptive enough for users who cannot see color-coded output.
- **Structured output:** Support `--json` or similar flags for machine-readable output, enabling integration with assistive tools.

### Forms and Input

- **Field association:** Labels are programmatically associated with inputs via `for`/`id` pairing. Group related fields with `fieldset` and `legend`.
- **Error identification:** Errors identify the specific field, describe the problem in plain language, and suggest corrections. Use `aria-invalid` and `aria-describedby` for programmatic association.
- **Autofill support:** Use appropriate `autocomplete` attributes to assist password managers and form-filling tools.
```

**Checklist for every interface:**

- Does it work with keyboard-only navigation?
- Is all information accessible without color?
- Are dynamic updates announced to assistive technology?
- Does it respect `prefers-reduced-motion`?
- Are error messages descriptive and actionable?

## Prose formatting rules

### Risks / Trade-offs

Use subsection headers, not tables. Each risk gets its own `### <name>` section with two bold-labeled paragraphs:

```markdown
## Risks / Trade-offs

### Large feeds overwhelming the worker

**Risk:** Feeds with 1000+ entries can hold the lock for a long time, blocking the next scheduled cycle and delaying all other sources.

**Mitigation:** `feed_fetch_timeout` limits the HTTP fetch time. If needed in the future, chunked processing or per-entry timeouts can be added.

### Partial processing on crash

**Risk:** `session.commit()` is called after all entries are processed. If the task crashes mid-feed, the transaction rolls back — no partial data, but all work on that feed is lost.

**Mitigation:** The next fetch retry processes the full feed again. Guarantees consistency — no orphaned or half-processed records.
```

### Testing Philosophy

Use subsection headers, not bullet lists. Each test area gets its own `### <area>` section with a prose paragraph:

```markdown
## Testing Philosophy

### URL normalization

Verify each normalization rule independently: lowercase scheme and host, trailing slash removal, default port stripping, query and fragment removal. Test edge cases including IPv6 literals, Unicode domains, and malformed URLs.

### Upsert behavior

Fetch the same feed twice and verify that the record is updated (title, published_at, fetched_at) rather than duplicated, and that content is updated in place. Confirm the unique constraint prevents duplicates.

### Background task behavior

Mock the service to verify that the periodic task iterates all sources, handles per-source failures without stopping the cycle, and respects the lock for overlap prevention. Verify the manual task handles missing IDs.
```

### Documentation Plan

Use subsection headers, not tables. Each doc file gets its own `### <file path>` section with an audience line and full paragraph:

```markdown
## Documentation Plan

### `docs/dev/api.md`

**Audience:** Developers

Document all new endpoints: sources CRUD, article listing and detail, pagination parameters, error responses, and the paginated response shape. Include the request/response models and example curl commands.

### `docs/dev/background-tasks.md`

**Audience:** Developers

Document the periodic task (scheduling, lock for overlap prevention) and manual task. Cover the async-bridge pattern for running async service code from sync task runners. Include the lock key format and TTL behavior.
```

## Architecture review and changes

**Before writing the design, always check if `docs/dev/architecture.md` exists in the project.** If it does, read it in full. The existing architecture document is your primary source of truth for how the system is currently structured — understanding it is essential before making any design decisions. Note existing conventions, patterns, component boundaries, and technology choices.

After reviewing, include a dedicated subsection in the design documenting any changes needed to the architecture file:

```markdown
### `docs/dev/architecture.md` changes

List every section of the architecture document that needs to be updated, added, or removed. Include the exact prose or diagrams that should be inserted.

Examples:

- New component added to the high-level diagram
- New data flow between existing services
- Changed deployment topology
- Updated technology choices or conventions
```

If the file does not exist, note this explicitly: "No `docs/dev/architecture.md` exists in the project."

## Structural discipline

- **No fake or placeholder population code.** If a table is a structural placeholder for a future phase, the model exists but the service does NOT write to it. Document this explicitly: "Structural placeholder for future use. Not populated in this phase."

- **Build for the future, not just now.** If a column will be needed later, include it. If a constraint will need to support 1:N later, design it that way now (e.g., `UniqueConstraint(article_id, language)` instead of `unique=True` on `article_id`).

- **Every decision needs alternatives.** If there was only one choice, say so: "No meaningful alternative — this is the standard approach."

- **Code must be implementer-ready.** The implementer should be able to copy-paste with minimal adjustment. File paths, imports, type hints, docstrings — all present.

- **Separate input from output schemas.** Never reuse the same model for both creation and reading. `SourceCreate` ≠ `SourceRead`.

- **The implementer can work from the design alone.** No cross-referencing to the proposal, no guessing at shapes, no wondering about error codes. Everything needed is in the design.

## Advanced features

The reference files below are **Python-specific**. Load them only when working on a Python project using the corresponding libraries. For other languages, adapt the underlying patterns (model structure, input/output separation, discriminated unions, background task bridging, CLI command structure) to the project's language and framework conventions.

- **SQLAlchemy models** (Python): [references/sqlalchemy-models.md](references/sqlalchemy-models.md)
- **Pydantic schemas** (Python): [references/pydantic-schemas.md](references/pydantic-schemas.md)
- **FastAPI routes** (Python): [references/fastapi-routes.md](references/fastapi-routes.md)
- **Typer CLI** (Python): [references/typer-cli.md](references/typer-cli.md)
- **Celery tasks** (Python): [references/celery-tasks.md](references/celery-tasks.md)
- **In-memory models** (Python dataclasses): [references/in-memory-models.md](references/in-memory-models.md)
- **Discriminated unions** (Python/Pydantic): [references/discriminated-unions.md](references/discriminated-unions.md)
