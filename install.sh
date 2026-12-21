#!/usr/bin/env bash
# Install kit skills into a Claude Code skills folder.
#
# Usage:
#   ./install.sh [--global | --target DIR] [--link] <sub-kit|skill> [...]
#
#   --link  symlink skills to this clone instead of copying them, so a
#           later `git pull` in this clone updates the installed skills.
#
# Examples:
#   ./install.sh core ba                 # sub-kits into ./.claude/skills
#   ./install.sh --global core qa        # sub-kits into ~/.claude/skills
#   ./install.sh write-user-story        # one skill only
#   ./install.sh all                     # every skill in the repo
#   ./install.sh --global --link core ba # follow this clone: git pull = update
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
target="./.claude/skills"
mode="copy"
items=()

while [ $# -gt 0 ]; do
  case "$1" in
    --global) target="$HOME/.claude/skills"; shift ;;
    --target) target="$2"; shift 2 ;;
    --link) mode="link"; shift ;;
    -h|--help) sed -n '2,15p' "$0"; exit 0 ;;
    *) items+=("$1"); shift ;;
  esac
done

if [ ${#items[@]} -eq 0 ]; then
  echo "Name at least one sub-kit or skill. Run with --help for usage." >&2
  exit 1
fi

mkdir -p "$target"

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
      [ -f "$skill/SKILL.md" ] && install_skill "${skill%/}"
    done
  elif [ -d "$here/kits/$item" ]; then
    found=0
    for skill in "$here/kits/$item"/*/; do
      [ -f "$skill/SKILL.md" ] && { install_skill "${skill%/}"; found=1; }
    done
    if [ $found -eq 0 ]; then echo "Sub-kit '$item' has no skills yet." >&2; fi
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
