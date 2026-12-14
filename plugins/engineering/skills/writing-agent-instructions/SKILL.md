---
name: writing-agent-instructions
description: Use whenever you write, edit, or check text that an agent reads as instructions — a skill, an agent definition, a command, AGENTS.md, CLAUDE.md, or a prompt for a subagent — and when the user asks to clean up or tighten such text. Contains rules that keep it short and predictable.
---

# Writing Agent Instructions

Make agent-facing text short and predictable: every line changes what the agent does, and every run takes the same path.

## Steps

1. Read the whole text: the one you wrote, or the one the user named, such as a file or every file of a skill or agent.
2. Rewrite it shorter.
3. Go through the Cut rules, then the Make it predictable rules, one by one, and fix what breaks them.
4. Report each change in one line: "rewrite" or the rule, and what changed.

Edit without asking. If you doubt that an edit keeps an instruction, leave the text as it is.

## Rewrite shorter

For each paragraph, step, and bullet, write the shortest version that keeps every instruction, in one sentence if you can. Then add back from the original only what the agent would get wrong without. If several words restate one idea, replace them with one word the model already knows: "fast, deterministic, low-overhead" becomes "tight". Keep code, commands, paths, and names exactly as they are.

## Cut

- **Delete no-ops.** If a sentence tells the agent to do what it does by default, such as "be thorough", delete the whole sentence rather than trim its words.
- **Example only when needed.** Keep an example only if the rule is unclear without it. Of several examples that show the same thing, keep one.
- **Reason only for edge cases.** Keep a "why" only if the agent needs it to decide a case the rule does not name.
- **Name a list once.** Spell out a list in one place, then refer to it by one name, such as "related material".
- **Merge what repeats.** If two sentences or bullets say the same thing, keep one.
- **No previews or recaps.** Start each section with its content and end it on its last instruction.
- **Cut filler.** "In order to" becomes "to". Drop "please", "simply", "make sure to", "it is important to note that".

## Make it predictable

- **State the target, not the ban.** Write what the agent should do: "write one-line comments", not "don't write long comments". Keep a prohibition only as a hard guardrail that has no positive form, and pair it with the target.
- **End each step on a checkable criterion.** The agent must tell done from not done: "every changed file reviewed", not "review the changes".
