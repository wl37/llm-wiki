# wiki query — Ask the Wiki a Question

## Trigger

User says something like:
- `wiki query what is X?`
- `what does my wiki say about X?`
- `ask the wiki about X`
- `wiki q <question>`

## Parameters

- **question**: The natural language question
- **wiki root**: Must be known from context or asked

## Procedure

### 1. Read the index

Read `wiki/index.md` to get the full table of contents. This tells you what
pages exist and what they cover.

### 2. Identify relevant pages

Based on the question and the index entries, decide which pages to read.
Typically 2-8 pages are relevant. Read them all using file tools.

Also read `wiki/overview.md` for high-level context.

### 3. Synthesize an answer

Write an answer that:
- **Draws ONLY from wiki content** — never answer from general knowledge or memory
- **Cites wiki pages** using `[[page-slug]]` notation
- **Notes gaps** — if the wiki doesn't fully answer the question, say so explicitly
- **Flags contradictions** — if different sources/pages disagree, present both views
- **Is concise** — answer the question directly, then provide supporting detail

### 4. Offer to save

After answering, offer:

> "Would you like me to save this answer as a wiki page? It could be useful as
> a synthesized reference on this topic."

If yes:
- Create `wiki/pages/<answer-slug>.md` with type `insight` or `question`
- Add it to `wiki/index.md`
- Run a quick backlink scan and add cross-references
- Log the operation

### 5. Log the query

Append to `wiki/log.md`:

```
## <YYYY-MM-DD HH:MM> — QUERY
- Question: <the question>
- Pages consulted: <list of page slugs read>
- Answer saved: yes/no
```

## Important Rules

- **NEVER answer from training knowledge.** If the wiki doesn't contain the
  information, say: "The wiki doesn't have information on this yet. Would you
  like me to search the web and ingest a source on this topic?"
- **Read before answering.** Always read the actual page files — don't rely
  on cached knowledge from earlier in the conversation, as pages may have
  been updated.
- **Cross-wiki queries:** If the user asks a question that spans multiple
  wikis, read from both and synthesize. Make clear which wiki each piece of
  information comes from.
