#!/usr/bin/env bash
# Install kit skills into a Claude Code skills folder.
#
# Usage:
#   ./install.sh [--global | --target DIR] [--link] [--agents] <sub-kit|skill> [...]
#
#   --link    symlink skills to this clone instead of copying them, so a
#             later `git pull` in this clone updates the installed skills.
#   --agents  also install the Claude Code agents of the named sub-kits into
#             ./.claude/agents and the kit hooks into ./.claude/hooks of the
#             current project (always copied; commit them for the team).
#             Not allowed with --global.
#
# Examples:
#   ./install.sh core ba                 # sub-kits into ./.claude/skills
#   ./install.sh --global core qa        # sub-kits into ~/.claude/skills
#   ./install.sh write-user-story        # one skill only
#   ./install.sh all                     # every skill in the repo
#   ./install.sh --global --link core ba # follow this clone: git pull = update
#   ./install.sh --agents core ba        # skills plus kit-lead and kit-ba agents
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
target="./.claude/skills"
mode="copy"
agents=0
global=0
items=()

while [ $# -gt 0 ]; do
  case "$1" in
    --global) target="$HOME/.claude/skills"; global=1; shift ;;
    --target) target="$2"; shift 2 ;;
    --link) mode="link"; shift ;;
    --agents) agents=1; shift ;;
    -h|--help) sed -n '2,22p' "$0"; exit 0 ;;
    *) items+=("$1"); shift ;;
  esac
done

if [ ${#items[@]} -eq 0 ]; then
  echo "Name at least one sub-kit or skill. Run with --help for usage." >&2
  exit 1
fi

if [ $agents -eq 1 ] && [ $global -eq 1 ]; then
  echo "--agents installs into the current project only; run it without --global." >&2
  exit 1
fi

mkdir -p "$target"

install_agents() {
  local kit="$1" f
  [ -d "$here/kits/$kit/agents" ] || return 0
  mkdir -p ./.claude/agents ./.claude/hooks
  for f in "$here/kits/$kit/agents"/*.md; do
    [ -f "$f" ] || continue
    cp "$f" "./.claude/agents/$(basename "$f")"
    echo "Installed agent $(basename "$f" .md) -> ./.claude/agents/"
  done
  for f in "$here/kits/core/hooks"/*.sh; do
    [ -f "$f" ] || continue
    cp "$f" "./.claude/hooks/$(basename "$f")"
    chmod +x "./.claude/hooks/$(basename "$f")"
  done
}

install_skill() {
  local dir="$1" name
  name="$(basename "$dir")"
  rm -rf "${target:?}/$name"
  if [ "$mode" = "link" ]; then
    ln -s "$dir" "$target/$name"
    echo "Linked $name -> $dir"
  else
    cp -R "$dir" "$target/$name"
    echo "Installed $name -> $target/$name"
  fi
}

for item in "${items[@]}"; do
  if [ "$item" = "all" ]; then
    for skill in "$here"/kits/*/*/; do
      if [ -f "$skill/SKILL.md" ]; then install_skill "${skill%/}"; fi
    done
    if [ $agents -eq 1 ]; then
      for kit in "$here"/kits/*/; do install_agents "$(basename "$kit")"; done
    fi
  elif [ -d "$here/kits/$item" ]; then
    found=0
    for skill in "$here/kits/$item"/*/; do
      [ -f "$skill/SKILL.md" ] && { install_skill "${skill%/}"; found=1; }
    done
    if [ $found -eq 0 ]; then echo "Sub-kit '$item' has no skills yet." >&2; fi
    if [ $agents -eq 1 ]; then install_agents "$item"; fi
  else
    match="$(find "$here/kits" -mindepth 2 -maxdepth 2 -type d -name "$item" | head -n 1)"
    if [ -n "$match" ] && [ -f "$match/SKILL.md" ]; then
      install_skill "$match"
    else
      echo "Unknown sub-kit or skill: $item" >&2
      exit 1
    fi
  fi
done

if [ $agents -eq 1 ] && [ -d ./.claude/hooks ]; then
  echo "Agent hooks use the default kit paths. If .project-kit.yml uses other paths, update the hook arguments in .claude/agents/*.md."
  echo "Commit .claude/agents and .claude/hooks so the whole team uses the same agents."
fi
