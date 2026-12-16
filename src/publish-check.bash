#!/usr/bin/env bash

set -eou pipefail

PROJECT_DIR="$(pwd)"

if [[ ! -f "$PROJECT_DIR/Cargo.toml" ]]; then
    echo "Cargo.toml not found in $PROJECT_DIR"
    exit 1
fi

cargo package --list
cargo publish --dry-run