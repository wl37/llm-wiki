# wiki ingest — Add Source Documents to the Wiki

## Trigger

User says something like:
- `wiki ingest raw/articles/my-paper.pdf`
- `wiki ingest all` (process all un-ingested sources)
- `ingest this document into my wiki`
- `add this file to my knowledge base`

## Parameters

- **source**: File path (relative to wiki root, or absolute), OR `all` for batch
- **wiki root**: Must be known from context or asked

## Procedure

### 1. Locate the source file

Read the file using appropriate tool based on file type:
- `.md`, `.txt`: `Desktop Commander:read_file` or `Filesystem:read_file`
- `.pdf`: `Desktop Commander:read_file` (it supports PDF text extraction)
- `.docx`: `Desktop Commander:read_file` (it supports DOCX outline mode)
- URL: use `web_fetch`, then save the content as a `.md` file in `raw/articles/`

If the user says `wiki ingest all`:
1. Read `raw/files.log` to find sources with status other than "ingested"
2. List all files in `raw/articles/`, `raw/papers/`, `raw/notes/`
3. Process each un-ingested file one at a time

### 2. Read and understand the source

Read the full content. Then present to the user:

> **Source**: `<filename>`
> **Type**: article / paper / notes / transcript
> **Key takeaways** (3-5 bullets):
> - Takeaway 1
> - Takeaway 2
> - ...
>
> **What should I emphasize?** I can focus on specific aspects, or process
> everything equally. Let me know, or say "proceed" to continue with defaults.

Wait for user confirmation before writing any wiki pages.

### 3. Create a source summary page

Create `wiki/pages/<source-slug>.md`:

```markdown
---
title: "Summary: <Source Title>"
tags: [summary, <domain-tags>]
sources: [<filename>]
created: <YYYY-MM-DD>
updated: <YYYY-MM-DD>
type: summary
---

# <Source Title>

## Source Info
- **File**: `raw/<subdir>/<filename>`
- **Type**: <article/paper/notes>
- **Date**: <if available>
- **Author**: <if available>

## Key Points

<Structured summary of the source's main arguments, findings, or information.
Write in clear prose, not just bullet points. Use wiki-links [[like-this]]
where concepts appear that should be their own pages.>

## Notable Claims

<Any specific claims, data points, or assertions worth tracking. These may
later be cross-referenced or contradicted by other sources.>
```

### 4. Create or update concept/entity pages

For each major concept, entity, or topic mentioned in the source:

**If a page already exists** (`wiki/pages/<concept-slug>.md`):
- Read the existing page
- Add new information from this source
- Add the source to the `sources:` frontmatter list
- Update `updated:` date
- Add cross-references to the new source summary page

**If no page exists yet**:
- Create a new page using the concept or entity template
- For concepts:
  ```markdown
  ---
  title: <Concept Name>
  tags: [concept, <tags>]
  sources: [<source-slug>]
  created: <YYYY-MM-DD>
  updated: <YYYY-MM-DD>
  type: concept
  ---

  # <Concept Name>

  <Definition and explanation, synthesized from available sources.>

  ## Key Aspects

  <Important dimensions of this concept.>

  ## Related Pages
  - [[source-summary-slug]]
  ```

### 5. Backlink audit

After creating/updating pages, scan ALL existing pages in `wiki/pages/` for:
- Mentions of the newly created page titles that should become `[[wiki-links]]`
- Existing pages that should reference the new source but don't

Update those pages to add the links.

### 6. Update index.md

Read `wiki/index.md`, add entries for every new page created:

```
- [[source-slug]] — Summary of <source title>
- [[concept-slug]] — <one-line description>
```

Keep the index alphabetically sorted within each section.

### 7. Update overview.md

Read `wiki/overview.md`. Revise the synthesis to incorporate the new knowledge.
The overview should read like a coherent narrative, not a changelog.

### 8. Update files.log

Update `raw/files.log` — change the source's status to "ingested" and add the
ingested date.

### 9. Log the operation

Append to `wiki/log.md`:

```
## <YYYY-MM-DD HH:MM> — INGEST
- Source: <filename>
- Action: Ingested and compiled into wiki
- Pages created: <list of new page slugs>
- Pages updated: <list of updated page slugs>
- Backlinks added: <count>
```

### 10. Report to user

Summarize what was done:
- Number of pages created and updated
- Key concepts extracted
- Any contradictions with existing wiki content (flag these!)
- Suggest next actions: ingest more sources, or ask questions
