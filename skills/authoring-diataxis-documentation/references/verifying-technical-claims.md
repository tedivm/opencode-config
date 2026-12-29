# Verifying Technical Claims

## Contents

- Source precedence
- Repository evidence
- Verifying commands and procedures
- Verifying APIs, configuration, and UI
- Verifying versions and compatibility
- External sources and link checks
- Handling conflicts and unknowns
- Reporting verification

## Source precedence

Documentation is only useful if it matches the product and the reader's environment. Treat remembered facts, model assumptions, and outdated snippets as unverified.

Use sources in this order, adapted to the repository:

1. **Behavior demonstrated by the checked-out code, tests, schemas, types, config defaults, and build artifacts.** Run safe checks where possible. This is the source of truth for what the product currently does.
2. **OpenSpec specifications and change proposals (for example under `openspec/`)** — the project's stated intent, requirements, roles, acceptance criteria, and planned behavior. Treat OpenSpec as authoritative for intent, but compare it with the code/tests; when they disagree, document the drift and resolve whether the docs describe current or planned behavior.
3. **Project-owned docs or design records that are maintained with the code** — but only after confirming they match the current implementation and OpenSpec intent.
4. **Official, version-matched upstream documentation, specifications, release notes, and security advisories.**
5. **Maintainer statements or issue discussions** with a clear date/version and direct relevance.
6. **Third-party tutorials, blog posts, or generated summaries** — useful for leads, never sole authority for a normative claim.

When sources conflict, the checked-out product and its tests win for current behavior; OpenSpec wins for stated intent, and the disagreement itself must be recorded. If an upstream standard or compatibility claim is involved, cite that standard and state the scope. Record unresolved conflicts in `06-decisions.md`; ask the user if the answer changes documented behavior or migration decisions.

## Repository evidence

Before writing or updating a page, identify the artifacts that establish its facts:

- OpenSpec specifications, requirements, scenarios, and active change proposals (for example under `openspec/`), plus their relationship to the current code;
- the underlying application code and tests, not only docs or generated output;
- CLI definitions, command trees, argument parsers, help output, and validation rules;
- API routes, schemas, OpenAPI/protobuf/graphql definitions, SDK types, and serializers;
- configuration structs, environment variable parsing, defaults, required fields, and validation;
- database migrations and compatibility constraints;
- UI components, labels, error messages, permissions, and navigation paths;
- deployment manifests, containerfiles, infrastructure code, and smoke tests;
- tests, fixtures, and example projects showing intended behavior;
- version files, changelogs, and release notes for applicability.

Record the evidence path in `findings/` or the technical review so another agent can re-check it. Do not expose internal file paths in user-facing docs unless they help the user (for example, pointing to a config file in a repo).

## Verifying commands and procedures

For every command, configuration, or procedure in a tutorial or how-to:

- Confirm executable name, subcommands, flags, quoting, environment variables, and required permissions against the code or current official CLI help.
- Prefer to run the smallest safe check: `--help`, `--version`, config validation, a dry run, a unit test, or a disposable local environment. Use the project's documented test setup.
- Do not run commands that mutate production systems, delete data, publish packages, deploy, change cloud infrastructure, install system packages, use `sudo`, or require interactive input. If a procedure cannot be executed safely, verify its parts against code/tests and label the page's test status honestly in the run report.
- Confirm expected output and observable results. Avoid claiming exact output if it varies by version, platform, locale, or configuration; show the stable part and say what may differ.
- Check failure paths and preconditions: missing credentials, unsupported platform, required permissions, resource limits, irreversible steps.
- For destructive or high-impact operations, make the warning, backup step, and verification step explicit and consistent with the product's safeguards.

## Verifying APIs, configuration, and UI

**API and SDK reference:**

