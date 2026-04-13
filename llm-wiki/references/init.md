# wiki init — Bootstrap a New Wiki

## Trigger

User says something like:
- `wiki init C:\path\to\wiki "Topic Name"`
- `create a wiki about <topic>`
- `start a new knowledge base for <topic>`

## Parameters

- **path** (required): Absolute Windows path for the wiki root directory
- **topic** (required): Human-readable topic name / domain description

If either is missing, ask the user.

## Procedure

### 1. Validate path

Use `Desktop Commander:list_directory` or `Filesystem:list_directory` to check if the
path exists. If it already contains wiki files, warn the user and ask to confirm
overwrite or pick a different path.

### 2. Create directory structure

Use `Desktop Commander:create_directory` to create:
```
<wiki-root>/
<wiki-root>/raw/
<wiki-root>/raw/articles/
<wiki-root>/raw/papers/
<wiki-root>/raw/notes/
<wiki-root>/wiki/
<wiki-root>/wiki/pages/
<wiki-root>/assets/
```

### 3. Create SCHEMA.md

Write to `<wiki-root>/SCHEMA.md`:

```markdown
---
wiki_root: <absolute-path>
topic: <topic-name>
created: <YYYY-MM-DD>
---

# <Topic Name> — Wiki Schema

## Domain
<One paragraph describing what this wiki covers>

## Conventions
- Pages are flat markdown files in `wiki/pages/`, named with lowercase slug
  (e.g., `transformer-architecture.md`)
- Every page has YAML frontmatter: title, tags, sources, created, updated
- Cross-references use `[[slug]]` double-bracket wiki-link syntax
- Sources in `raw/` are immutable — the LLM never modifies them
- All LLM operations are logged in `wiki/log.md`

## Page Types
- **concept**: A definition or explanation of a key idea
- **entity**: A person, organization, product, or named thing
- **summary**: A summary of a single source document
- **comparison**: Side-by-side analysis of two or more things
- **insight**: A synthesized observation drawn from multiple sources
- **question**: An open question the wiki doesn't yet fully answer
```

### 4. Create wiki/index.md

```markdown
---
title: Index
updated: <YYYY-MM-DD>
---

# <Topic Name> — Wiki Index

> Master table of contents. Every wiki page listed with a one-line summary.

## Pages

_No pages yet. Use `wiki ingest` to add your first source._
```

### 5. Create wiki/overview.md

```markdown
---
title: Overview
tags: [overview, synthesis]
sources: []
created: <YYYY-MM-DD>
updated: <YYYY-MM-DD>
---

# <Topic Name> — Overview

_This overview will evolve as sources are added. It synthesizes everything
the wiki knows into a coherent narrative._

## Current State

No sources have been ingested yet. Add source documents to `raw/` and run
`wiki ingest` to begin building the knowledge base.
```

### 6. Create wiki/log.md

```markdown
# Operation Log

## <YYYY-MM-DD HH:MM> — INIT
- Action: Wiki initialized for "<Topic Name>"
- Wiki root: <path>
- Pages created: index.md, overview.md
```

### 7. Create raw/files.log

```markdown
# Source File Manifest

| File | Status | Ingested | Notes |
|------|--------|----------|-------|
| _(no sources yet)_ | — | — | — |
```

### 8. Confirm to user

Tell the user:
- Wiki created at `<path>`
- Ready to accept sources in `raw/` subdirectories
- Next step: copy/move source files into `raw/articles/`, `raw/papers/`, or `raw/notes/`,
  then say `wiki ingest <filename>` or `wiki ingest all`
