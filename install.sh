#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS=(to-milestones implement)
TARGETS=(
  "$HOME/.agents/skills"
  "$HOME/.omp/agent/skills"
  "$HOME/.claude/skills"
)
BACKUP_DIR="$HOME/.omp/agent/backups/anshuman-workflows-replaced-$(date +%Y%m%d-%H%M%S)"

backup_if_real_dir() {
  local path="$1"
  local label="$2"
  if [ -e "$path" ] && [ ! -L "$path" ]; then
    mkdir -p "$BACKUP_DIR"
    mv "$path" "$BACKUP_DIR/$label"
    echo "Backed up existing $path -> $BACKUP_DIR/$label"
  fi
}

# Retire overlapping implement-spec where present (unified into implement)
for target in "${TARGETS[@]}"; do
  mkdir -p "$target"
  if [ -e "$target/implement-spec" ] || [ -L "$target/implement-spec" ]; then
    if [ -L "$target/implement-spec" ]; then
      rm "$target/implement-spec"
      echo "Removed symlink $target/implement-spec"
    else
      tag="$(echo "$target" | tr '/' '_' | sed 's/^_//')"
      backup_if_real_dir "$target/implement-spec" "${tag}__implement-spec"
    fi
  fi
done

for skill in "${SKILLS[@]}"; do
  src="$REPO_DIR/skills/$skill"
  for target in "${TARGETS[@]}"; do
    dest="$target/$skill"
    if [ -L "$dest" ]; then
      rm "$dest"
    elif [ -e "$dest" ]; then
      tag="$(echo "$target" | tr '/' '_' | sed 's/^_//')"
      backup_if_real_dir "$dest" "${tag}__${skill}"
    fi
    ln -s "$src" "$dest"
    echo "Linked $dest -> $src"
  done
done

echo "Done. Installed skills: ${SKILLS[*]}"
