#!/bin/bash
# Usage: maintainability-reminder.sh SessionStart|SubagentStart|UserPromptSubmit
reminder='Before you end a turn in which you changed application source code in any way (Edit, Write, sed, a script), apply the engineering:code-maintainability skill to that code. If its rules are not in your recent context, load it with the Skill tool first. If you changed no source code, or nothing needs fixing, do not mention this reminder.'
printf '{"hookSpecificOutput":{"hookEventName":"%s","additionalContext":"%s"}}\n' "$1" "$reminder"
