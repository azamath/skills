## About

Repository for personal agent skills provided as Claude plugins.

## Inspirations

When a skill takes inspiration from someone else's skill, record it in `docs/inspirations.md`: the inspiration and its version, what was taken, and what was deliberately left out.

Read an inspiration from its repository clone in `.inspirations/<owner>/<repo>`: clone it there if missing, otherwise `git pull` it to the latest version first. Record its commit as the version.

## Descriptions

The `description` of a skill or agent tells Claude when to use it and how to call it. It does not retell how it works: steps and rules belong in the body, and a summary there tempts Claude to act on the summary without loading the body.

- Lead with when: the triggers and contexts, key use case first, in the words a user would say, e.g. "Use when the user asks to review code changes".
- Say what it does in at most one clause: the result, not the steps.
- For an agent, say when to delegate to it and what to pass it.
- Write in the third person. A skill description has at most 1,024 characters; keep agent descriptions short, since every one takes context.

## Formatting

Prefer bullet lists to tables. Use a list when each item is a key with a value or a short description, e.g. ``- `maintainability` → `engineering:code-maintainability` ``. Use a table only when items share three or more attributes that a reader compares across rows.
