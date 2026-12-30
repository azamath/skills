# Decisions

The task is `task.md` and the material it links; where they differ, `task.md` wins. Everything the task states is fixed; everything it leaves open is yours to decide.

## Decision log

Log each choice the task does not state, when you make it, if it:

- adds a dependency;
- changes stored data or a public interface;
- adds a module or moves a module boundary;
- sets behavior the user can see.

Format: `<stage>: <choice> over <alternative>, because <reason>`.

## When to stop

Stop only when:

- a requirement cannot be met;
- going on would break something the task states;
- a step cannot be undone and reaches beyond the working copy, such as a deploy, a sent message, or a change to shared data.

First finish the requirements that do not depend on it, then ask.
