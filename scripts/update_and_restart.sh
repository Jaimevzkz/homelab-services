#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"

# Function to print info
info() {
    echo -e "\033[1;34m[INFO]\033[0m $1"
}

info "Update And Restart"
"$SCRIPT_DIR/down_all_services.sh" "${1:-}"
"$SCRIPT_DIR/pull_images.sh" "${1:-}"
"$SCRIPT_DIR/launch_services.sh" "${1:-}"
