---
name: managing-changelogs
description: Use when creating, updating, or auditing a project's changelog (CHANGELOG.md), drafting a release entry, or deciding which changes belong in a changelog. Don't use for tagging or publishing releases, writing GitHub Releases, or authoring upgrade guides or announcement posts.
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/opencode-config
---

# Managing Changelogs

A changelog is a curated, human-readable record of notable changes for each released version. It is not a git log, a PR list, a blog post, or release automation. Every line should help someone decide whether to upgrade and what to expect.

## Scope

- Edit and audit the project's changelog file only (`CHANGELOG.md` for new files). Stop after the file is correct.
- Do not tag, commit, push, publish, deploy, create GitHub Releases, or add CI workflows. Leave release mechanics to the user or a release skill.
- Do not add changelog generators, release actions, workflow files, or automation configs.

## Principles

- **Write for consumers.** Describe the impact of a change on the people using the software, not the internal steps taken to make it.
- **Curate, do not dump.** Merge related commits, drop noise and no-ops, and rewrite terse commit messages as readable entries.
- **Communicate risk.** Put breaking changes first, mark them clearly, and call out deprecations.
- **Keep entries short.** A change line is one scannable sentence; link to a commit, PR, issue, or guide for depth.
- **Give every stable release an entry.** Include zero-change releases with a short notice instead of skipping them.

## Format

New changelogs use this structure exactly:

```markdown
# Changelog

## [Unreleased]

### Fixed

- Prevent crash when config file is empty ([#214](https://github.com/owner/name/pull/214)) (Milly Moose)

## [1.1.0] - 2025-03-14

_Optional single-sentence notice._

### Changed

- **Breaking:** Drop support for Node.js 18 ([`53bd922`](https://github.com/owner/name/commit/53bd922)) (Alice Meerkat)
- Deprecate `oldOption` in favor of `newOption` ([#194](https://github.com/owner/name/pull/194)) (Alice Meerkat)

### Added

- Add `createSchedule()` method ([#201](https://github.com/owner/name/pull/201)) (Milly Moose)

### Fixed

- Prevent infinite loop on empty input ([`a1b2c3d`](https://github.com/owner/name/commit/a1b2c3d)) (Alice Meerkat, Milly Moose)

[Unreleased]: https://github.com/owner/name/compare/v1.1.0...HEAD
[1.1.0]: https://github.com/owner/name/releases/tag/v1.1.0
```

### File rules

- Name the file `CHANGELOG.md` at the repository root. Start with `# Changelog`.
- Content after the title is an optional `## [Unreleased]` section for pending changes, followed by zero or more release entries, newest first. Do not add intros, badges, format explanations, or other sections.
- Sort releases by SemVer, latest first, even when a smaller version was published later.
- Release and `Unreleased` headings use reference-style link definitions at the bottom when a URL exists. Long URLs elsewhere may use reference-style links or inline links.

### Release headings

- Format: `## [VERSION] - YYYY-MM-DD`.
- `VERSION` is a SemVer version without a `v` prefix. It corresponds to a git tag with an optional `v` prefix.
- `DATE` is the actual release date in ISO 8601 form (`YYYY-MM-DD`). Do not use the date of the last commit.
- Link the version to its release, tag, or compare page with a reference-style link, for example `[1.1.0]: https://github.com/owner/name/releases/tag/v1.1.0`. Derive repository URLs from the actual remote (`git remote get-url origin`), not from the project name. When no URL exists, use a plain heading `## 1.1.0 - 2025-03-14` and omit the definition.

### Unreleased heading

- Use `## [Unreleased]` as the first section above the latest release for changes that are not released yet. It has no version and no date.
- Add every new in-progress entry there. Never assign a version or date to pending changes.
- Entries under `Unreleased` follow the same change group, writing, reference, and author rules as released entries.
- Link `Unreleased` to the compare view against the latest release tag when the remote supports it, for example `[Unreleased]: https://github.com/owner/name/compare/v1.1.0...HEAD`. Omit the definition when there is no previous release or no URL.
- Do not put a notice under `Unreleased`; notices describe released versions.
- When cutting a release, replace the heading with `## [VERSION] - YYYY-MM-DD`, re-curate its entries, and update the link definitions. Do not leave both an `Unreleased` heading and a released entry with the same changes.

### Release content

A release contains, in order:

1. An optional notice: one italic, single-sentence paragraph immediately after the heading.
2. Zero or more change groups.

Nothing else belongs in a release. Do not add narrative paragraphs, upgrade instructions, screenshots, or sub-sections beyond the category headings. Move that material to a linked document or commit.

### Change groups

Use only these categories, in this order:

1. `### Changed` — changes to existing functionality, including breaking changes and deprecations
2. `### Added` — new functionality, including new documentation for previously undocumented features
3. `### Removed` — removed functionality
4. `### Fixed` — bug fixes, including security fixes

Include only categories that have entries. Each group contains an unnumbered Markdown list with one change per line. An item must be self-describing, as if the category heading were not there.

## Writing entries

### Change lines

```markdown
- [**Breaking:** ]<Imperative, self-describing change>[ ([references])][ (Authors)]
```

