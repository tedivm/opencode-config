---
name: create-release
description: Use when cutting a release—proposing the next SemVer version, updating the changelog, validating CI on main, and publishing a GitHub Release with approved notes. Don't use for ordinary PRs, changelog updates between releases, or editing release workflows.
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/opencode-config
---

# Create Release

Cut a release end to end: review pending changes and OpenSpec state, get approval for the next SemVer version, update the changelog through a release PR, validate CI on `main`, get approval for the GitHub Release notes, and publish the release with `gh`.

## Required skills

- Load `gh-cli` before any GitHub operation. Use `gh` for PRs, CI checks, releases, and API calls.
- Load `managing-changelogs` before editing `CHANGELOG.md`.
- Use `quality-checks` for local validation before pushing.
- You may follow `making-prs` for branch, commit, and PR mechanics, but skip its `Unreleased` changelog step for the release PR. That PR already contains the versioned release entry.

## Approval gates

Stop and wait for explicit developer approval at every gate:

1. **Version approval** — after the pre-release review, before editing the changelog.
2. **Merge approval** — after the release PR is green, before merging it.
3. **Release notes approval** — after the PR is merged and `main` CI passes, before running `gh release create`.

Never bypass branch protection, use `gh pr merge --admin`, force-push `main`, or publish a release without the required approvals.

## Preconditions

1. Verify GitHub authentication: `gh auth status`.
2. Resolve repository metadata:
   ```bash
   gh repo view --json nameWithOwner,url,defaultBranchRef,squashMergeAllowed,mergeCommitAllowed,rebaseMergeAllowed,viewerDefaultMergeMethod,deleteBranchOnMerge
   ```
   Use the default branch, normally `main`. This skill assumes `main` and a `v` tag prefix; follow existing conventions when they differ.
3. Ensure the working tree is clean and `main` is synced:
   ```bash
   git status --short
   git switch main
   git fetch origin --tags --prune
   git pull --ff-only origin main
   ```
   If the tree is dirty or `main` has diverged, stop and ask how to proceed.
4. Stop before starting any release action if the repository is archived or read-only.

## 1. Pre-release review (read-only)

Do not modify files, branches, PRs, tags, or releases in this phase.

### 1.1 Validate CI on `main`

Validate the current `main` HEAD with the CI procedure below.

- If checks are still running, wait for them to finish and re-check.
- If any check fails, stop and report the failing check names and URLs. Do not propose a release from a red `main`.
- If no CI checks exist for the commit, report that and ask whether to proceed.

### 1.2 Review finished but unarchived OpenSpec proposals

If the project uses OpenSpec (`openspec/changes/` exists):

1. Run `openspec list --json`.
2. Flag active proposals with `"status": "complete"` as finished but unarchived. For schemas that do not track tasks, run `openspec status --change <name> --json` and flag changes with `"isComplete": true`.
3. In the review, list every flagged proposal and recommend cleaning it up with `openspec archive <name> --yes` or the project's normal archive workflow. Do not archive anything yet; archive only if the developer approves cleanup.
4. Do not flag proposals that are genuinely in progress. If none are finished, say so explicitly.

If OpenSpec is not used by the project, skip this step. If `openspec/changes/` exists but the `openspec` CLI is unavailable, report that and do not guess at completion.

### 1.3 Review changes and propose the next SemVer version

1. Identify the previous release and tags:
   ```bash
   gh release list --limit 10 --json tagName,name,isPrerelease,publishedAt,isDraft
   git tag --sort=-v:refname
   ```
   Use the latest published stable release. Do not use a draft as the previous release. Note prereleases if present.
2. Inspect changes since the previous tag:
   ```bash
   git log --no-merges --format='%h %s' <previous-tag>..origin/main
   git diff --stat <previous-tag>..origin/main
   ```
   Read the `## [Unreleased]` section of `CHANGELOG.md` and the relevant PRs and issues. Inspect the actual diffs for breaking changes, removals, and API changes instead of trusting changelog labels or commit types alone.
3. Propose the next SemVer-compatible version using the changes since the previous release:

   | Change since last release                                                         | Bump  | Example           |
   | --------------------------------------------------------------------------------- | ----- | ----------------- |
   | Incompatible API or behavior change, removed functionality, or a breaking default | MAJOR | `1.4.2` → `2.0.0` |
   | Backwards-compatible feature or deprecation                                       | MINOR | `1.4.2` → `1.5.0` |
   | Backwards-compatible fix, security fix, documentation, or maintenance-only change | PATCH | `1.4.2` → `1.4.3` |
   - For `0.x` projects, follow the repository's convention. If none exists, breaking changes and features bump MINOR (`0.4.2` → `0.5.0`); fixes bump PATCH (`0.4.2` → `0.4.3`).
   - For a first release, propose `1.0.0` for a stable public API or `0.1.0` for an early-stage project, and explain the choice.
   - If the latest release is a prerelease, clarify whether this is another prerelease or the stable promotion and follow `managing-changelogs` prerelease rules.
   - A version with a prerelease suffix uses `--prerelease` on GitHub; the proposed stable release does not.

