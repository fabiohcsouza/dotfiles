#!/usr/bin/env bash
# Stop hook: shows what `fleet check` finds in the session's repository. Never blocks.

fleet=$HOME/.local/bin/fleet
[ -x "$fleet" ] || exit 0
dir=$(jq -r '.cwd // "."' 2>/dev/null) || exit 0
root=$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null) || exit 0
out=$(timeout 8 "$fleet" check --offline "$root" 2>/dev/null)
# 1 with output is findings; a Python crash also exits 1, with nothing on stdout.
[ $? -eq 1 ] && [ -n "$out" ] && jq -n --arg m "$(head -n 6 <<< "$out")" '{systemMessage: $m}'
exit 0
