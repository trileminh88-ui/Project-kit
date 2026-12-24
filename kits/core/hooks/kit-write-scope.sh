#!/usr/bin/env bash
# PreToolUse hook for kit sub-agents: allow Edit, Write and NotebookEdit only
# inside the folders given as arguments (paths relative to the project root).
#
# Used from an agent's frontmatter, for example:
#   hooks:
#     PreToolUse:
#       - matcher: "Edit|Write|NotebookEdit"
#         hooks:
#           - type: command
#             command: '"${CLAUDE_PROJECT_DIR}"/.claude/hooks/kit-write-scope.sh docs/requirements/ .project-kit/log/'
#
# The folders must match the marker `paths` of the project. Exit code 2 blocks
# the tool call and shows the reason to the agent. This is a guardrail against
# mistakes, not a security boundary: Bash is not covered.
set -u

input="$(cat)"
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"

# Extract file_path or notebook_path from the hook JSON without jq. Uses -E:
# macOS sed has no \| in basic patterns, and an empty path would allow the write.
path="$(printf '%s' "$input" | tr -d '\n' \
  | sed -nE 's/.*"(file_path|notebook_path)"[[:space:]]*:[[:space:]]*"([^"]*)".*/\2/p' | head -n 1)"

if [ -z "$path" ]; then
  exit 0  # not a file write this hook understands
fi

# Normalise JSON-escaped Windows paths and separators.
path="$(printf '%s' "$path" | sed 's/\\\\/\\/g' | tr '\\' '/')"
root="$(printf '%s' "$root" | tr '\\' '/')"

case "$path" in
  /*|[A-Za-z]:/*) rel="${path#"$root"/}" ;;
  *) rel="${path#./}" ;;
esac

if [ "$rel" = "$path" ] && { case "$path" in /*|[A-Za-z]:/*) true ;; *) false ;; esac; }; then
  echo "Blocked by kit write scope: $path is outside the project." >&2
  exit 2
fi

case "$rel" in
  ../*|*/../*|*/..|..) echo "Blocked by kit write scope: relative path segments are not allowed ($rel)." >&2; exit 2 ;;
esac

for allowed in "$@"; do
  allowed="${allowed#./}"
  case "$rel" in
    "${allowed%/}"|"${allowed%/}"/*) exit 0 ;;
  esac
done

echo "Blocked by kit write scope: this agent may write only in: $*. Return '$rel' as a handoff item instead." >&2
exit 2
