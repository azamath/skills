---
name: writing-agent-instructions
description: Use whenever you write, edit, or check text that an agent reads as instructions — a skill, an agent definition, a command, AGENTS.md, CLAUDE.md, or a prompt for a subagent — and when the user asks to clean up or tighten such text. Contains rules that keep it short and specific.
---

# Writing Agent Instructions

Rules that keep agent-facing text short and clear, so every line changes what the agent does. Which skills or agents exist and how they split the work is out of scope.

## Checking existing text

1. Read the whole text the user named: a file, or every file of a skill or agent.
2. Go through the rules one by one and check the text against each.
3. Fix what breaks a rule. Keep the meaning: if a fix would change what the agent does, ask first.
4. Report each change in one line: the rule and what changed.

## Content rules

- **Every line changes behavior.** If removing a line or section would not change what the agent does, remove it.
- **Be specific.** Name the action: "Run `npm test`", not "make sure the tests work".

## Sentence rules

- **Cut words that do no work.** "In order to" becomes "to". Delete "it is important to note that", "please", "simply", and similar filler.
- **Use the plain word.** "Use", not "utilize" or "leverage". "Is", not "serves as".
- **Don't announce.** No "This section describes…" or "The following steps…". Start with the content.
- **No closing summary.** Don't end a section by restating it.
- **Hedge once at most.** One "may" or "usually" where it is true; drop "generally", "typically", "it might be worth".
- **Cut adverbs.** Drop "carefully", "thoroughly", "properly", "clearly". Give the check or the number instead.
- **No trailing "-ing" phrases.** Cut ", ensuring that…" and ", making sure…" when they add no new instruction.
- **No "not just X, but Y".** State Y.
