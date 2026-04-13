# wiki update — Revise Existing Pages

## Trigger

User says something like:
- `wiki update <page-slug> with new info about X`
- `update the wiki — X has changed`
- `wiki update` (general refresh)
- `this page is outdated, fix it`

## Parameters

- **page** (optional): Specific page slug to update, or omit for general sweep
- **info**: What changed or what new information to incorporate
- **wiki root**: Must be known from context or asked

## Procedure

### 1. Read current state

Read the target page(s). If no specific page is named, read `wiki/index.md`
to find pages related to the user's topic.

### 2. Identify what needs to change

Compare the existing content against the new information. Classify changes:

- **Addition**: New information not previously covered
- **Correction**: Existing claim is wrong or outdated
- **Contradiction**: New info conflicts with existing content — don't silently
  overwrite; flag both versions

### 3. Show diffs before writing

Present the proposed changes to the user:

> **Page**: `[[page-slug]]`
>
> **Current**: "<existing text>"
>
> **Proposed**: "<new text>"
>
> **Reason**: <why this change — new source, correction, etc.>
>
> Proceed with this change? (yes / modify / skip)

**Never write without showing the diff first.**

### 4. Apply changes

If approved:
- Update the page content
- Update `updated:` date in frontmatter
- Add new source to `sources:` if applicable
- If a correction, add a note: `> ⚠️ Updated <date>: Previously stated X, corrected to Y per [[source]].`

### 5. Sweep related pages

After updating one page, check if the same stale claim appears in other pages.
Read pages that share tags or cross-reference the updated page. Update them too
(with diffs shown for each).

### 6. Update overview.md

If the changes are substantive, revise `wiki/overview.md` to reflect the
updated understanding.

### 7. Log the operation

Append to `wiki/log.md`:

```
## <YYYY-MM-DD HH:MM> — UPDATE
- Pages updated: <list of slugs>
- Type: addition / correction / contradiction
- Source: <what prompted the update>
- Sweep: <N additional pages checked, M updated>
```