- Start with a present-tense imperative verb: `Add`, `Remove`, `Change`, `Fix`, `Deprecate`, `Bump`, `Document`, `Refactor`, and so on.
- Use sentence case. Do not end the change text with a period.
- Keep the change to one concise sentence. Put longer explanations in the linked commit, PR, issue, or upgrade guide.
- Never use Conventional Commit prefixes (`feat:`, `fix(scope):`) or raw commit and PR titles.
- Put deprecations under `### Changed` and start them with `Deprecate`, for example `- Deprecate oldOption in favor of newOption`.
- Put security fixes under `### Fixed` and name the issue or advisory in the change text or reference.

### Breaking changes

- Prefix breaking changes with `**Breaking:**` in bold at the start of the line.
- List breaking changes before all other changes in their category.
- Make the impact clear in the change text itself, for example `- **Breaking:** Remove the legacy export API`.
- If the project consistently uses subsystem prefixes, write `**Subsystem (breaking):**` for a breaking change and `**Subsystem:**` otherwise. Avoid subsystem prefixes unless they are an established convention; they weaken SemVer signaling.
- Ensure the release version reflects the changes under SemVer. Flag a likely mismatch to the user instead of silently changing the version.

### References

- Put references after the change text and before authors, wrapped in parentheses.
- Each reference is a Markdown link. Prefer the best starting point for more information: a PR or issue over a commit, and one PR over a list of commits. Use the commit when no PR or issue exists.
- When more than two references are available, include only the best one. Separate multiple references of the same kind with commas inside one pair of parentheses: `([#194](url), [#195](url))`.
- Supported reference forms:

  | Kind                  | Example                                                            |
  | --------------------- | ------------------------------------------------------------------ |
  | Pull request or issue | `([#194](https://github.com/owner/name/pull/194))`                 |
  | External issue        | `([owner/name#194](https://github.com/owner/name/issues/194))`     |
  | Commit                | ``([`53bd922`](https://github.com/owner/name/commit/<full-sha>))`` |
  | External ticket       | `([JIRA-837](https://tracker.example.com/browse/JIRA-837))`        |

- Display short commit hashes in backticks; link to the full commit URL.
- Never invent a hash, issue number, or URL. If no traceable reference exists, omit references rather than fabricating one.

### Authors

- Put author names after references in a separate parenthesized list: `(Alice Meerkat, Milly Moose)`.
- Use each contributor's preferred public name from git history, the PR, or their profile. Do not guess or invent a name.
- Omit authors when the project has only one contributor, or when no author can be identified.
- For changes authored by a bot, name the person who merged or approved the change.

### Notices

A notice is a single italic sentence placed immediately after the release heading, before any change group. At most one notice per release. Use it only when it clarifies the release status or points to essential reading:

- First release: `_First release._`
- No user-facing changes: `_No user-facing changes._`
- Yanked release: `_Yanked: use 1.2.1 instead._`
- Upgrade guide: `_If you are upgrading: see [UPGRADING.md](UPGRADING.md)._`
- Stable release promoted from a documented prerelease: `_Stable release based on [3.1.0-rc.2]._`

Do not use a notice as a substitute for listing the changes when changes exist. Notice-only entries are for releases with zero changes, first releases, or stable releases that point to their prerelease entries.

## Workflow

### 1. Add pending changes to Unreleased

Use this workflow for work that has not been released, including changelog updates made as part of a PR.

1. Find the project changelog or create `CHANGELOG.md` with `# Changelog` and `## [Unreleased]` when none exists.
2. Ensure `## [Unreleased]` is the first section below the title and any preserved intro. If the file only has released versions, add it above the latest release.
3. Add each logical change as a single entry under the appropriate category in the order listed above. Add or extend category headings as needed; do not create empty categories. Follow the writing rules for imperative wording, breaking changes, deprecations, and security fixes.
4. Add references and authors when they are available. During PR work, the PR number and commit hash may not exist yet; use a real issue or ticket link if available, otherwise omit references rather than inventing them. Missing references and authors can be added after the PR exists or during release curation.
5. Keep the changes under `Unreleased` until a release is cut. Do not assign a version or date. When a project requires a changelog entry for every PR, add one under `Unreleased` for each PR; release curation can remove maintenance-only noise later.

### 2. Prepare a release entry

1. Determine the version and release date from the user or release workflow; ask if either is missing. Do not invent either. If no changelog exists yet, create it first. If `## [Unreleased]` exists, convert it in place: replace its heading with the release version and date, re-curate its entries, and do not leave a duplicate `Unreleased` section behind. If breaking changes are present and the requested version is not a major bump, point out the mismatch before editing.
2. Find the previous release from the changelog headings or from `git tag --sort=-v:refname`. Inspect the changes since that release:
   - `git log --no-merges --format='%h %s (%an)' <previous-tag>..HEAD`
   - `git diff --stat <previous-tag>..HEAD`
   - Read relevant commits, PRs, and issues for context.
     If there is no previous tag, use the previous changelog heading or treat this as the first release.
3. Build the candidate list from the `Unreleased` entries and any missing changes since the previous release. Filter noise, merge related changes, drop no-ops, and rewrite each change in the imperative mood. Categorize the result and mark breaking changes and deprecations.
4. Add references and authors using the rules above. Check that every URL is real and points to the right item.
5. Place the release entry above the previous latest release and below any preserved intro. Add or update its reference-style link definition at the bottom, and remove or update the old `Unreleased` definition.
6. Run the validation checklist before finishing.

### 3. Create a new changelog

1. Check for an existing changelog under another name (`HISTORY.md`, `NEWS.md`, `RELEASES.md`). Update that file instead of creating a competing changelog; use `CHANGELOG.md` for new files.
2. If the project has tagged releases, backfill entries for released versions when asked, working from newest to oldest with the release-entry workflow. Do not invent versions or dates for unreleased work.
3. If the project has no releases yet, create `# Changelog` with an empty `## [Unreleased]` section. Add pending changes under it and convert it to the first release entry when releasing.

### 4. Audit or repair an existing changelog

1. Read the whole file and compare entries against tags and git history where necessary.
2. Fix structural problems first: heading format, dates, SemVer ordering, category names and order, empty sections, missing version links, and misplaced content.
3. Tighten wording where entries are raw commit titles, paragraphs, or missing breaking markers. Preserve accurate historical wording; do not rewrite entries just for style.
4. Add missing stable releases or missing breaking-change disclosures only when git history or release records support them.

### Existing changelog conventions

Existing projects may already follow Keep a Changelog or another convention. Preserve their structure instead of mixing styles in one file:

- A short intro paragraph or format note at the top may stay.
- If the file has no `Unreleased` section, add one at the top when recording the next pending change.
- If the file uses compare links, keep the `[Unreleased]` link current by comparing from the latest release tag to `HEAD`.
- If the file already uses `Deprecated` or `Security` groups, keep using them consistently rather than recategorizing past releases. Do not introduce those groups into a file that uses only the four default categories.
- If the file uses `[YANKED]` markers, keep that convention and update the release body with a notice when appropriate.
- Preserve the file's existing link strategy (release links, compare links, or plain headings) rather than converting it wholesale.

### Prereleases and yanked releases

- Prerelease entries are optional. Skip them for internal test tags that consumers never saw.
- When promoting documented prereleases to a stable release, either roll their changes into one stable entry as if the prereleases never existed, or keep the prerelease entries and make the stable entry a notice-only `_Stable release based on [x.y.z-rc.n]._` entry.
- Never delete an entry for a release that was public. If a release was yanked, keep its change list and add a notice explaining why and where to go instead.

## Curation rules

Include changes that affect consumers of the distributed software:

- New, changed, deprecated, or removed behavior, APIs, options, and supported environments.
- Runtime dependency changes that affect behavior, security, or supported environments.
- Bug fixes and security fixes.
- Refactorings, which can have unintended side effects.
- New documentation for behavior that was previously undocumented.
- Code style changes only when they adopt language features or affect supported runtimes.

Exclude maintenance noise:

- Dotfile, CI, editor, and test-only changes.
- Development-only dependency updates.
- Formatting-only changes and minor documentation typo fixes.
- Commits that cancel each other out through reverts or are superseded before release.
- Duplicate commits for the same logical change; merge them into one entry with the relevant references and authors.

Do not stray far from contributors' original wording; consistency matters, but recognizable entries build trust. When rephrasing vague or overly specific commit messages, describe the effect on consumers. For example, turn "Upgrade json-parser from 2.2.0 to 3.0.1" and "Bump xml-parser" into "Bump `json-parser` from 2.x to 3.x" and "Bump `xml-parser` from 6.x to 8.x".

## Validation checklist

- [ ] `CHANGELOG.md` starts with `# Changelog` and contains only `Unreleased` and release entries, aside from preserved existing conventions.
- [ ] Pending changes are under `## [Unreleased]` at the top with no version and no date; no pending item sits under a released heading.
- [ ] Released entries are ordered by SemVer; heading and date follow `## [VERSION] - YYYY-MM-DD` (or a plain heading when no URL exists).
- [ ] When cutting a release, `Unreleased` was converted rather than duplicated and its link definition was updated.
- [ ] Categories appear in order: `Changed`, `Added`, `Removed`, `Fixed`; no empty groups; only the allowed categories are used.
- [ ] Every change is one imperative, self-describing line with no trailing period and no Conventional Commit prefixes.
- [ ] Breaking changes are prefixed `**Breaking:**` and appear first in their category; deprecations appear under `Changed`.
- [ ] References are valid Markdown links to real items; authors are present for multi-contributor projects and no name or URL is fabricated.
- [ ] At most one italic single-sentence notice appears, immediately after the heading.
- [ ] Version link definitions exist for linked headings and are placed at the bottom.
- [ ] Noise, no-ops, and duplicates are removed; related changes are merged.
- [ ] No commits, tags, pushes, workflow files, or release actions were performed.

## Examples

See [references/examples.md](references/examples.md) for a full sample changelog, entry anatomy, curation before/after examples, and edge cases.
