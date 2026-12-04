#!/usr/bin/env bash

set -euo pipefail

source "$(dirname "$(readlink -f "$0")")/_services.sh"

# Function to print info
info() {
    echo -e "\033[1;34m[PULL]\033[0m $1"
}

mapfile -t SERVICES < <(discover_services "${1:-}")

for service in "${SERVICES[@]}"; do
    info "Pulling $service"
    (cd "$BASE_DIR/$service" && docker compose pull)
done

info "All services pulled"