- Verify endpoint method/path, authentication, request/response fields, types, required/optional status, defaults, pagination, limits, status codes, error shapes, idempotency, and deprecation state against schemas or source.
- Confirm code examples compile/type-check or match tests/samples where feasible. Check imports, package names, and version floor.
- Link generated reference rather than duplicating large schemas by hand. Hand-written guidance must agree with generated reference.

**Configuration and CLI reference:**

- Verify option names, aliases, types, defaults, valid ranges, environment fallbacks, precedence rules, and whether values can be set in multiple places.
- Check behavior on invalid or missing values when the docs describe it.
- State scopes and constraints (which editions, versions, deployment modes, or roles support the option).

**UI procedures:**

- Verify labels, menu names, button paths, and permission requirements against current components or a safe running instance.
- Do not rely on screenshots as the only evidence; screenshots go stale faster than text and may be inaccessible.
- Avoid position-only instructions ("click the button on the right") unless the position is essential and stable; use the visible label.

## Verifying versions and compatibility

- Determine which versions the docs cover from the repository's docs versioning, release branches, or user instruction.
- Verify version-specific behavior, migration notes, and deprecated/removed features against the matching tag, release notes, or changelog.
- If a page applies only to some versions, say so with the product's established version notation.
- Do not silently update a versioned page to describe an unreleased branch unless the task explicitly targets that branch.

## External sources and link checks

- **Build an external-link map during discovery.** Enumerate named technologies, frameworks, libraries, databases, platforms, protocols, standards, APIs, and external services from dependency manifests, imports, config, code, planning, and docs. For each, find the official documentation/specification/repository URL and record it in `findings/external-links.md` or `findings/external-<topic>.md`.
- **Link named technologies in pages.** Docs must link these names where they discuss them—on first useful mention per page, in a toolchain/reference table ("Technology | Version | Use | Docs"), or in a short External references section. External links are expected coverage, not optional garnish; a stack/architecture page that names technologies with no links is incomplete.
- Fetch or open every external URL you add or change. Confirm it resolves to the intended content and supports the claim. Never invent URLs from memory.
- Prefer canonical, versioned, stable pages: official documentation, specifications, release notes, advisories. Avoid tracking redirects, search-result links, shorteners, and temporary previews.
- Link text should name the source or standard; do not use bare URLs as the only label or "here"/"click here".
- If an official page is likely to move, cite the specification/repository and state the relevant version. Do not rely on external pages for essential safety or setup steps; mirror the minimal fact locally and link out for depth.
- Record the URL, what it verified, and which pages link it in `findings/` or the review file. Re-check changed external links before handoff.
- If a link is unreachable from the current environment, report that limitation rather than marking it verified from memory.
- For an internal/proprietary dependency with no public docs, record that fact; do not fabricate a URL or leave a generic placeholder link.

## Handling conflicts and unknowns

- Do not guess a flag, endpoint, default, error message, or version claim. Mark it as an open question.
- If code, OpenSpec, and existing docs disagree, record all sources, decide whether the page describes shipped behavior or an approved/planned change, and confirm with tests or the user before publishing. Do not propagate the old wording.
- If an external standard and product behavior differ, describe both accurately: what the standard requires/recommends and what this product does.
- If a command cannot be run, state what was verified statically and what remains untested in the final report; do not present the page as fully tested.
- Never expose secrets, personal data, internal hostnames, or private customer details in evidence or examples.

## Reporting verification

Use a compact verification table in the technical review or `09-report.md`:

| Claim or procedure              | Source checked                 | Method                         | Result   | Remaining limitation   |
| ------------------------------- | ------------------------------ | ------------------------------ | -------- | ---------------------- |
| `myapp deploy --dry-run` output | `cmd/deploy.go`, local dry run | Executed against sample config | Matches  | No live cluster tested |
| `retention_days` default        | `config/schema.ts`             | Code inspection + test         | Verified | —                      |

Report skipped checks and why. A page draft with unverified facts is not ready for promotion until those facts are resolved, explicitly marked out of scope, or accepted as a known limitation by the user.
