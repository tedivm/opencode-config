# Changelog Examples

## Table of Contents

- [Complete changelog](#complete-changelog)
- [Entry anatomy](#entry-anatomy)
- [Curation before and after](#curation-before-and-after)
- [Notices and edge cases](#notices-and-edge-cases)
- [Anti-patterns](#anti-patterns)

## Complete changelog

A valid file with an `Unreleased` section, notices, breaking changes, references, authors, and reference-style links:

```markdown
# Changelog

## [Unreleased]

### Added

- Add `client.cancel()` for in-flight requests ([#421](https://github.com/example/orbit/pull/421)) (Mina Park)

### Fixed

- Retry failed webhook deliveries after timeout ([`b8e4d2a`](https://github.com/example/orbit/commit/b8e4d2a1c3e5f7a9b0d2e4f6a8c0e2f4b6d8a0c2)) (Priya Nair)

## [2.1.0] - 2025-04-02

_If you are upgrading from 1.x, see [UPGRADING.md](UPGRADING.md)._

### Changed

- **Breaking:** Require Node.js 20 or later ([`f0a9c1e`](https://github.com/example/orbit/commit/f0a9c1e7b2d44c2f9b1a8e6d3c5f7a9b0d2e4f61)) (Priya Nair)
- Deprecate `client.sync()` in favor of `client.syncAll()` ([#412](https://github.com/example/orbit/pull/412)) (Jon Bell)

### Added

- Add `client.syncAll()` for batched synchronization ([#409](https://github.com/example/orbit/pull/409)) (Mina Park, Jon Bell)

### Fixed

- Prevent duplicate webhook deliveries after retry ([#418](https://github.com/example/orbit/pull/418)) (Priya Nair)

## [2.0.1] - 2025-03-18

_No user-facing changes._

## [2.0.0] - 2025-03-11

### Removed

- **Breaking:** Remove the legacy v1 REST endpoints ([#377](https://github.com/example/orbit/pull/377)) (Mina Park)

## [1.4.0] - 2025-02-25

### Added

- Add support for PostgreSQL 17 ([`7d13be2`](https://github.com/example/orbit/commit/7d13be2a4c6f8e0d2b4a6c8e0f2d4b6a8c0e2f4a)) (Jon Bell)

[Unreleased]: https://github.com/example/orbit/compare/v2.1.0...HEAD
[2.1.0]: https://github.com/example/orbit/releases/tag/v2.1.0
[2.0.1]: https://github.com/example/orbit/releases/tag/v2.0.1
[2.0.0]: https://github.com/example/orbit/releases/tag/v2.0.0
[1.4.0]: https://github.com/example/orbit/releases/tag/v1.4.0
```

## Entry anatomy

| Part             | Rule                                                    | Example                                                         |
| ---------------- | ------------------------------------------------------- | --------------------------------------------------------------- |
| Bullet           | Unnumbered Markdown list item                           | `- `                                                            |
| Breaking prefix  | Bold, first on the line, only for breaking changes      | `**Breaking:** `                                                |
| Subsystem prefix | Optional; only when the project already uses subsystems | `**Installer:** ` or `**Installer (breaking):** `               |
| Change           | One imperative, self-describing sentence                | `Drop support for Node.js 18`                                   |
| References       | Parenthesized Markdown links after the change           | ``([`53bd922`](https://github.com/owner/name/commit/53bd922))`` |
| Authors          | Separate parenthesized list after references            | `(Alice Meerkat, Milly Moose)`                                  |

Breaking, multi-author, multi-reference line:

```markdown
- **Breaking:** Drop support for Node.js 18 ([#194](https://github.com/owner/name/pull/194), [#198](https://github.com/owner/name/pull/198)) (Alice Meerkat, Milly Moose)
```

## Curation before and after

### Raw history is not a changelog

Raw commits and PR titles:

```text
json-parser 8.0.2 is fixed (#295)
doc: fix dead link to xml-entities (#296)
Bump actions/checkout from v2.3.3 to v2.3.4 (#293)
docs: fix entryWritten example (#294)
Update test framework (#288)
fix: membrane options - misleading error message (#292)
```

Curated entries:

```markdown
### Changed

- Unpin `json-parser` after upstream fix ([#295](https://github.com/owner/name/pull/295))

### Fixed

- Clarify that hyphenated `filter` fields use bracket notation ([#291](https://github.com/owner/name/pull/291))
- Improve error messages for invalid `membrane` options ([#292](https://github.com/owner/name/pull/292))
```

The CI bump, test update, dead-link fix, and example typo are maintenance noise. The remaining changes describe their effect on consumers.

### Merge related changes

Separate commits:

```text
Bump standard from 14.x to 15.x (`a1b2c3d`)
Bump standard from 15.x to 16.x (`e4f5a6b`)
```

One entry:

```markdown
- Bump `standard` from 14.x to 16.x ([`a1b2c3d`](https://github.com/owner/name/commit/a1b2c3d), [`e4f5a6b`](https://github.com/owner/name/commit/e4f5a6b))
```

### Rephrase to the consumer's perspective

| Commit message                                               | Changelog line                                                               |
| ------------------------------------------------------------ | ---------------------------------------------------------------------------- |
| `feat: allow provided config object to extend other configs` | ``- **Breaking:** Support extending config files through the `extends` key`` |
| `refactor!: drop support for Node 6`                         | `- **Breaking:** Drop support for Node.js 6`                                 |
| `docs: correct spelling of CHANGELOG`                        | (exclude as noise)                                                           |
| `feat(lang): add polish language`                            | `- Add Polish translation`                                                   |
| `fix: correct minor typos in code`                           | `- Fix minor typos in code`                                                  |

### Skip no-op changes

If one commit adds a filter and a later commit reverts it before release, leave both out. The changelog describes the net difference between releases, not the path taken to get there.

## Notices and edge cases

### First release

```markdown
## [1.0.0] - 2025-01-15

_First release._
```

Include change groups instead when the user wants the initial feature set documented.

### Release with no user-facing changes

```markdown
## [2.0.1] - 2025-03-18

_No user-facing changes._
```

### Yanked release

Keep the original change list and add a notice:

```markdown
## [1.2.0] - 2025-02-01

_Yanked: use [1.2.1](https://github.com/owner/name/releases/tag/v1.2.1) instead due to a data-loss bug ([#123](https://github.com/owner/name/issues/123))._

### Added

- Add bulk import endpoint ([#120](https://github.com/owner/name/pull/120)) (Alice Meerkat)
```

### Breaking subsystem changes

Use subsystem prefixes only when the project already uses them consistently:

```markdown
### Changed

- **Installer (breaking):** Enable silent mode by default ([`53bd922`](https://github.com/owner/name/commit/53bd922)) (Alice Meerkat)
- **UI:** Tune button colors for accessibility ([#204](https://github.com/owner/name/pull/204)) (Milly Moose)
```

### Prerelease promotion

Roll prerelease changes into a single stable entry when prereleases were not documented:

```markdown
## [3.1.0] - 2025-07-05

### Added

- Add schedule page listing upcoming events ([`59a03a9`](https://github.com/owner/name/commit/59a03a9)) (Alice Meerkat)

### Fixed

- Use localized date formats on schedule page ([`a11eb73`](https://github.com/owner/name/commit/a11eb73)) (Milly Moose)
```

If the prerelease entries were already published, keep them and make the stable entry a notice:

```markdown
## [3.1.0] - 2025-07-05

_Stable release based on [3.1.0-rc.2]._

## [3.1.0-rc.2] - 2025-07-04

### Fixed

- Use localized date formats on schedule page ([`a11eb73`](https://github.com/owner/name/commit/a11eb73)) (Milly Moose)

## [3.1.0-rc.1] - 2025-07-03

### Added

- Add schedule page listing upcoming events ([`59a03a9`](https://github.com/owner/name/commit/59a03a9)) (Alice Meerkat)

[3.1.0]: https://github.com/owner/name/releases/tag/v3.1.0
[3.1.0-rc.2]: https://github.com/owner/name/releases/tag/v3.1.0-rc.2
[3.1.0-rc.1]: https://github.com/owner/name/releases/tag/v3.1.0-rc.1
```

### Updating `Unreleased`

For a new changelog in a PR workflow, start with the title and an `## [Unreleased]` section with no date:

```markdown
# Changelog

## [Unreleased]

### Added

- Add batch export ([#88](https://github.com/owner/name/pull/88)) (Alice Meerkat)
```

A later PR adds its entry to the same section and category. The heading stays `## [Unreleased]` with no version or date, and category order stays `Changed`, `Added`, `Removed`, `Fixed`:

```markdown
## [Unreleased]

### Added

- Add batch export ([#88](https://github.com/owner/name/pull/88)) (Alice Meerkat)
- Add CSV output format ([#92](https://github.com/owner/name/pull/92)) (Milly Moose)

### Fixed

- Escape commas in exported fields ([#94](https://github.com/owner/name/pull/94)) (Alice Meerkat)
```

### Cutting a release from `Unreleased`

Pending changes accumulate under `## [Unreleased]` with no date:

```markdown
## [Unreleased]

### Added

- Add batch export ([#88](https://github.com/owner/name/pull/88)) (Alice Meerkat)
```

At release time, replace the heading with the version and date, re-curate the entries, and add the version definition. Remove or update the old `[Unreleased]` definition to follow the file's convention:

```markdown
## [1.3.0] - 2025-06-01

### Added

- Add batch export ([#88](https://github.com/owner/name/pull/88)) (Alice Meerkat)

[1.3.0]: https://github.com/owner/name/releases/tag/v1.3.0
```

## Anti-patterns

| Anti-pattern                                        | Why it fails                                       | Fix                                             |
| --------------------------------------------------- | -------------------------------------------------- | ----------------------------------------------- |
| Copying `git log --oneline` or PR titles verbatim   | Full of contributor-facing noise and terse wording | Curate, merge, and rewrite for consumers        |
| Using Conventional Commit prefixes in the changelog | Forces readers to decode `feat` and `fix` syntax   | Write plain imperative sentences                |
| Writing a paragraph about one change                | Breaks scanning; duplicates the linked discussion  | Keep one line and link the PR, issue, or commit |
| Listing categories with no items                    | Adds noise and suggests missing content            | Omit empty groups                               |
| Assigning a version or date to unreleased changes   | Neither is known until the release is cut          | Keep them under `## [Unreleased]` with no date  |
| Hiding a breaking change in a polite sentence       | Consumers miss the upgrade risk                    | Start the line with `**Breaking:**`             |
| Marking a release `YANKED` only in git or a tag     | Changelog readers cannot see the release is unsafe | Keep the entry and add a notice                 |
| Fabricating a link to a commit or issue             | Misleads readers and breaks trust                  | Use a real reference or omit references         |
