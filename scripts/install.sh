#!/usr/bin/env bash
# Install skill packs from this repo into Claude Code.
#   ./scripts/install.sh --list
#   ./scripts/install.sh --search <word>
#   ./scripts/install.sh <pack-name | all> [--agent claude] [--dir <skills-folder>] [--project] [--copy]
# Default target is ~/.claude/skills. For any other agent, pass its skills folder with --dir.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
target="$HOME/.claude/skills"; mode=link; query=""
while [ $# -gt 0 ]; do
  case "$1" in
    --list) ls "$root/skills"; exit 0;;
    --search) shift; grep -ril --include=SKILL.md -e "${1:?search word}" "$root/skills" | sed "s#$root/skills/##; s#/SKILL.md##" | sort || true; exit 0;;
    --agent) shift; case "$1" in claude) target="$HOME/.claude/skills";; *) echo "Unknown agent '$1'. Use --dir <skills-folder>."; exit 1;; esac;;
    --dir) shift; target="${1:?skills folder}";;
    --project) target="$PWD/.claude/skills";;
    --copy) mode=copy;;
    -h|--help) sed -n '2,6p' "$0"; exit 0;;
    *) query="$1";;
  esac; shift
done
[ -n "$query" ] || { echo "Nothing to install. Try --list or --search."; exit 1; }
mkdir -p "$target"; n=0
for dir in "$root"/skills/*/; do
  dir="${dir%/}"; name="$(basename "$dir")"
  if [ "$query" = all ] || [ "$query" = "$name" ]; then
    if [ -d "$target/$name/state" ] && [ ! -L "$target/$name" ]; then keep="$(mktemp -d)"; cp -R "$target/$name/state" "$keep/"; fi
    rm -rf "$target/$name"
    if [ $mode = copy ]; then cp -R "$dir" "$target/$name"; else ln -s "$dir" "$target/$name"; fi
    if [ -n "${keep:-}" ]; then rm -rf "$target/$name/state"; cp -R "$keep/state" "$target/$name/state"; rm -rf "$keep"; keep=""; echo "kept existing state for $name"; fi
    echo "installed $name -> $target"; n=$((n+1))
  fi
done
[ $n -gt 0 ] || { echo "No pack matched '$query'. Try --list."; exit 1; }
