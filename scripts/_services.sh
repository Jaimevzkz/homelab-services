#!/usr/bin/env bash
# Shared service discovery for the homelab scripts.
# A directory under ~/homelab-services holding a compose file IS a service,
# so adding a new stack needs no edits here or in the scripts that source this.

BASE_DIR="${BASE_DIR:-$HOME/homelab-services}"

# Only acted on when -a is passed.
EXTENDED_SERVICES=("duplicati")

is_extended() {
    local candidate="$1" svc
    for svc in "${EXTENDED_SERVICES[@]}"; do
        [[ "$svc" == "$candidate" ]] && return 0
    done
    return 1
}

# Prints the services to act on, one per line. Pass -a to include extended ones.
discover_services() {
    local include_extended="${1:-}" dir name
    for dir in "$BASE_DIR"/*/; do
        name="$(basename "$dir")"
        [[ -f "$dir/docker-compose.yaml" || -f "$dir/docker-compose.yml" ]] || continue
        if is_extended "$name" && [[ "$include_extended" != "-a" ]]; then
            continue
        fi
        echo "$name"
    done
}
