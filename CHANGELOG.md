# Changelog

## [Unreleased]

### Changed

- Route human-facing prose drafting through `glm-5.3-flash` subagents while keeping `deepseek-v4.1-flash` as the default for research, code, and verification
- Update `making-prs` to require an `Unreleased` changelog entry and `create-skill` to focus descriptions on load triggers
- Switch web search and scraping integration from Firecrawl to local DonSeTch and ignore local `projects/`
- Add a rule reserving `deepseek-v4.1-flash-fast` for explicit user requests

### Added

- Add `authoring-diataxis-documentation` skill with Diátaxis workflows, form-specific voice guides, Starlight setup, and preview tooling
- Add `create-release` skill for versioned release planning and publishing
- Add `managing-changelogs` skill for changelog curation and release entries
