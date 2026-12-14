#!/usr/bin/env bash
set -euo pipefail
umask 077
root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)

if [[ $# != 0 ]]; then
  echo 'Usage: bash install.sh' >&2
  exit 2
fi

: "${HOME:?Set HOME to your user directory}"
skills=(setup-workflow grill-me prototype write-spec split-work review-work implement qa close-feature what-now migrate-workflow tdd code-review codebase-design)
retired=(to-spec to-tickets to-milestones review-tickets implement-spec)
for name in "${skills[@]}"; do
  [[ -s "$root/skills/$name/SKILL.md" ]] || { echo "Missing skill: $name" >&2; exit 1; }
done

backup=''
park() {
  if [[ -z $backup ]]; then
    mkdir -p "$HOME/.omp/agent/backups"
    backup=$(mktemp -d "$HOME/.omp/agent/backups/anshuman-workflows-XXXXXXXX")
    printf 'Previous entries: %s\n' "$backup"
  fi
  mkdir -p "$backup/$2"
  mv "$1" "$backup/$2/"
}

for runtime in .agents .omp/agent .claude; do
  target="$HOME/$runtime/skills"
  mkdir -p "$target"
  for name in "${retired[@]}"; do
    dest="$target/$name"
    if [[ -L $dest ]]; then
      rm "$dest"
    elif [[ -e $dest ]]; then
      park "$dest" "$runtime"
    fi
  done
  for name in "${skills[@]}"; do
    dest="$target/$name"
    src="$root/skills/$name"
    [[ -L $dest && $dest -ef $src ]] && continue
    if [[ -L $dest ]]; then
      rm "$dest"
    elif [[ -e $dest ]]; then
      park "$dest" "$runtime"
    fi
    ln -s "$src" "$dest"
  done
done
printf 'Installed: %s\nWorkflow: %s\n' "${skills[*]}" "$root/README.md"
