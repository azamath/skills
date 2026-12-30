---
name: implement
description: Use when the user hands over a task they have already worked out — a ticket, spec, or the conversation so far — and wants it implemented autonomously, up to reviewed code.
disable-model-invocation: true
---

# Implement

Take one task to reviewed code without the user. Before stage 1, read `references/decisions.md`: it says what is yours to decide, what to log, and, after stage 1, when to stop.

## Stages

Run the stages in order. Architecture and Code each go to a subagent, as described in Delegation; the rest run in the main session.

1. **Check the task.** Load the material it links and read the code it touches. Ask in one message about every requirement without an expected result and every conflict between the task and the code. This is the only stage for questions. Done when every requirement has an expected result and no conflict is left, and every line of `task.md` is a link or says something the linked material does not.
2. **Architecture**, subagent `engineering:architect`. Done when every line of `architecture.md` answers its heading's question in words, without signatures, columns, queries, tests, or delivery steps. Send it back with the lines that break this.
3. **Test plan.** Load `engineering:planning-tests` and write the plan to `test-plan.md`. If it needs logic extracted, name that logic in the plan; the Code stage extracts it. Done when every requirement is covered by a case or listed under `Not tested`.
4. **Code**, subagent → `engineering:code-maintainability`. Done when the code follows `architecture.md` and every test case passes.
5. **Verify.** Run the project's tests, type check, and linter, then exercise each requirement in the running product. Mark each one `verified` with what you observed, or `not verified` with the reason.
6. **Review.** Load `engineering:reviewing-code` and run it with the task's goal as the intent and `task.md` and the material it links as related material. Accept each finding, or reject it with a reason; reject any that contradicts the task. Send the accepted ones to the Code subagent to fix, then repeat stage 5. Run one review round.
7. **Deliver.** Leave the code uncommitted. If the user asked for a PR, commit to a branch and open one with the report as its description.
8. **Report.** Give the user the report, with the PR link if there is one.

## Delegation

Stages hand over through files in one run folder, a new temporary folder outside the repository:

- `task.md` — links to the material that holds the task, plus what the user stated or agreed to that the material lacks: requirements, expected results, decisions, limits. Without such material, the whole task.
- `architecture.md` — the architecture
- `test-plan.md` — the test plan

Start each subagent with its prompt. Fill the slots and add nothing else.

Architecture, `engineering:architect`:

```markdown
Task: <absolute path of task.md>
Related material: <absolute path of references/decisions.md>
Output path: <absolute path of architecture.md>
```

Its choices are in `architecture.md`; copy those that `references/decisions.md` asks to log into the decision log.

Code, `general-purpose`:

```markdown
You do the Code stage of a larger task. Read `<absolute path of references/decisions.md>` first. Bring questions to me, not the user.
Load the skill `engineering:code-maintainability` with the Skill tool and follow it.
Read: <absolute paths of task.md, architecture.md, and test-plan.md>, and the material `task.md` links.
Produce: the code and the tests, in the working copy.
Done when: <the stage's "Done when", word for word>
Return: your log entries, and what blocked you, if anything.
```

Send follow-up work, such as a failed check from stage 5, to the subagent that did the stage. If the architecture turns out not to work, send the reason to the Architecture subagent; once it has updated `architecture.md`, tell the Code subagent to read it again.

## Report

- **Result:** what changed for the user.
- **Requirements:** a bullet list, each with its mark from stage 5.
- **Decision log:** numbered, in full.
- **Rejected findings:** each with its reason.
