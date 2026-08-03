#!/usr/bin/env bash
# Push the current branch to ALL AetherSeed remotes, individually.
# Canonical: an3s (AN3S-CREATE). Mirrors: veralogix, an3s-at.
# Prefer push to origin/an3s; CI Mirror workflow syncs sisters automatically.
# This helper is for a manual full sync. One failing remote does not stop others.
#
# Usage: ./scripts/push_all.sh [branch]   (defaults to the current branch)
set -uo pipefail

declare -A REMOTES=(
  [an3s]="https://github.com/AN3S-CREATE/Vralogix-AetherSeed-OSINT.git"
  [veralogix]="https://github.com/veralogix-group-innovation/Vralogix-AetherSeed-OSINT.git"
  [an3s-at]="https://github.com/AN3S-at-CREATE/Vralogix-AetherSeed-OSINT.git"
)

BRANCH="${1:-$(git rev-parse --abbrev-ref HEAD)}"
echo "Pushing branch '$BRANCH' to all remotes..."

failed=()
# Stable order: canonical first, then mirrors
for name in an3s veralogix an3s-at; do
  url="${REMOTES[$name]}"
  if git remote get-url "$name" >/dev/null 2>&1; then
    git remote set-url "$name" "$url"
  else
    git remote add "$name" "$url"
  fi

  echo "  → $name ($url)"
  if ! git push "$name" "$BRANCH"; then
    echo "    ! push to '$name' FAILED"
    failed+=("$name")
  fi
done

if [ "${#failed[@]}" -ne 0 ]; then
  echo "Completed with failures: ${failed[*]}" >&2
  exit 1
fi
echo "All remotes updated."
