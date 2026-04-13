# wiki status — Show Wiki Statistics

## Trigger

User says something like:
- `wiki status`
- `how big is my wiki?`
- `show wiki stats`

## Parameters

- **wiki root**: Must be known from context or asked

## Procedure

This is a quick operation — no reference file reading needed, but included
here for completeness.

### 1. Gather stats

Use file listing tools to count:
- Number of files in `wiki/pages/`
- Number of files in `raw/` (recursively across subdirectories)
- Read `raw/files.log` to count ingested vs. un-ingested sources
- Read the last 10 lines of `wiki/log.md` for recent activity

### 2. Present

Format as a concise summary:

> **Wiki**: <topic name from SCHEMA.md>
> **Location**: `<wiki-root>`
>
> **Pages**: <N> wiki pages
> **Sources**: <N> total (<M> ingested, <K> pending)
> **Last activity**: <date and operation from log.md>
>
> **Recent operations**:
> - <last 3-5 log entries, one line each>

### 3. Suggest actions

Based on the stats, suggest:
- If pending sources exist: "You have <K> un-ingested sources. Run `wiki ingest all` to process them."
- If it's been a while since lint: "Consider running `wiki lint` for a health check."
- If few pages relative to sources: "Your wiki might benefit from more concept pages. Try `wiki query` to explore gaps."
