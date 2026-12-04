#!/usr/bin/env bash

set -euo pipefail

source "$(dirname "$(readlink -f "$0")")/_services.sh"

# Function to print info
info() {
    echo -e "\033[1;34m[LAUNCH]\033[0m $1"
}

mapfile -t SERVICES < <(discover_services "${1:-}")

for service in "${SERVICES[@]}"; do
    info "Starting $service"
    (cd "$BASE_DIR/$service" && docker compose up -d)
done

info "All services are up"
