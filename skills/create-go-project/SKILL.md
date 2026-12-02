---
name: create-go-project
description: Use when creating a new Go project from Rob's Awesome Go Template (cookiecutter). Don't use for adding Go to existing projects, installing packages, or working with established codebases.
compatibility: Requires `uv` and `go` installed
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/opencode-config
---

## Quick start

Generate new Go projects using `uvx cookiecutter`. The template handles all setup automatically via post-generation hooks.

## Prerequisites

Verify `uv` and `go` are installed:

```bash
which uv
go version
```

If either is missing, read `references/installation_guide.md` and provide the user with the installation instructions. Do not install anything yourself — instruct the user to run the commands.

## Defaults

Set these defaults before asking the user anything:

| Parameter        | Default |
| ---------------- | ------- |
| `go_version`     | `1.27`  |
| `include_ai`     | `y`     |
| `include_docker` | `y`     |

If `whoami` returns `tedivm`, also set:

| Parameter     | Value           |
| ------------- | --------------- |
| `author_name` | `Robert Hafner` |
| `license`     | `MIT`           |
| `github_org`  | `tedivm`        |

## Workflow

1. **Determine project type.** Ask the user what kind of project they are building. Use their answer to pre-select features (see below).

2. **Pre-select features based on project type.**

   **Web API:** Enable `include_web` automatically. Ask if they need a database — if so, enable `include_orm`. Ask if they need background workers — if so, enable `include_workers`.

   **CLI tool:** Enable `include_cli`. Ask if they need a database or background workers.

   **Library/minimal:** Leave optional features at `n` unless the user requests them.

   **Implicit dependencies:** If `include_orm`, `include_workers`, or `include_web` is enabled, also set `include_docker=y`.

3. **Gather remaining details.** Ask the user for any values not yet determined:
   - `project_name` — always ask (required)
   - `project_description` — always ask
   - `author_name` — ask unless already set by user identity
   - `author_email` — always ask
   - `github_org` — ask unless already set by user identity
   - `license` — ask unless already set by user identity

4. **Confirm the configuration.** Present the final set of options to the user before generating.

5. **Run cookiecutter non-interactively.** Execute from the desired parent directory using `uvx` with `--no-input` and all parameters passed as extra context arguments:

```bash
uvx cookiecutter --no-input --overwrite-if-exists --accept-hooks yes \
  gh:tedivm/robs_awesome_go_template \
  project_name="<name>" \
  project_description="<description>" \
  author_name="<author>" \
  author_email="<email>" \
  github_org="<org>" \
  go_version="<version>" \
  license="<license>" \
  include_web="<y or n>" \
  include_orm="<y or n>" \
  include_cli="<y or n>" \
  include_workers="<y or n>" \
  include_docker="<y or n>" \
  include_ai="<y or n>"
```

`--no-input` forces cookiecutter to use `cookiecutter.json` defaults plus the extra context arguments, skipping all prompts and automatically refreshing cached templates.

6. **Verify the result.** The post-generation hooks run `go mod tidy` and perform surgical cleanup of disabled features automatically. Confirm the project directory was created and contains the expected structure.

7. **Initialize git.** Run `git init` inside the new project directory.

## Common issues

- **`uv` not found:** The template requires `uv` to run cookiecutter. Direct the user to `references/installation_guide.md`.
- **`go` not found:** The generated project requires Go. Direct the user to `references/installation_guide.md`.
- **Re-run after fixing errors:** Use the same `uvx cookiecutter --no-input ...` command with the same arguments to regenerate.
