#!/bin/bash
# Sync labels from labels.yml to repos in the org: create or update, never delete.
# Usage: ./scripts/label-sync.sh <org-name> [repo1 repo2 ...]
# If no repos specified, applies to all repos in the org.

set -euo pipefail

ORG=${1:?Usage: label-sync.sh <org-name> [repo1 repo2 ...]}
shift

LABELS="$(cd "$(dirname "$0")/.." && pwd)/labels.yml"

if [ $# -eq 0 ]; then
    REPOS=$(gh repo list "$ORG" --no-archived --limit 1000 --json name --jq '.[].name')
else
    REPOS="$*"
fi

# Read labels.yml into "name<TAB>color<TAB>description" lines.
# Format: one "- name:" block per label with color and description lines.
parse() {
    local name="" color="" desc="" line
    while IFS= read -r line || [ -n "$line" ]; do
        if [[ $line =~ ^-[[:space:]]+name:[[:space:]]*\"?([^\"]+)\"?[[:space:]]*$ ]]; then
            if [ -n "$name" ]; then printf '%s\t%s\t%s\n' "$name" "$color" "$desc"; fi
            name="${BASH_REMATCH[1]}" color="" desc=""
        elif [[ $line =~ ^[[:space:]]+color:[[:space:]]*\"?([0-9a-fA-F]{6})\"? ]]; then
            color="${BASH_REMATCH[1]}"
        elif [[ $line =~ ^[[:space:]]+description:[[:space:]]*\"(.*)\"[[:space:]]*$ ]]; then
            desc="${BASH_REMATCH[1]}"
        fi
    done < "$LABELS"
    if [ -n "$name" ]; then printf '%s\t%s\t%s\n' "$name" "$color" "$desc"; fi
}

ROWS=$(parse)

for repo in $REPOS; do
    echo "Processing $ORG/$repo..."
    while IFS=$'\t' read -r name color desc; do
        if [ -z "$color" ]; then
            echo "  $name: no color in labels.yml" >&2
            exit 1
        fi
        echo "  $name"
        gh label create "$name" --repo "$ORG/$repo" --color "$color" --description "$desc" --force
    done <<< "$ROWS"
done

echo "Labels synced."
