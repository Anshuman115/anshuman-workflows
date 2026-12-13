#!/usr/bin/env bash
set -euo pipefail
umask 077
root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)

if [[ $# == 2 && $1 == --templates && -n $2 ]]; then
  # Refuse to mix an existing project's records with empty forms.
  mkdir -- "$2"
  cp "$root"/templates/*.md "$2/"
  printf 'Starter forms: %s\n' "$2"
  exit 0
elif [[ $# != 0 ]]; then
  echo 'Usage: bash install.sh [--templates NEW_DIRECTORY]' >&2
  exit 2
fi

: "${HOME:?Set HOME to your user directory}"
skills=(grill-me prototype to-spec to-tickets to-milestones review-tickets implement qa close-feature tdd code-review codebase-design)
for name in "${skills[@]}"; do
  [[ -s "$root/skills/$name/SKILL.md" ]] || { echo "Missing skill: $name" >&2; exit 1; }
done

backup=''
for runtime in .agents .omp/agent .claude; do
  target="$HOME/$runtime/skills"
  mkdir -p "$target"
  for name in "${skills[@]}" implement-spec; do
    dest="$target/$name"
    src="$root/skills/$name"
    if [[ $name != implement-spec && -L $dest && $dest -ef $src ]]; then
      continue
    fi
    if [[ -e $dest || -L $dest ]]; then
      if [[ -z $backup ]]; then
        mkdir -p "$HOME/.omp/agent/backups"
        backup=$(mktemp -d "$HOME/.omp/agent/backups/anshuman-workflows-XXXXXXXX")
        printf 'Previous entries: %s\n' "$backup"
      fi
      mkdir -p "$backup/$runtime"
      mv "$dest" "$backup/$runtime/$name"
    fi
    if [[ $name != implement-spec ]]; then
      ln -s "$src" "$dest"
    fi
  done
done
printf 'Installed: %s\nWorkflow: %s\n' "${skills[*]}" "$root/README.md"
