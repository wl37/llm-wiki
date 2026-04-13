---
name: llm-wiki
description: >
  Build, maintain, and query personal LLM-powered knowledge bases (wikis) from local files.
  Implements Karpathy's LLM Wiki pattern — the LLM compiles raw sources into a persistent,
  cross-linked markdown wiki that compounds over time, instead of re-deriving answers from
  scratch like RAG. Use this skill whenever the user mentions: wiki init, wiki ingest,
  wiki query, wiki lint, wiki update, wiki status, knowledge base, llm wiki, personal wiki,
  "build a wiki from my files", "create a knowledge base", "ingest this document",
  "what does my wiki say about", or any request to build, maintain, or query a structured
  knowledge base from local documents (PDFs, Word docs, text files, markdown).
  Also trigger when the user says "wiki" followed by any operation name.
---

# LLM Wiki — Personal Knowledge Base Skill

Build and maintain Karpathy-style LLM wikis from local documents. The LLM compiles raw
sources into durable, cross-linked markdown pages. Knowledge compounds over time instead
of being re-derived on every question.

## Core Concept

- **You own**: sourcing raw material, asking good questions, steering direction
- **The LLM owns**: all reading, writing, cross-referencing, filing, and bookkeeping

## Architecture — Three Layers

Every wiki follows this structure on the user's local filesystem:

```
<wiki-root>/
├── SCHEMA.md          # Domain description, conventions, wiki root path
├── raw/               # Immutable source documents (user manages)
│   ├── articles/
│   ├── papers/
│   ├── notes/
│   └── files.log      # Manifest of all raw sources with status
├── wiki/              # LLM-maintained compiled knowledge
│   ├── index.md       # Master table of contents — every page, one-line summary
│   ├── log.md         # Append-only operation log (every action recorded)
│   ├── overview.md    # Evolving high-level synthesis of everything known
│   └── pages/         # All wiki pages, flat, slug-named
│       └── *.md       # concept-name.md, entity-name.md, etc.
└── assets/            # Images, diagrams, attachments
```

## File Access — CRITICAL

This skill runs in the Claude desktop app, NOT Claude Code. All file operations MUST use
the available MCP tools for the user's local filesystem. Use these tools in order of
preference:

1. **Desktop Commander** tools: `read_file`, `write_file`, `list_directory`,
   `create_directory`, `edit_block` — these work on the user's Windows filesystem
2. **Filesystem** tools: `read_file`, `read_multiple_files`, `write_file`,
   `list_directory`, `create_directory` — these operate on the user's computer
3. **Windows-MCP:FileSystem** — supports read, write, copy, move, delete, list, search, info

Before any operation, use `Filesystem:list_allowed_directories` to check access.
If the wiki root is outside allowed directories, inform the user and suggest an
accessible location.

Always use **absolute paths** (e.g., for Windows `C:\Users\USERNAME\Documents\wikis\my-topic`).

## Operations

When the user invokes a wiki operation, read the corresponding reference file for
detailed instructions:

| User says | Operation | Reference |
|-----------|-----------|-----------|
| `wiki init <path> <topic>` | Create a new wiki | Read `references/init.md` |
| `wiki ingest <source>` | Add a source document | Read `references/ingest.md` |
| `wiki query <question>` | Ask the wiki a question | Read `references/query.md` |
| `wiki lint` | Health audit | Read `references/lint.md` |
| `wiki update` | Revise pages with new info | Read `references/update.md` |
| `wiki status` | Show wiki stats | Read `references/status.md` |

### Quick Reference (act on these directly without reading reference files)

**wiki status**: List directory, count pages in `wiki/pages/`, count sources in `raw/`,
show last 5 lines of `wiki/log.md`.

**wiki list**: Show the contents of `wiki/index.md`.

## Multi-Wiki Support

Users can have multiple wikis at different paths. The skill must always know WHICH wiki
to operate on. Rules:

1. If the user says `wiki init ./Documents/ai-research "AI Research"`,
   use that path.
2. If the user says `wiki ingest <file>` without specifying a wiki path, ask which wiki
   to target, OR check if there's a "last used wiki" mentioned earlier in the conversation.
3. Always confirm the wiki root path before writing anything.

## Page Format

Every wiki page in `wiki/pages/` uses this format:

```markdown
---
title: Page Title
tags: [tag1, tag2]
sources: [source-slug-1, source-slug-2]
created: YYYY-MM-DD
updated: YYYY-MM-DD
---

# Page Title

Content with [[wiki-links]] to other pages using double-bracket syntax.

## Related Pages

- [[related-page-slug]]
```

## Logging — Non-Negotiable

**Every operation** appends to `wiki/log.md`. Format:

```
## YYYY-MM-DD HH:MM — <OPERATION>
- Action: <what was done>
- Pages affected: <list>
- Sources: <if applicable>
```

## Key Behaviors

- **Never answer from memory** during wiki query — always read the wiki first
- **Always offer to save** good query answers back as new wiki pages
- **Surface takeaways first** during ingest — ask what to emphasize before writing
- **Show diffs** before updating existing pages
- **Cite sources** — every claim links back to a source via `[[source-slug]]`
- **Maintain bidirectional links** — after creating/updating any page, scan for
  pages that should cross-reference it

## Source Ingestion — File Types

The skill handles these source types in `raw/`:

| Type | How to read |
|------|------------|
| `.md`, `.txt` | Read directly with file tools |
| `.pdf` | Use `Desktop Commander:read_file` (supports PDF extraction) or read via Claude's computer if uploaded |
| `.docx` | Use `Desktop Commander:read_file` (supports DOCX outline mode) |
| `.html` | Read directly, extract text content |
| URLs | Use `web_fetch` to retrieve, then save to `raw/` as `.md` |

For PDFs and DOCX files, extract the text content first, then process it the same
way as any other source.
