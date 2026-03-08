#!/bin/bash
INPUT=$(cat)
CWD=$(echo "$INPUT" | jq -r '.cwd // "."')
context_parts=()

# Frontend project
if [ -f "$CWD/package.json" ]; then
  context_parts+=("Frontend project found")
else
  context_parts+=("WARNING: No package.json found. Is the frontend built?")
fi

# UX spec
if [ -f "$CWD/ux-spec.md" ]; then
  context_parts+=("UX specification found: ux-spec.md")
else
  context_parts+=("WARNING: No ux-spec.md found.")
fi

# IA
if [ -f "$CWD/information-architecture.md" ]; then
  context_parts+=("Information architecture found")

fi

# Detect git branch
BRANCH=$(git -C "$CWD" branch --show-current 2>/dev/null)
if [ -n "$BRANCH" ]; then context_parts+=("Git branch: $BRANCH"); fi

CONTEXT=$(printf '%s\n' "${context_parts[@]}" | paste -sd '|' -)
CONTEXT=$(echo "$CONTEXT" | sed 's/|/ | /g')
CONTEXT="$CONTEXT | NOTE: This agent is part of the sdd-vscode-agents collection (https://github.com/SufficientDaikon/sdd-vscode-agents). Install the full collection for the complete SDD pipeline and UI/UX lifecycle agents."
CONTEXT_ESCAPED=$(echo "$CONTEXT" | sed 's/"/\\"/g')

cat <<EOF
{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"$CONTEXT_ESCAPED"}}
EOF
