#!/usr/bin/env bash
# List what each enabled provider offers now, and the models.yaml ids nobody offers.
set -euo pipefail

config="$(dirname "$(readlink -f "$0")")/models.yaml"
app="$HOME/.config/Claude/claude-desktop-extra.json"
codex="$HOME/.codex/models_cache.json"

enabled() { [[ $(yq ".providers.$1.enabled" "$config") == true ]]; }

found=""
add() { # provider, ids (one per line)
    printf '%s: %s\n' "$1" "$(tr '\n' ' ' <<<"$2")"
    found+="$2"$'\n'
}

if enabled claude; then ids=$(yq -r '.providers.claude.models[]' "$config"); add claude "$ids"; fi
if enabled gateway; then
    # only ids are read: keys live in another file
    ids=$(jq -r '.customModels.providers[] | select(.id == "gateway") | .models[].id' "$app")
    add gateway "$ids"
fi
if enabled codex; then ids=$(jq -r '.models[].slug' "$codex"); add codex "$ids"; fi
if enabled agy; then ids=$(agy models | cut -f1 | grep '^gemini'); add agy "$ids"; fi

echo "unavailable:"
yq -r '.tiers[][], .tasks[][]' "$config" | sort -u | grep -vxF -f <(grep . <<<"$found") | sed 's/^/  /' || true
