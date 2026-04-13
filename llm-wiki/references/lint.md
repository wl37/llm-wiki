# wiki lint — Health Audit

## Trigger

User says something like:
- `wiki lint`
- `check my wiki for issues`
- `audit the wiki`
- `wiki health check`

## Parameters

- **wiki root**: Must be known from context or asked

## Procedure

### 1. Read all wiki pages

Read `wiki/index.md`, `wiki/overview.md`, and every file in `wiki/pages/`.

### 2. Run checks

Perform these checks in order, categorized by severity:

#### 🔴 Errors (must fix)
- **Broken wiki-links**: `[[slug]]` references where `wiki/pages/<slug>.md` doesn't exist
- **Missing frontmatter**: Pages without the required `title`, `tags`, `sources`, `created`, `updated` fields
- **Orphan sources**: Files in `raw/` that appear in `files.log` as "ingested" but no wiki page references them
- **Index drift**: Pages that exist in `wiki/pages/` but are missing from `wiki/index.md`, or index entries pointing to non-existent pages

#### 🟡 Warnings (should fix)
- **Stale pages**: Pages whose `updated` date is significantly older than newer sources that mention the same topic
- **Contradictions**: Claims in one page that conflict with claims in another (look for opposing statements about the same entity/concept)
- **Thin pages**: Pages with fewer than 3 sentences of substantive content
- **Missing cross-references**: Pages that discuss the same topic but don't link to each other

#### 🔵 Info (nice to fix)
- **Orphan pages**: Pages with no incoming `[[wiki-links]]` from other pages
- **Tag inconsistency**: Similar tags used inconsistently (e.g., `ai` vs `artificial-intelligence`)
- **Missing page opportunities**: Concepts mentioned in multiple pages that don't have their own dedicated page yet
- **Un-ingested sources**: Files in `raw/` that haven't been ingested yet

### 3. Write lint report

Create `wiki/pages/lint-<YYYY-MM-DD>.md`:

```markdown
---
title: "Lint Report — <YYYY-MM-DD>"
tags: [lint, maintenance]
sources: []
created: <YYYY-MM-DD>
updated: <YYYY-MM-DD>
type: lint-report
---

# Wiki Lint Report — <YYYY-MM-DD>

## Summary
- Total pages: <N>
- Total sources: <N>
- 🔴 Errors: <N>
- 🟡 Warnings: <N>
- 🔵 Info: <N>

## 🔴 Errors

<List each error with the affected page and a concrete fix suggestion>

## 🟡 Warnings

<List each warning with context>

## 🔵 Info

<List informational items>

## Suggested Actions

1. <Most impactful fix>
2. <Second most impactful>
3. ...
```

### 4. Offer to fix

After presenting the report, offer:

> "Would you like me to fix the errors now? I can:
> - Fix broken links and missing frontmatter
> - Update the index to match actual pages
> - Create stub pages for missing link targets
>
> Warnings and info items require judgment — I'll address those one at a time
> if you'd like."

### 5. Log the operation

Append to `wiki/log.md`:

```
## <YYYY-MM-DD HH:MM> — LINT
- Errors found: <N>
- Warnings found: <N>
- Info items: <N>
- Report: [[lint-<YYYY-MM-DD>]]
```