4. Determine the tag naming convention from existing tags and releases (`vX.Y.Z` or `X.Y.Z`). Confirm the proposed tag and release do not already exist:
   ```bash
   git ls-remote --tags origin "refs/tags/$TAG"
   gh release view "$TAG"
   ```
   If either finds an existing tag or release, stop and choose another version with the developer.
5. Present a release review to the developer containing:
   - Repository, `main` SHA, and CI result.
   - OpenSpec finished-but-unarchived proposals and the cleanup recommendation.
   - Summary of changes since the last release, including breaking changes and removals.
   - Proposed version and SemVer rationale, plus the tag name.
6. Ask for explicit approval of the version. Do not edit `CHANGELOG.md` or create a branch until approved. If the developer chooses a different version, use that version and restate the tag.

## 2. Prepare the release PR (after version approval)

1. Start from updated `main` and create a release branch:
   ```bash
   git switch main
   git pull --ff-only origin main
   git switch -c release/vX.Y.Z
   ```
   Use a repository-appropriate branch name if one is conventional, for example `chore/release-vX.Y.Z`.
2. If the developer approved OpenSpec cleanup, archive the flagged finished proposals on this branch with `openspec archive <name> --yes` or the project workflow. Otherwise leave them untouched. Mention the cleanup in the PR body if performed.
3. Update `CHANGELOG.md` following `managing-changelogs`:
   - Convert `## [Unreleased]` into `## [X.Y.Z] - YYYY-MM-DD` at the top of the file. If no `Unreleased` section exists, add a release entry from the curated changes since the previous release.
   - Re-curate the entries for the release: remove maintenance noise and no-ops, merge related changes, add missing references or authors, mark breaking changes `**Breaking:**`, and keep categories in `Changed`, `Added`, `Removed`, `Fixed` order.
   - Use the actual release date in ISO 8601 form (`YYYY-MM-DD`).
   - Update reference-style link definitions: add the new version link using the actual remote URL and the file's existing link strategy; remove or update the old `[Unreleased]` definition. Do not leave both an `Unreleased` heading and a released entry for the same changes.
   - Do not add an `Unreleased` section back; the next PR that needs one will create it.
   - Do not make unrelated edits to the changelog or other files.
4. Run local checks with `quality-checks` and fix everything before committing.
5. Commit and push:
   ```bash
   git add CHANGELOG.md
   # Also stage openspec paths only when cleanup was approved and performed.
   git commit -m "chore(release): vX.Y.Z"
   git push -u origin release/vX.Y.Z
   ```
   Follow the repository's commit convention when it differs.
6. Create the PR with `gh`:
   ```bash
   gh pr create --base main --head release/vX.Y.Z --title "chore(release): vX.Y.Z" --body "<body>"
   ```
   The PR body should include the SemVer rationale, a summary of the release changes, the breaking changes, the CI/check status, and any approved OpenSpec cleanup. Link the changelog section or PR files.
7. Ensure the PR passes:
   - Wait for checks with `gh pr checks <pr> --watch`, or poll `gh pr checks <pr> --json bucket,state,name,link`.
   - Every check must pass before merge. If a fixable formatting, lint, or test failure appears, fix it on the release branch, commit, push, and wait again.
   - If a failure is unrelated to the release or looks flaky, report it to the developer instead of bypassing it.
   - Check `gh pr view <pr> --json mergeable,mergeStateStatus,reviewDecision`. If branch protection requires reviews, ask the developer to review; do not use `--admin`.

## 3. Merge the release PR and validate `main` (after merge approval)

1. Ask for explicit approval to merge the release PR. Include the PR URL, proposed tag, and green check summary. Never merge without that approval.
2. Merge using the repository's allowed/default strategy, for example:
   ```bash
   gh pr merge <pr> --squash --delete-branch
   ```
   Replace `--squash` with the repository's configured method (`--merge` or `--rebase`) if squash is not allowed or not its convention. If the repository uses a merge queue, let it complete and wait for the PR to report merged.
3. Confirm the merge and capture the actual merge commit:
   ```bash
   gh pr view <pr> --json state,mergedAt,mergeCommit,url
   ```
   Use `mergeCommit.oid` as `RELEASE_SHA`. Update local `main` and verify the commit is on `main`:
   ```bash
   git switch main
   git fetch origin main
   git merge --ff-only origin/main
   git merge-base --is-ancestor "$RELEASE_SHA" origin/main
   ```
4. Validate CI on `RELEASE_SHA` with the CI procedure below. If checks are pending, wait. If any check fails, do not publish the release; report the failure and resolve it with a follow-up change before restarting the release validation.
5. Confirm `CHANGELOG.md` at `RELEASE_SHA` contains the approved release heading and entries (for example `git show "$RELEASE_SHA:CHANGELOG.md"`). This commit is the release target even if other PRs land on `main` later.

