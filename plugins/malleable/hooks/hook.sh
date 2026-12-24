#!/bin/sh
# Checks Claude's tool calls while it does an Agent Plan's work itself
# (hook.mjs, built from shared/lib/claude_hooks/hosted_hook_entry.ts).
# Usage: hook.sh <pre|post|failure|stop|prompt>, the host's event on stdin.
here=$(cd "$(dirname "$0")" && pwd -P)
phase=${1:-}
event=$(cat)

# These hooks run on every tool call of every session. With no execution to
# check and none starting, leave before the cost of starting Node.js.
state=${MALLEABLE_HOOK_HOME:-${CLAUDE_PLUGIN_DATA:-$HOME}/.malleable-hooks}
if [ -z "$(ls -A "$state" 2>/dev/null)" ]; then
  case $event in
    *__run-agent-plan*) ;;
    *) exit 0 ;;
  esac
fi

for runtime in node bun; do
  if command -v "$runtime" >/dev/null 2>&1; then
    printf '%s' "$event" | "$runtime" "$here/hook.mjs" "$phase"
    exit
  fi
done

# Nothing can check the calls here, so Claude can't be the runner.
if [ "$phase" = pre ] &&
  printf '%s' "$event" | grep -Eq '"tool_name": *"mcp__[^"]*__run-agent-plan"' &&
  printf '%s' "$event" | grep -Eq '"runner": *"external"'; then
  echo "Malleable's hooks need Node.js or Bun where Claude runs tools, and found neither. Tell the user to install one, or start it with runner malleable." >&2
  exit 2
fi
exit 0
