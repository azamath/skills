---
name: writing-agent-instructions
description: Use whenever you write, edit, or check text that an agent reads as instructions — a skill, an agent definition, a command, AGENTS.md, CLAUDE.md, or a prompt for a subagent — and when the user asks to clean up or tighten such text. Contains rules that keep it short and specific.
---

# Writing Agent Instructions

Keep agent-facing text short, so every line changes what the agent does. Which skills or agents exist and how they split the work is out of scope.

## Checking existing text

1. Read the whole text the user named: a file, or every file of a skill or agent.
2. Rewrite it shorter, as below.
3. Go through the rules one by one and fix what still breaks them.
4. Report each change in one line: "rewrite" or the rule, and what changed.

Edit without asking. If you doubt that an edit keeps an instruction, leave the text as it is.

## Rewrite shorter

The main technique. For each paragraph, step, and bullet, write the shortest version that keeps every instruction, in one sentence if you can. Then add back from the original only what the agent would get wrong without. Keep code, commands, paths, and names exactly as they are.

## Rules

- **Example only when needed.** Keep an example only if the rule is unclear without it. Of several examples that show the same thing, keep one.
- **Reason only for edge cases.** Keep a "why" only if the agent needs it to decide a case the rule does not name.
- **Name a list once.** Spell out a list in one place, then refer to it by one name, such as "related material".
- **Merge what repeats.** If two sentences or bullets say the same thing, keep one.
- **No previews or recaps.** Don't announce what a section or its steps will say, and don't restate it at the end.
- **Cut filler.** "In order to" becomes "to". Drop "please", "simply", "make sure to", "it is important to note that".
