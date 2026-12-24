#!/usr/bin/env bash
# SessionStart hook (automation option `local-status`): when Claude Code starts in
# a kit project, add a short reminder to the session so Claude shows the project
# status and next action. Reads files only. Prints nothing outside a kit project.
set -u
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
marker="$root/.project-kit.yml"
[ -f "$marker" ] || exit 0
grep -q '^type:[[:space:]]*software-development' "$marker" || exit 0

name="$(sed -n '/^project:/,/^[^ ]/s/^  name:[[:space:]]*"\{0,1\}\([^"]*\)"\{0,1\}.*/\1/p' "$marker" | head -n 1)"
phase="$(sed -n '/^project:/,/^[^ ]/s/^  phase:[[:space:]]*\([a-z]*\).*/\1/p' "$marker" | head -n 1)"
open_props=0
if [ -d "$root/.project-kit/log" ]; then
  for f in "$root"/.project-kit/log/*-config-proposal.yml; do
    [ -f "$f" ] || continue
    grep -q '^status:[[:space:]]*open' "$f" || continue
    b="$(basename "$f")"
    grep -lq "^closes:[[:space:]]*\"\{0,1\}$b" "$root"/.project-kit/log/*.yml 2>/dev/null || open_props=$((open_props + 1))
  done
fi

# Handoff events exist only in git-only projects; with a tracker, route reads them there.
open_handoffs=0
if [ -d "$root/.project-kit/log" ]; then
  for f in "$root"/.project-kit/log/*-handoff.yml; do
    [ -f "$f" ] || continue
    grep -q '^status:[[:space:]]*sent' "$f" || continue
    b="$(basename "$f")"
    grep -lqE "^(answers|replaces):[[:space:]]*\"?$b" "$root"/.project-kit/log/*-handoff.yml 2>/dev/null || open_handoffs=$((open_handoffs + 1))
  done
fi

handoff_note=""
[ "$open_handoffs" -gt 0 ] && handoff_note=", ${open_handoffs} handoff(s) without an answer"
echo "This repository is a kit project: ${name:-unnamed}, phase ${phase:-unknown}, ${open_props} open configuration proposal(s)${handoff_note}."
echo "Before other work, run the project-kit status (route) step: show the next action from the phase gate and any gate gaps, in at most five lines."

# RAID items proposed by team members that the PM has not answered yet (raid-log).
open_raid=0
for f in "$root"/.project-kit/log/*-raid-proposal.yml; do
  [ -f "$f" ] || continue
  grep -q '^status:[[:space:]]*open' "$f" || continue
  b="$(basename "$f")"
  grep -lq "^closes:[[:space:]]*\"\{0,1\}$b" "$root"/.project-kit/log/*-raid-proposal.yml 2>/dev/null || open_raid=$((open_raid + 1))
done
if [ "$open_raid" -gt 0 ]; then
  echo "${open_raid} RAID proposal(s) wait for the PM."
fi
exit 0
