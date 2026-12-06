---
name: changelog
description: Create or update CHANGELOG.md from git commit history in strict Keep a Changelog format (Added/Changed/Fixed, semver, ISO dates, terse single-line bullets). Use this whenever the user asks to update a changelog, initialize a changelog for a project that doesn't have one, write release notes, cut a release, document what changed since the last version, or summarize recent commits for a version bump — even if they don't say "changelog" explicitly.
license: Apache-2.0
metadata:
  author: asadk.dev (Asadbek Karimov)
  version: "1.0"
---

Copyright 2026 Asadbek Karimov

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

# Changelog

Generate the next version's changelog entry by reading git history since the last release, then prepend it to `CHANGELOG.md`. The output style is deliberately terse and technical — this is a developer-facing changelog, not marketing release notes. Never add emoji, headers like "✨ New Features", or customer-friendly rephrasing.

## Workflow

### 1. Find the last release

Read `CHANGELOG.md` in the repo root. Extract the most recent version header, e.g. `## [0.0.6] - 2026-07-09`. This gives you the previous version number and its date.

If there is no `CHANGELOG.md`, create one from `assets/CHANGELOG.template.md` (in this skill's directory) and treat all history as unreleased. Start versioning at `0.1.0` unless the repo has tags suggesting otherwise.

### 2. Collect commits since that release

Prefer tags when they exist — they're exact:

```bash
git describe --tags --abbrev=0        # find last tag, if any
git log <last-tag>..HEAD --pretty=format:"- %s"
```

If there are no tags, fall back to the date from the changelog header:

```bash
git log --since="YYYY-MM-DD" --pretty=format:"- %s"
```

Date-based logs can include commits from the release day itself; check that the first few commits aren't already covered by the previous entry.

If there are no new commits, say so and stop — don't invent an entry.

### 3. Filter noise

Drop commits that don't affect users of the project:

- Merge commits (`Merge branch ...`, `Merge pull request ...`)
- Pure chores: CI config, lint fixes, dependency-bot bumps, `wip`, version-bump commits themselves
- Reverted pairs (a commit and its revert cancel out)

When a commit is ambiguous (e.g. a dependency bump that changes behavior), read the diff with `git show <hash> --stat` before deciding. Keep it if a consumer of the project would notice.

### 4. Categorize

Map each remaining commit to exactly one section, in this order:

- **Added** — new features, APIs, capabilities that didn't exist before
- **Changed** — modified behavior, refactors visible to users, API changes
- **Fixed** — bug fixes, corrections, patches

Optional sections, used only when applicable, after the three above: **Deprecated** (soon-to-be-removed features, noting the removal version), **Removed**, **Security** (vulnerability patches).

Omit any section with no entries. Multiple commits on the same feature collapse into one bullet describing the net result. If the release contains breaking changes, add a `⚠️ **Breaking Changes**` block at the top of the entry, before the sections.

### 5. Pick the version number

Infer the semver bump from the categorized changes:

- **Major** — breaking API changes (rare pre-1.0; use minor instead and note the break)
- **Minor** — anything in Added
- **Patch** — only Changed/Fixed entries

If the bump is ambiguous or the changes look breaking, state your suggested version and reasoning, and ask the user to confirm before writing.

### 6. Write the entry

Prepend the new entry above the previous most-recent version in `CHANGELOG.md` (below the file's intro block). Use today's date in ISO format.

```markdown
## [X.X.X] - YYYY-MM-DD

### Added
- Feature description

### Changed
- What changed

### Fixed
- Bug fix description
```

## Style rules

The full style guide is at `references/CHANGELOG_STYLE.md` in this skill's directory — read it before writing entries. The non-negotiables:

- Single-line bullets, sentence case, no trailing period. No nested bullets, ever.
- Technical and specific: name the feature, API, or component (`Rich-text in-cell editing with style-accurate overlay`), not vague summaries (`Improved editing`). State the failure mode for fixes.
- Start with the subject — what changed, not what was done to it.
- Direct voice. Never "now users can...", "this improves...", "we've added...", or other narration.
- Backticks for code/API references; parenthetical asides only for essential context (limitations, cross-platform notes).
- No PR/issue links unless the fix is meaningless without one.
- No introductory paragraphs inside a version entry, no emoji in entries (the ⚠️ breaking-changes marker is the only exception).

Commit messages are raw material, not final copy — rewrite them into the style above. A commit like `fix: numbers broke when u edit cell` becomes `Cell number formats preserved when editing a value`.

## Example

Input commits:

```
- feat: add in-cell editor with value coercion
- feat: rich text editing overlay matches cell styles
- Merge pull request #42 from dev/editor
- fix numbers broken after editing
- arrow keys now commit edit + move selection
- chore: bump eslint
```

Output entry:

```markdown
## [0.0.6] - 2026-07-09

### Added
- Initial Excel-like in-cell editor with value coercion
- Rich-text in-cell editing with style-accurate overlay

### Changed
- Arrow keys commit an in-cell edit and move the active cell

### Fixed
- Cell number formats preserved when editing a value
```

Note the merge commit and eslint bump were dropped, and every bullet was rewritten into clean technical English.
