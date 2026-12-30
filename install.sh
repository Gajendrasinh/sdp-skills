#!/usr/bin/env bash
# Installs the sdp-* skills.
set -euo pipefail

usage() {
  echo "Usage: bash install.sh --user [--force]"
  echo "       bash install.sh --project <folder> [--force]"
}

target=""
force=0
while [ $# -gt 0 ]; do
  case "$1" in
    --user) target="$HOME/.claude/skills" ;;
    --project)
      if [ $# -lt 2 ]; then usage; exit 1; fi
      shift
      if [ ! -d "$1" ]; then echo "Project folder not found: $1"; exit 1; fi
      target="$1/.claude/skills" ;;
    --force) force=1 ;;
    -h|--help) usage; exit 0 ;;
    *) usage; exit 1 ;;
  esac
  shift
done
if [ -z "$target" ]; then usage; exit 1; fi

src="$(cd "$(dirname "$0")" && pwd)/skills"

if [ "$force" -eq 0 ]; then
  for dir in "$src"/sdp-*; do
    name="$(basename "$dir")"
    if [ -e "$target/$name" ]; then
      echo "$target/$name already exists. Nothing was changed."
      echo "Add --force to replace the sdp-* skills."
      exit 1
    fi
  done
fi

mkdir -p "$target"
for dir in "$src"/sdp-*; do
  name="$(basename "$dir")"
  rm -rf "${target:?}/$name"
  cp -R "$dir" "$target/$name"
  echo "Installed $name"
done
echo "Done: $target"