## 4. Validate release notes with the developer

1. Build the GitHub Release notes from the merged `X.Y.Z` changelog section so the content matches what was approved in the changelog. Start from [assets/release-notes-template.md](assets/release-notes-template.md), removing placeholders and template comments.
   - Include a short, factual description only when it adds context; do not invent claims that are not in the changes.
   - Copy the released categories (`Changed`, `Added`, `Removed`, `Fixed`) in order, omitting empty categories, and keep the changelog wording and breaking-change markers.
   - Include the changelog notice if the release has one.
   - Link to the changelog file at the release tag: `https://github.com/<owner>/<repo>/blob/<tag>/CHANGELOG.md`.
   - Add a compare link when there is a previous tag: `https://github.com/<owner>/<repo>/compare/<previous-tag>...<tag>`. Omit it for a first release.
   - Follow the existing release title convention; default to the tag, usually `vX.Y.Z`.
   - Attach build assets only when the project already has a documented build and asset process. Do not invent packaging steps.
2. Write the notes to a temporary file for `--notes-file`. Present the exact release details to the developer:
   - Tag and target commit (`RELEASE_SHA`)
   - Release title
   - Full release notes body
   - Any assets to upload
3. Ask for explicit approval of the release notes. If the developer requests edits, update the notes and present them again. Do not run `gh release create` until the exact notes are approved.

## 5. Publish the GitHub Release (after release notes approval)

1. Perform final safety checks:
   ```bash
   gh release view "$TAG"
   git ls-remote --tags origin "refs/tags/$TAG"
   git merge-base --is-ancestor "$RELEASE_SHA" origin/main
   ```
   The release and tag must not already exist. `gh release view` exits non-zero when the release is absent, and `git ls-remote --tags` should print nothing for the tag. If either finds an existing release or tag, stop and report it; do not overwrite or delete anything without explicit approval. Confirm the notes file still matches the approved text.
2. Create the release from the validated commit:
   ```bash
   gh release create "$TAG" \
     --target "$RELEASE_SHA" \
     --title "$TITLE" \
     --notes-file "$NOTES_FILE"
   ```
   Add `--prerelease` when the version contains a prerelease suffix. Do not use `--generate-notes`, `--draft`, or `--latest=false` unless the developer asked for them; the approved notes file is the source of truth.
   If the repository requires an annotated or signed tag, create and push that tag using the project's tag workflow, then use `--verify-tag` and omit `--target`; only do this after release notes approval.
3. Verify the published release and report the result:
   ```bash
   gh release view "$TAG" --json url,tagName,isDraft,isPrerelease,targetCommitish,body
   ```
   Confirm the release is published, the tag and target are correct, and the body matches the approved notes. Report the release URL, tag, validated commit SHA, changelog PR URL, CI result, and any OpenSpec cleanup performed.
4. If creation fails, report the error and stop. Do not delete releases, tags, or branches without explicit approval.

## Validate CI on a `main` commit

Use this procedure for current `main` HEAD before proposing a version and for `RELEASE_SHA` after the release PR merges.

1. Resolve the commit SHA. Use `gh api "repos/{owner}/{repo}/commits/main" --jq .sha` for current `main`, or `mergeCommit.oid` from `gh pr view <pr>` for the release merge commit. Verify it is on `main` with `git merge-base --is-ancestor "$SHA" origin/main`.
2. Inspect check runs for the commit:
   ```bash
   gh api --paginate "repos/{owner}/{repo}/commits/$SHA/check-runs" \
     --jq '.check_runs[] | [.status, (.conclusion // "pending"), .name, .html_url] | @tsv'
   ```
3. Inspect legacy commit statuses:
   ```bash
   gh api "repos/{owner}/{repo}/commits/$SHA/status" \
     --jq '{state, statuses: [.statuses[] | {context, state, target_url}]}'
   ```
4. For Actions context and failure logs, inspect workflow runs:
   ```bash
   gh run list --commit "$SHA" --limit 100 --json workflowName,status,conclusion,url
   ```
   Use `gh run watch <run-id> --exit-status` to wait for a pending Actions run.

Pass criteria:

- Every check run has `status` set to `completed` with a conclusion of `success`, `skipped`, or `neutral`.
- When the combined status object has a non-empty `statuses` array, its `state` is `success`.
- An empty `statuses` array with `state: "pending"` is not a pending check; GitHub returns that shape when no legacy statuses exist. Do not block on it.
- Any pending/in-progress check must finish before passing. Any conclusion or state of `failure`, `cancelled`, `timed_out`, `action_required`, `stale`, or `startup_failure` fails validation.

If no check runs, statuses, or workflow runs exist for the commit, report "no CI checks found for `<SHA>`" and ask the developer whether to proceed.
