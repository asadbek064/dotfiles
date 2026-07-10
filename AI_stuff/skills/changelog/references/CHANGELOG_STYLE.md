# Changelog Style Guide

A simple, clean changelog format that prioritizes clarity over verbosity.

---

## Core Principles

1. **For humans, not machines** — Write for users, not git history dumps
2. **Simple and scannable** — One line per entry, clear categories
3. **Technical specificity** — Name the feature, describe the behavior
4. **Consistent structure** — Same format every release
5. **Curated, not comprehensive** — Notable changes only, skip noise

---

## Format Specification

### Version Header

```markdown
## [X.Y.Z] - YYYY-MM-DD
```

- **Version**: Semantic versioning (`MAJOR.MINOR.PATCH`)
- **Date**: ISO 8601 format (`YYYY-MM-DD`)
- **Order**: Reverse chronological (newest first)

### Categories

Use exactly three categories in this order:

```markdown
### Added
- New features and capabilities

### Changed
- Modifications to existing behavior

### Fixed
- Bug fixes and corrections
```

**Optional categories** (use only when applicable):
- `### Deprecated` — Soon-to-be removed features
- `### Removed` — Now removed features
- `### Security` — Vulnerability patches

### Entry Format

```markdown
- Single line, no trailing period
- Sentence case (first word capitalized)
- Technical specificity without elaboration
- Backticks for code/API references
- Parentheticals for essential context only
```

---

## Writing Guidelines

### Do's

✅ **Start with the subject** — What changed, not what was done to it
```markdown
- Arrow keys commit an in-cell edit and move the active cell
```

✅ **Be technically specific**
```markdown
- Cell borders reworked to center on gridlines with full pattern support
```

✅ **Include limitations when relevant**
```markdown
- Initial Excel-like in-cell editor (formula evaluation not yet supported)
```

✅ **Use parentheticals for cross-platform notes**
```markdown
- Additive (Ctrl/Cmd+click) header selection
```

✅ **State the failure mode for fixes**
```markdown
- Table style background not painting on cells without explicit fill
```

### Don'ts

❌ **Marketing language**
```markdown
- Improved search performance dramatically
- Amazing new feature for better productivity
```

❌ **Vague descriptions**
```markdown
- Fixed various bugs
- Improved rendering
- Updated dependencies
```

❌ **Narrative explanations**
```markdown
- We've added a feature that allows users to now transform groups
- This change improves the way borders are drawn so they look better
```

❌ **Internal-only changes**
```markdown
- Refactored utils module
- Moved components to shared folder
- Updated ESLint config
```

❌ **Multi-line entries**
```markdown
- Added a new editor that supports rich text editing with multiple
  styles and formatting options that users can customize
```

---

## Examples

### Good Entries

| Entry | Why It Works |
|-------|--------------|
| `Arrow keys commit an in-cell edit and move the active cell` | Specific action + result, 9 words |
| `Cell borders reworked to center on gridlines with full pattern support` | What changed + technical scope |
| `Free-transform group clamped against the boundary at edges` | Clear constraint in 8 words |
| `Table style background not painting on cells without explicit fill` | Bug described precisely |
| `Shared edge-auto-panner engine for viewport navigation` | Component + purpose, 7 words |

### Bad → Better

| Bad | Better |
|-----|--------|
| `We've improved the arrow key behavior so that now when users press arrow keys while editing a cell, it will commit the edit and then navigate` | `Arrow keys commit an in-cell edit and move the active cell` |
| `Fixed a bunch of rendering issues with cell borders` | `Cell borders reworked to center on gridlines with full pattern support` |
| `Added a really cool new feature that allows users to transform groups of objects` | `Free-transform group clamped against the boundary at edges` |
| `Resolved an issue where table styles weren't working correctly` | `Table style background not painting on cells without explicit fill` |
| `Refactored the entire panning system to use a shared engine approach` | `Shared edge-auto-panner engine for viewport navigation` |

---

## Templates

