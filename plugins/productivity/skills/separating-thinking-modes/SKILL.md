---
name: separating-thinking-modes
description: Use when the user brings a software change — a task, feature, fix, refactor, or idea — and wants to know what to think about first, second, third. Sorts open questions into levels (Functionality, Technical design, Delivery) and proposes steps. Does not ask or answer the questions itself.
---

# Separating Thinking Modes

Lay out the thinking order for a software change. Map the change onto levels, mark what is already settled and what is open, and point to where to start. Software development only.

This skill does not interview the user and does not answer the open questions. It only shows which questions exist and in what order to close them.

## Terms

- **Change** — whatever the user brings: a task, feature, fix, refactor, or raw idea.
- **Level** — one layer of thinking about the change. Levels are listed below.
- **Open question** — something on a level that is not yet clear from the input.
- **Settled** — a level whose open questions are closed: a decision, a fact, a constraint, or gathered context.
- **Step** — one working session that closes one or more levels and ends at a natural pause.

## Process

1. Read the input. Do not ask anything. If it is a raw idea and it is not yet clear what to build, do not lay out levels: say so.
2. For each level, set a status:
   - **settled** — clear from the input and the level's "Settled when" is met;
   - **open** — has open questions; list only the main ones, without which the level cannot be settled. The full list is found during the step;
   - **skip** — not relevant to this change (e.g. a refactor with no functional change skips Functionality).
   Place a question on the level whose mode of thinking is needed to answer it. If it fits none, drop it.
3. Point to the first open level from the top. That is where to start.
4. Group levels into steps (see Steps).

## Order rules

- Go top-down by default: answers on a higher level usually change the questions below.
- Pass a level only if it is settled or skipped.
- Do not start a lower level while a higher level has open questions that could change it.
- If a lower level reveals a problem with a higher one, go back up and note it.

## Levels

Each level is one mode of thinking: what you have to think about to answer a question. Mixing modes in one go breaks focus, so work in one mode at a time.

### Functionality

- **Mode:** what the system does, without how it is built inside.
- **Covers:** scenarios (who does what, what happens), rules and logic (conditions, calculations, permissions), states and transitions, edge cases and errors, inputs and outputs (screen, API, file), interaction with existing features, what is out of scope.
- **Settled when:** every scenario and rule has an expected result and scope limits are listed.
- **Example question:** "Export to CSV or PDF?"

### Technical design

- **Mode:** technical decisions that are costly to redo: others depend on them or they are hard to roll back.
- **Covers:** architecture choices when the change needs them (a new service or layer, a pattern, an external dependency), data model and migrations, external interfaces and contracts (API, events, file formats — anything others rely on), internal decisions the rest of the code relies on (module boundaries and ownership, sync vs async, transactions and partial failure, caching and consistency, idempotency and retries, data-level permissions). Architecture choices come first: they change the rest. Not here: anything easy to change while coding.
- **Settled when:** every decision that is costly to redo is made and named.
- **Example question:** "Run export synchronously or through a queue?"

### Delivery

- **Mode:** how to organize the work.
- **Covers:** steps and their order, tasks, which modules and files change, tests, rollout.
- **Settled when:** the first concrete step is clear.
- **Example question:** "Backend first or frontend first?"

## Steps

Split into steps at pauses, not at every level. A pause is an open question the user cannot answer right now: it needs input from outside the current context (e.g. who uses the feature and why, when a Functionality question depends on it), research, reading code, or a prototype.

- **Small change** (Functionality is settled): one step.
- **Default:** Functionality as one step, Technical design + Delivery as the next. A step covers one mode or two neighboring ones.
- Each step can run as a separate session.

## Recommended skills

Third-party skills that work well inside a step. Suggest one only when it fits the open level, and only if it is installed. Scope it to that level's open questions, not the whole change.
- **`idea-refine`** (`addyosmani/agent-skills`) — the input is a raw idea and it is not yet clear what to build.
- **`grilling`** (`mattpocock/skills`) — a level has open questions that need to be worked through one by one.
- **`planning-and-task-breakdown`** (`addyosmani/agent-skills`) — Technical design is settled and Delivery needs ordered tasks.

## Output

Keep it short: no explanations, no preamble. The reader should get it at a glance.

- Reply in plain markdown, not inside a code block.
- Always show all three levels, in the same order, one list item each, level name in bold.
- Start each item with a status icon: ✅ settled, ❓ open, ⏭️ skip.
- Mark the starting level with 👉 at the end of its item.
- Write open questions as short phrases (up to ~8 words), separated by `·`.
- Under the levels, list steps: ▶️ for the first step, ⏸️ for steps that wait on an earlier one.
- If a recommended skill fits a step, add it at the end of that step: `→ <skill>`.
- After the steps, at most two lines: `Based on:` what was read (input, ticket, code), and `Risk:` one thing that could block the change. Omit a line if there is nothing to say.
- End with **Next:** — one concrete action the user can take right now, starting with a verb (e.g. get the missing input, read some code, check a constraint). Do not tell the user to start a session or run a skill here.

Example (the source of the reply, rendered as markdown):

```markdown
- ❓ **Functionality** — CSV or PDF? · what if list is empty? 👉
- ❓ **Technical design** — sync or queue?
- ❓ **Delivery**

- ▶️ **Step 1** · Functionality
- ⏸️ **Step 2** · Technical design + Delivery — after step 1

Based on: input only, no code read

Risk: PDF library may need a license

**Next:** find out which export format is needed
```

