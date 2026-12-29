---
name: implement
description: Use when the user hands over a task they have already worked out — a ticket, spec, or the conversation so far — and wants it implemented autonomously, up to reviewed code.
disable-model-invocation: true
---

# Implement

Take one task to reviewed code without the user. Everything the task states is fixed; everything it leaves open is yours to decide.

## Stages

Run the stages in order. Architecture and Code each go to a subagent, as described in Delegation; the rest run in the main session.

1. **Check the task.** Load the material it links and read the code it touches. Ask in one message about every requirement without an expected result and every conflict between the task and the code. This is the only stage for questions. Done when every requirement has an expected result and no conflict is left, and `task.md` is written.
2. **Architecture**, subagent → `engineering:code-architecture`. Done when `design.md` names the files, modules, types, and signatures the change needs.
3. **Test plan.** Load `engineering:planning-tests` and write the plan to `test-plan.md`. If it needs logic extracted, have the Architecture subagent update `design.md` first. Done when every requirement is covered by a case or listed under `Not tested`.
4. **Code**, subagent → `engineering:code-maintainability`. Done when the design is implemented and every test case passes.
5. **Verify.** Run the project's tests, type check, and linter, then exercise each requirement in the running product. Mark each one `verified` with what you observed, or `not verified` with the reason.
6. **Review.** Load `engineering:reviewing-code` and run it with the task's goal as the intent and `task.md` as related material. Accept each finding, or reject it with a reason; reject any that contradicts the task. Send the accepted ones to the Code subagent to fix, then repeat stage 5. Run one review round.
7. **Deliver.** Leave the code uncommitted. If the user asked for a PR, commit to a branch and open one with the report as its description.
8. **Report.** Give the user the report, with the PR link if there is one.

## Delegation

Stages hand over through files in one run folder, a new temporary folder outside the repository:

- `task.md` — the task in the user's own words, its links, and the user's answers from stage 1
- `design.md` — the design
- `test-plan.md` — the test plan

Start one `general-purpose` subagent per delegated stage with this prompt, filling only the slots:

```markdown
You run the <stage> stage of `<absolute path of this SKILL.md>`. Read its Decision log and When to stop sections first. Bring questions to me, not the user.
Load the skill `<skill>` with the Skill tool and follow it.
Read: <absolute paths of the stage's input files>
Produce: <the stage's output>
Return: your log entries, and what blocked you, if anything.
```

- Architecture: reads `task.md`, produces `design.md` and changes nothing in the repository.
- Code: reads all three files, produces the code and the tests in the working copy.

Send follow-up work, such as a failed check from stage 5, to the subagent that did the stage. If the design turns out not to work, send the reason to the Architecture subagent; once it has updated `design.md`, tell the Code subagent to read it again.

## Decision log

Log each choice the task does not state, when you make it, if it:

- adds a dependency;
- changes stored data or a public interface;
- adds a module or moves a module boundary;
- sets behavior the user can see.

Format: `<stage>: <choice> over <alternative>, because <reason>`.

## When to stop

After stage 1, stop only when:

- a requirement cannot be met;
- going on would break something the task states;
- a step cannot be undone and reaches beyond the working copy, such as a deploy, a sent message, or a change to shared data.

First finish the requirements that do not depend on it, then ask.

## Report

- **Result:** what changed for the user.
- **Requirements:** each with its mark from stage 5.
- **Decision log:** numbered, in full.
- **Rejected findings:** each with its reason.
