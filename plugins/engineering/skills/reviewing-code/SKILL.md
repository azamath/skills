---
name: reviewing-code
description: Use when the user asks to review code changes — uncommitted work, a commit, commit range, branch, PR, or files — or to check code before merging. Produces one report of findings and changes no code.
---

# Reviewing Code

Run the review from the main session. Gather once, hand each lens to its own reviewer, merge what comes back. You do not review the code yourself.

## Lenses

Refer to each lens by its code name everywhere.

- `maintainability` — source code
- `architecture` — source code, file and folder layout
- `correctness` — source code and tests

## Steps

1. **Gather.** Settle four things:
   - the scope in one line: what the user named (a commit range, branch, PR, or files); otherwise uncommitted changes, including untracked files; if there are none, the last commit;
   - the exact shell command that reproduces the diff, e.g. `git diff HEAD -- <files>`;
   - the intent in one or two sentences, from what the user asked for, commit messages, and the PR description; never from your own reasoning about the code;
   - references to the related material: specs, briefs, issues, the PR description, linked or named files.

   Settle them yourself when the conversation already holds them or a git command or two gives them. Delegate to one general-purpose agent with model `haiku` only when material has to be searched and read, such as a PR that links issues or specs, or an intent that needs the change history to understand. Pass it the user's request and have it return the same four things, or "unclear" for the intent.

   If the intent is unclear, ask the user before going on.
2. **Pick lenses.** Run every lens whose subject is in the scope. Put each skipped lens with a one-line reason under the report's `Not checked:`.
3. **Fan out.** Start one `engineering:code-reviewer` per chosen lens, all in one message, in parallel. Give each only the four things from step 1 and its lens's code name, nothing else: not your reading of the code, the author's reasoning, or a report format.
4. **Merge.** Wait until every reviewer has finished; say nothing when a single one finishes. Keep every finding as the reviewer wrote it, under its lens, and add none. When two lenses report the same problem at the same `file:line`, keep it under the first lens and note the other lens there. Collect every reviewer's `Not checked:` into the report's `Not checked:`.

## Report

One section per reviewed lens, in the order of the lens list. Numbering runs across the whole report. For example, with illustrative lens names:

```markdown
Scope: uncommitted changes, 3 files. Intent: retry failed uploads.

## maintainability

1. `src/upload.ts:42` — Name for intent: `doIt` hides that it retries; a reader of `client.doIt()` cannot tell the upload may be sent twice. Also reported by: tests.

## tests

No findings.

Not checked: security — no input handling or auth in scope; maintainability reviewer — generated file `src/api.gen.ts`.
```
