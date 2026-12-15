# Diagrams

Draw a diagram when the reader needs to see structure or order that prose makes hard to follow: more
than 3 components, a sequence with branches or retries, a state machine, a data model. Otherwise
write prose.

## Pick the type

- Components and dependencies: Mermaid `flowchart LR`. Boxes are modules or services, arrows point
  from the caller to what it calls.
- Order of calls over time: `sequenceDiagram`. Include the failure path when the text discusses it.
- States of one thing: `stateDiagram-v2`, one transition per event, with the event as the label.
- Tables and relations: `erDiagram` with keys and cardinality.

Use Mermaid in Markdown: it renders on GitHub and most viewers, and it lives in the repo as text
that diffs.

## Rules

- One diagram answers one question. Title it with that question or put the question in the sentence
  above it.
- Use the names from the code, so the reader can search for them.
- At most about 12 nodes. Split a larger picture into an overview and one diagram per part.
- Label every arrow whose meaning is not obvious: the call, the message or the event.
- Keep layout and styling default. Color only to mark what changed or what fails.
- Check that it renders: run `npx -y @mermaid-js/mermaid-cli -i file.md -o out.svg` or preview it,
  and fix syntax errors before handing off.

## Example

```mermaid
sequenceDiagram
    participant Web
    participant API
    participant DB
    Web->>API: PATCH /lists/42 (name)
    API->>DB: UPDATE movie_list WHERE id AND owner_id
    alt row updated
        API-->>Web: 200 movie_list
    else no row
        API-->>Web: 404
    end
```
