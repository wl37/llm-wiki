# llm-wiki

![License](https://img.shields.io/badge/license-MIT-green)
![Platform](https://img.shields.io/badge/platform-Claude%20Desktop-blue)
![Type](https://img.shields.io/badge/type-Claude%20App%20Skill-blueviolet)
[![Inspired by Karpathy](https://img.shields.io/badge/inspired%20by-Karpathy%27s%20LLM%20Wiki-orange)](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f)

A Claude Desktop App Skill that builds and maintains **Karpathy-style personal knowledge wikis** from your local files. Instead of re-searching raw documents on every question (RAG), Claude **compiles** your sources into a persistent, cross-linked markdown wiki that grows smarter over time.

> *"The LLM is not just a search engine over your files — it's a librarian who reads, files, cross-references, and synthesizes. The wiki compounds. RAG doesn't."*

---

## Prerequisites

Before using this skill, ensure **all three** of the following are set up in Claude Desktop:

1. **Claude Desktop app** — [download here](https://claude.ai/download)

2. **Local connector enabled** — In Claude Desktop: Settings → Connections → toggle on local tools. Without this, Claude cannot access the filesystem.

3. **At least one filesystem MCP tool** — choose one:

   | Tool | Best for | Install guide |
   |------|----------|---------------|
   | [Desktop Commander](https://github.com/wonderwhy-er/DesktopCommanderMCP) | Windows & macOS (recommended) | See repo README |
   | [Filesystem MCP](https://github.com/modelcontextprotocol/servers/tree/main/src/filesystem) | Cross-platform official server | See repo README |
   | Windows-MCP FileSystem | Windows only | Built into Windows-MCP |

   The MCP tool must have **read/write access** to the directory where you want to store your wiki.

> Without a local connector and filesystem MCP tool, Claude cannot read or write wiki files.

---

## Installation

### Option A — Automated (recommended)

```bash
# macOS / Linux
curl -fsSL https://raw.githubusercontent.com/wl37/llm-wiki/main/install.sh | bash
```

```powershell
# Windows PowerShell
irm https://raw.githubusercontent.com/wl37/llm-wiki/main/install.ps1 | iex
```

> **Restricted execution policy?** Run this first:
> `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`

### Option B — Manual copy

After cloning or downloading, copy only the `llm-wiki/` subfolder (not the whole repo):

```bash
# macOS
cp -r llm-wiki/llm-wiki ~/Library/Application\ Support/Claude/user_skills/

# Linux
cp -r llm-wiki/llm-wiki ~/.config/Claude/user_skills/
```

```powershell
# Windows
Copy-Item -Recurse llm-wiki\llm-wiki "$env:APPDATA\Claude\user_skills\"
```

### Option C — Git clone + symlink (easiest to update later)

Clone the repo anywhere, then symlink the skill subfolder so `git pull` instantly updates it:

```bash
# macOS / Linux
git clone https://github.com/wl37/llm-wiki ~/repos/llm-wiki
ln -s ~/repos/llm-wiki/llm-wiki ~/Library/Application\ Support/Claude/user_skills/llm-wiki
# Linux: use ~/.config/Claude/user_skills/llm-wiki instead
```

```powershell
# Windows (run as Administrator)
git clone https://github.com/wl37/llm-wiki "$HOME\repos\llm-wiki"
New-Item -ItemType Junction -Path "$env:APPDATA\Claude\user_skills\llm-wiki" `
    -Target "$HOME\repos\llm-wiki\llm-wiki"
```

Update anytime by running `git pull` in your cloned repo folder.

After installing, **restart Claude Desktop** — skills are loaded at startup.

---

## Quick Start

1. Open Claude Desktop and start a new conversation
2. Initialize a wiki:
   ```
   wiki init C:\Users\YourName\Documents\wikis\ai-research "AI Research"
   ```
3. Copy some documents (PDF, DOCX, TXT, MD) into the wiki's `raw/` folder
4. Ingest them:
   ```
   wiki ingest all
   ```
5. Ask a question:
   ```
   wiki query what are the main differences between transformers and RNNs?
   ```
6. Check status:
   ```
   wiki status
   ```

---

## Command Reference

| Command | Description |
|---------|-------------|
| `wiki init <path> "Topic"` | Create a new wiki at the given path |
| `wiki ingest <file>` | Compile a source file into the wiki |
| `wiki ingest all` | Compile all un-ingested sources in `raw/` |
| `wiki query <question>` | Ask the wiki a question (answers cite sources) |
| `wiki lint` | Health audit — broken links, orphans, stale pages |
| `wiki update <page> with <info>` | Revise an existing wiki page |
| `wiki status` | Page count, source count, recent operations |

---

## Repository Structure

```
llm-wiki/                  ← GitHub repo root
├── llm-wiki/              ← the Claude skill (install this folder)
│   ├── SKILL.md           # Skill definition read by Claude
│   └── references/        # Detailed per-operation instructions
│       ├── init.md
│       ├── ingest.md
│       ├── query.md
│       ├── lint.md
│       ├── update.md
│       └── status.md
├── install.sh             # macOS/Linux one-command installer
├── install.ps1            # Windows one-command installer
├── CONTRIBUTING.md
├── LICENSE
└── .github/
    └── ISSUE_TEMPLATE/
```

The `llm-wiki/` subfolder is what gets installed into Claude's skills directory.

---

## Wiki Architecture

Each wiki is a three-layer directory structure on your local filesystem:

```
<wiki-root>/
├── SCHEMA.md          # Domain description, conventions, wiki root path
├── raw/               # Your source documents (you manage this)
│   ├── articles/
│   ├── papers/
│   ├── notes/
│   └── files.log      # Manifest: every source + ingestion status
├── wiki/              # Claude-maintained compiled knowledge
│   ├── index.md       # Master table of contents
│   ├── log.md         # Append-only operation log
│   ├── overview.md    # High-level synthesis of everything known
│   └── pages/         # All wiki pages, flat, slug-named
│       └── *.md       # e.g., transformer-architecture.md
└── assets/            # Images, diagrams, attachments
```

Every wiki page uses YAML frontmatter + bidirectional `[[wiki-links]]`:

```markdown
---
title: Transformer Architecture
tags: [deep-learning, attention, nlp]
sources: [attention-is-all-you-need]
created: 2026-04-13
updated: 2026-04-13
---

# Transformer Architecture

Content with [[wiki-links]] to other pages.

## Related Pages
- [[attention-mechanism]]
- [[bert-overview]]
```

---

## How It Compares to RAG

| | LLM Wiki (this skill) | Traditional RAG |
|--|----------------------|-----------------|
| **Knowledge form** | Compiled, cross-linked markdown pages | Raw document chunks in a vector store |
| **Compounds over time** | Yes — each ingest enriches existing pages | No — re-searches from scratch each time |
| **Offline / local** | Fully local, no external APIs needed | Often requires embedding API + vector DB |
| **Human-readable** | Plain markdown files you can read and edit | Opaque vector embeddings |
| **Query speed** | Fast (Claude reads 2–8 pages) | Fast (vector search) |
| **Contradiction detection** | Yes — `wiki lint` surfaces contradictions | No |

---

## Multi-Wiki Support

You can maintain separate wikis for different domains:

```
wiki init C:\Users\YourName\Documents\wikis\cooking "Cooking & Recipes"
wiki init C:\Users\YourName\Documents\wikis\work "Work Knowledge Base"
wiki init C:\Users\YourName\Documents\wikis\research "Research Papers"
```

Claude will always confirm which wiki to target before writing anything.

---

## Supported Source Types

| Type | How Claude reads it |
|------|---------------------|
| `.md`, `.txt` | Direct file read |
| `.pdf` | Desktop Commander PDF extraction |
| `.docx` | Desktop Commander DOCX outline mode |
| `.html` | Direct read, text extraction |
| URLs | `web_fetch`, saved to `raw/` as `.md` |

---

## Inspired By

- [Andrej Karpathy's LLM Wiki Gist](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) (April 2026) — the original concept
- [kfchou/wiki-skills](https://github.com/kfchou/wiki-skills) — Claude Code plugin implementation
- [lewislulu/llm-wiki-skill](https://github.com/lewislulu/llm-wiki-skill) — Agent Skill implementation

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to report bugs, suggest features, and submit PRs.

## License

[MIT](LICENSE)
