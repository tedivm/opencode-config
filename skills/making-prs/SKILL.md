---
name: making-prs
description: "Use when creating a pull request, preparing changes for review, or pushing work to GitHub. Handles quality checks, branch management, changelog updates under Unreleased, conventional commits, openspec archival, and PR creation end-to-end."
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/opencode-config
---

## Quick start

Run quality checks, verify openspec status, create a feature branch, update the changelog under Unreleased, commit with conventional format, and open a PR.

## Workflow

### 1. Run Quality Checks

Load and execute the `quality-checks` skill to ensure all tests, lints, and formatting pass before proceeding. Do not skip this step.

If quality checks fail, fix everything until the full suite passes green. Only continue to step 2 once all checks pass.

### 2. Check OpenSpec Proposal Status

If the project uses OpenSpec (check for `.openspec/` directory or `openspec.json`):

1. Run `openspec list --json` to find active changes.
2. Identify the change relevant to the current work (match by name or title).
3. Check if the change has been archived:
   - If `openspec list` shows the change as active (not archived), ask the user: _"The OpenSpec proposal [name] is still active. Should I archive it before creating the PR?"_
   - If the user says yes, look for an openspec archive skill (e.g., `openspec-archive`) and load it to handle the archival. If no archive skill exists, fall back to running `openspec archive <change-name> --yes`.
   - If the user says no, proceed without archiving.
4. If no active changes exist or the change is already archived, proceed.

### 3. Branch Management

1. Get the default branch: `git symbolic-ref refs/remotes/origin/HEAD` or check `git remote show origin` for the HEAD branch.
2. Get the current branch: `git branch --show-current`.
3. If the current branch **is** the default branch:
   - Generate a descriptive branch name from the changes using `git diff --stat --cached` or `git status --short`.
   - Use conventional prefix format: `feat/...`, `fix/...`, `chore/...`, `refactor/...`, `docs/...`.
   - Create and checkout the new branch: `git checkout -b <branch-name>`.
4. If already on a non-default branch, proceed.

### 4. Update the Changelog

Every PR must update the changelog before staging and committing. Load and follow the `managing-changelogs` skill for entry format and curation, with these PR-specific rules:

1. Find the project changelog (`CHANGELOG.md` at the repository root, or an existing `HISTORY.md`, `NEWS.md`, or `RELEASES.md`). If none exists, create `CHANGELOG.md` with `# Changelog` and a `## [Unreleased]` section.
2. Ensure `## [Unreleased]` is the first section below the title and any preserved intro. It has no version and no date. Never add an unreleased change under a released version heading.
3. Add the PR's change as an entry inside `## [Unreleased]` under the appropriate category:
   - `### Changed` — changes to existing functionality, deprecations, and breaking changes
   - `### Added` — new functionality or new documentation for an undocumented feature
   - `### Removed` — removed functionality
   - `### Fixed` — bug fixes and security fixes

   Keep categories in that order and omit empty ones. Write one imperative, self-describing line per logical change, prefix breaking changes with `**Breaking:**` and list them first in their category, and merge multiple commits from the PR into one entry when they form one logical change. For maintenance-only PRs with no consumer-visible effect, add a brief entry under `### Changed`; release curation can drop non-notable entries later. See `managing-changelogs` for the full entry format.

4. Include a Markdown reference link only when the target already exists (for example an issue or ticket). Do not invent a PR number, issue number, or commit hash before it exists; PR and commit links are added at release time. Omit authors when unknown or when the project has a single contributor.
5. Do not assign a version or date, cut a release, or modify released entries. Only add to `## [Unreleased]`.

### 5. Stage and Commit

1. Stage all changes: `git add -A`.
2. Determine the conventional commit type by analyzing the changes:
   - `feat` — new functionality
   - `fix` — bug fixes
   - `refactor` — code restructuring without behavior changes
   - `chore` — maintenance, deps, config
   - `docs` — documentation only
   - `test` — adding or modifying tests
   - `style` — formatting, missing semicolons, etc
   - `perf` — performance improvements

   **Functional markdown:** `AGENTS.md` files and skills (`.opencode/skills/` or `skills/`) are markdown but function as agent instructions. Changes to them alter agent behavior — classify them as `feat` (new behavior), `fix` (corrected behavior), or `refactor` (restructured guidance), never `chore` or `docs`.

3. Write a conventional commit message:
   - Format: `<type>(<scope>): <description>`
   - Scope is optional but encouraged (use the main module, feature, or file changed).
   - Description is a concise, imperative summary (under 72 chars).
   - If changes are substantial, add a body paragraph explaining _what_ changed and _why_.

**Examples:**

```
feat(auth): add JWT-based session management
fix(payments): retry failed transactions with exponential backoff
chore(deps): bump redis client to v4.2
refactor(parser): extract tokenization into standalone module
```

4. Commit: `git commit -m "<title>" [-m "<body>"]`.

### 6. Push and Create PR

1. Push the branch: `git push -u origin <branch-name>`.
2. Generate a PR title and body:
   - **Title:** Clear, concise summary of the change (match conventional commit style).
   - **Body summary (first paragraph):** High-level overview of what changed and why.
   - **Body details (following sections):**
     - What changed (bullet points of key modifications)
     - What reviewers should focus on (specific areas needing attention, tricky logic, potential edge cases)
     - Testing notes (how to verify, any manual testing required)
   - Reference the OpenSpec change if applicable: `Implements [change-name]` or link to the spec.
3. Create the PR using `gh-cli` skill:
   ```
   gh pr create --title "TITLE" --body "BODY"
   ```
4. Present the PR URL to the user.

### 7. Post-Merge Cleanup

When the user confirms the PR has been merged:

1. Switch back to the default branch: `git checkout <default-branch>`.
2. Pull the latest changes: `git pull origin <default-branch>`.
3. Confirm the merge is local.

## Constraints

- Never commit directly to the default branch.
- Always run quality checks before committing.
- Always verify openspec status if the project uses it.
- Always update the project changelog (`CHANGELOG.md` for new files) as part of every PR, adding entries under `## [Unreleased]` with no version or date.
- Use conventional commit format for all commit messages.
- PR bodies should focus on _what changed_ and _what reviewers should focus on_, not a line-by-line diff.
