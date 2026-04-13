# Contributing to llm-wiki

Thanks for your interest in improving this skill!

## What contributions are welcome

- **Bug fixes** — a skill operation produces wrong behavior or Claude doesn't follow the procedure correctly
- **Reference improvements** — clearer steps, better examples, edge case handling in any `references/*.md` file
- **SKILL.md improvements** — better trigger phrases, clearer operation dispatch, improved page format examples
- **Install script fixes** — path detection bugs, new OS support, error handling
- **Documentation** — README clarity, typos, better Quick Start examples

## What to avoid

- Changing the core wiki architecture (three-layer structure, page format, log format) — this would break existing wikis
- Adding external dependencies to the skill itself (it must work with just MCP tools)
- Changing `SKILL.md` frontmatter fields (`name`, `description`) without a very good reason — this affects how Claude finds the skill

## How to contribute

1. Fork the repo and create a branch: `git checkout -b fix/your-fix-name`
2. Make your changes
3. Test manually (see below)
4. Open a PR against `main` with a clear description of what changed and why

## Testing a change

Since this is a skill (not code), testing is manual:

1. Copy your modified `llm-wiki` folder to your Claude skills directory:
   - macOS: `~/Library/Application Support/Claude/user_skills/`
   - Windows: `%APPDATA%\Claude\user_skills\`
2. Restart the Claude desktop app
3. Test each operation you changed: `wiki init`, `wiki ingest`, `wiki query`, `wiki lint`, `wiki update`, `wiki status`
4. Check that `wiki/log.md` is updated after each operation

## File format rules

Reference files (`references/*.md`) should follow the existing structure:
- `## Trigger` — what the user says to invoke this operation
- `## Parameters` — inputs the operation accepts
- `## Procedure` — numbered steps Claude follows

## Issue labels

- `bug` — skill operation doesn't work as documented
- `enhancement` — new operation or improved behavior
- `docs` — README, reference file, or comment improvements