### Standard Template

```markdown
# Change Log

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/)
and this project adheres to [Semantic Versioning](https://semver.org/).

## [X.Y.Z] - YYYY-MM-DD

### Added
- New feature description

### Changed
- Existing behavior modification

### Fixed
- Bug fix description
```

### Minimal Template

```markdown
## [X.Y.Z] - YYYY-MM-DD

### Added
- 

### Changed
- 

### Fixed
- 
```

### With Breaking Changes

```markdown
## [X.Y.Z] - YYYY-MM-DD

⚠️ **Breaking Changes**
- Breaking change description

### Added
- 

### Changed
- 

### Fixed
- 
```

---

## Git Workflow

### 1. Find Last Release

```bash
# Get last tag
git describe --tags --abbrev=0

# Get date of last tag
git log -1 --format=%ai $(git describe --tags --abbrev=0)
```

### 2. Scan Commits

```bash
# All commits since last release
git log $(git describe --tags --abbrev=0)..HEAD --oneline

# With categorization hints
git log $(git describe --tags --abbrev=0)..HEAD --pretty=format:"%h | %ad | %s" --date=short
```

### 3. Categorize by Pattern

```bash
# Features (Added)
git log ... --grep="^feat" --oneline
git log ... --grep="\b(add|create|implement)\b" -i --oneline

# Fixes (Fixed)
git log ... --grep="^fix" --oneline
git log ... --grep="\b(fix|resolve|patch)\b" -i --oneline

# Changes (Changed)
git log ... --grep="^chore" --oneline
git log ... --grep="\b(update|modify|refactor)\b" -i --oneline
```

### 4. Filter Noise

```bash
# Exclude merge commits
git log ... --no-merges

# Exclude CI/chore/test commits
git log ... --grep="^(ci|test|chore|build):" --invert-grep
```

### 5. Quick Generation

```bash
# Generate skeleton
NEW_VERSION="0.0.7"
LAST_TAG=$(git describe --tags --abbrev=0)
TODAY=$(date +%Y-%m-%d)

echo "## [$NEW_VERSION] - $TODAY"
echo ""
echo "### Added"
git log $LAST_TAG..HEAD --no-merges --grep="^feat\|add\|create" --pretty=format:"- %s"
echo ""
echo "### Changed"
git log $LAST_TAG..HEAD --no-merges --grep="^chore\|update\|refactor" --pretty=format:"- %s"
echo ""
echo "### Fixed"
git log $LAST_TAG..HEAD --no-merges --grep="^fix\|resolve\|patch" --pretty=format:"- %s"
```

---

## Special Cases

### Pre-release Versions

```markdown
## [1.0.0-beta.1] - 2024-01-15
```

### Security Fixes

```markdown
### Security
- Patch XSS vulnerability in comment rendering
```

### Deprecations

```markdown
### Deprecated
- Legacy API endpoint `/v1/users` (removed in 2.0.0)
```

### Empty Categories

If a category has no entries, omit it entirely:

```markdown
## [1.2.3] - 2024-01-15

### Added
- New export functionality

### Fixed
- Date formatting in UTC timezones
```

---

## Maintenance Workflow

1. **Write per-release**, not per-commit
2. **Curate entries** — group related commits, skip noise
3. **Review before release** — ensure clarity and accuracy
4. **Never edit released entries** — fix mistakes in new versions
5. **Tag releases** — `git tag -a v1.2.0 -m "Release v1.2.0"`

---

## Quick Reference

| Element | Format |
|---------|--------|
| Version | `## [X.Y.Z]` |
| Date | `YYYY-MM-DD` |
| Categories | `### Added`, `### Changed`, `### Fixed` |
| Bullets | `- ` (hyphen + space) |
| Code refs | `` `backticks` `` |
| Punctuation | No trailing periods |
| Length | One line per entry |

---

## Resources

- [Keep a Changelog](https://keepachangelog.com/)
- [Semantic Versioning](https://semver.org/)
