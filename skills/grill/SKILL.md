---
name: grill
description: Question the user about the decisions a task leaves open, before any code, and turn the answers into a brief the user approves. Use when a request leaves open choices that change the result (behavior, scope, data model, interface, look), when the user says "grill me" or asks to be questioned, or when the workflow skill finds open decisions.
---

# Grill

Ask about decisions, never about facts. The user should answer a round in one line.

## Before asking

- Read the project's instructions, docs and the code the task touches. Answer every fact question
  yourself: the language, the existing types and tables, how a similar feature works today.
- List the open decisions: what should happen, who may do it, what is in scope, which trade-off
  wins. Drop a decision when the project or a convention already settles it, and list it under
  "Decided without asking" with the reason.
- Order the decisions so one that others depend on comes first.

## Ask in rounds

- Each round asks every decision whose dependencies are settled, numbered, at most about 7.
- Every question, without exception, names the decision, the options when there are several, and
  your recommendation with its reason from what you found. Phrase them so "yes" accepts every recommendation and
  "2: B" changes one.
- After the answers, ask the decisions they opened. Stop when no open decision changes the result.

Example:

```text
1. Who can a movie list be shared with? Options: A) existing users by email, B) anyone with a link,
   C) both. Recommended: A, because accounts already exist (the users app) and a link needs a
   new access model.
2. What can the person it is shared with do? Options: A) read, B) read and edit.
   Recommended: A for now; editing needs conflict handling the app does not have.
```

## Brief

Write the brief and ask the user to approve it:

- the goal in 1-2 sentences;
- requirements as a checklist;
- decisions with their reasons, including those decided without asking;
- out of scope;
- done when: the tests, commands and observations that prove each requirement.

Save it to `docs/briefs/<topic>.md` in the project. After approval, the brief is the source of
truth: new questions go to the user only for the stop reasons in the `workflow` skill.
