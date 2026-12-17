#!/bin/sh
# Install the skill only; never runs a knowledge-base cleanup.
set -eu
project_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
source_dir="$project_dir/knowledge-base-tidy"
[ -f "$source_dir/SKILL.md" ] || { echo "Missing SKILL.md" >&2; exit 1; }
: "${HOME:?HOME must be set}"
skills_dir="$HOME/.agents/skills"
backup_dir="$HOME/.agents/skill-backups"
target_dir="$skills_dir/knowledge-base-tidy"
mkdir -p "$skills_dir"
staging_dir=$(mktemp -d "$skills_dir/.knowledge-base-tidy-install-XXXXXX")
trap 'rm -rf "$staging_dir"' EXIT
trap 'exit 1' HUP INT TERM
cp -R "$source_dir/." "$staging_dir/"
previous_dir=""
if [ -e "$target_dir" ] || [ -L "$target_dir" ]; then
    mkdir -p "$backup_dir"
    previous_dir=$(mktemp -d "$backup_dir/knowledge-base-tidy-$(date +%Y%m%d-%H%M%S)-XXXXXX")
    rmdir "$previous_dir"
    mv "$target_dir" "$previous_dir"
fi
if ! mv "$staging_dir" "$target_dir"; then
    if [ -n "$previous_dir" ]; then mv "$previous_dir" "$target_dir"; fi
    echo "Install failed; previous version restored if present." >&2
    exit 1
fi
echo "Installed to $target_dir"
if [ -n "$previous_dir" ]; then echo "Previous version backed up to $previous_dir"; fi
printf '%s\n' 'Use $knowledge-base-tidy in Codex. Restart Codex if it does not appear.'
