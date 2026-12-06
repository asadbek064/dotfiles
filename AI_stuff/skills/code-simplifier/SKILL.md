---
name: code-simplifier
description: Post-implementation cleanup pass for recently changed code. Cuts comment bloat and genuinely simplifies logic while preserving behavior. Auto-applies edits, then one summary line.
license: Apache-2.0
metadata:
  author: asadk.dev (Asadbek Karimov)
  version: "1.0"
---

# Code Simplifier

Runs after code is written or changed. Clean up **only the code touched this session** (the current diff). Preserve behavior exactly, apply the edits directly, then print one summary line. No preamble, no questions, no tutorials.

## Cut comment bloat
- Delete comments that restate what the code does.
- No JSDoc / doc-blocks on internal or private functions.
- Keep a comment only for a non-obvious **why** — a gotcha, workaround, or subtle invariant the code can't show. One line max.
- If a name needs a comment to be understood, rename it instead.

## Simplify for real (no superficial patches)
- Guard clauses and early returns over flags + nested conditionals.
- Flatten nesting; keep each function doing one thing.
- Prefer a clear expression (filter/map/collect) over mutation-tracking with `changed`-style flags.
- Extract a small helper only when the same logic repeats (~2–3×); colocate it in the same file.
- Don't add trivial one-line private methods — inline unless actually reused.

## Keep it KISS (don't over-refactor)
This is a solo codebase — optimize for "easy to read next week," not enterprise structure.
- Smallest diff that improves clarity; avoid churn and diff noise.
- Do NOT split into new files, add layers/abstractions, or reorganize modules.
- Don't rename or change signatures of exported/public APIs. Keep changes local.
- No new features, no behavior changes.

## Follow project conventions
Conform to the rules already in Global CLAUDE.md (auto-loaded) — `let` over `const` unless truly constant, `===`, drop `is`/`has` boolean prefixes unless ambiguous, named exports, short variable scope. Don't restate them; just apply them.

## Finish
End with ONE line naming what changed, e.g.:
`Simplified: removed 4 redundant comments, dedup'd log formatting into logResult(), flattened applyMissing's flag loop.`
