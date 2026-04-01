#!/bin/bash
# validate-bash.sh - PreToolUse hook that blocks dangerous bash commands
# Receives JSON on stdin with tool_input.command field

# Read JSON input
INPUT=$(cat)

# Extract the command
COMMAND=$(echo "$INPUT" | python3 -c "import sys, json; print(json.load(sys.stdin).get('tool_input', {}).get('command', ''))" 2>/dev/null)

# Check for dangerous patterns
BLOCKED_PATTERNS=(
  "rm -rf /"
  "rm -rf ~"
  "git push --force"
  "git reset --hard"
  "DROP TABLE"
  "DROP DATABASE"
  "> /dev/sda"
)

for pattern in "${BLOCKED_PATTERNS[@]}"; do
  if echo "$COMMAND" | grep -qi "$pattern"; then
    # Exit code 2 = block the action
    echo "{\"decision\": \"deny\", \"reason\": \"Blocked dangerous command: $pattern\"}"
    exit 2
  fi
done

# Exit code 0 = allow
exit 0
