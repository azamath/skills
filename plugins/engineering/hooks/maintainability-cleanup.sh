#!/bin/bash
# Usage: maintainability-cleanup.sh track|stop, with the hook's JSON input on stdin.
# track (PostToolUse): remembers files edited in this session.
# stop (Stop): once per turn, asks Claude to apply code-maintainability to those files.
set -euo pipefail

input=$(cat)
session=$(jq -r .session_id <<<"$input")
list="${TMPDIR:-/tmp}/claude-maintainability-cleanup-$session"

case "${1:-}" in
  track)
    jq -r '.tool_input.file_path // empty' <<<"$input" >>"$list"
    ;;
  stop)
    [ -s "$list" ] || exit 0
    # The cleanup pass itself edits files; let that turn end without another round.
    if [ "$(jq -r .stop_hook_active <<<"$input")" = true ]; then
      rm -f "$list"
      exit 0
    fi
    files=$(sort -u "$list")
    rm -f "$list"
    jq -n --arg files "$files" '{
      decision: "block",
      reason: ("Apply the rules of the engineering:code-maintainability skill to the code you changed this turn in these files. Change only what a rule calls for, keep behavior the same, and update every caller of anything you rename. Ignore files that are not application source code, such as docs, Markdown, config, or data; if no file is left, end the turn without mentioning this check. Files:\n" + $files)
    }'
    ;;
  *)
    echo "usage: $0 track|stop" >&2
    exit 1
    ;;
esac
