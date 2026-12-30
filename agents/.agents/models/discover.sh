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
if enabled litellm; then
    ids=""
    env_file="$HOME/vms/litellm/.env"
    if [ -r "$env_file" ]; then
        key=$(sed -n 's/^LITELLM_MASTER_KEY=//p' "$env_file" | head -n1)
        if [ -n "$key" ]; then
            ids=$(curl -s -m 2 -H "Authorization: Bearer $key" http://127.0.0.1:4000/v1/models | jq -r '.data[]?.id' 2>/dev/null || true)
        fi
    fi
    if [ -z "$ids" ] && [ -r "$app" ]; then
        ids=$(jq -r '.customModels.providers[]? | select(.id == "litellm") | .models[]?.id' "$app" 2>/dev/null || true)
    fi
    add litellm "$ids"
fi
if enabled gateway; then
    # only ids are read: keys live in another file
    ids=$(jq -r '.customModels.providers[] | select(.id == "gateway") | .models[].id' "$app")
    add gateway "$ids"
fi
if enabled codex; then ids=$(jq -r '.models[].slug' "$codex"); add codex "$ids"; fi
if enabled agy; then
    ids=$(agy models | cut -f1 | grep '^gemini' | sed -E 's/-(low|medium|high|xhigh)$//' | sort -u || true)
    add agy "$ids"
fi

echo "unavailable:"
yq -r '.tiers[][], .roles[][]' "$config" | sort -u | grep -vxF -f <(grep . <<<"$found") | sed 's/^/  /' || true
