#!/usr/bin/env bash

set -eou pipefail

PROJECT_DIR="$(pwd)"

if [[ ! -f "$PROJECT_DIR/Cargo.toml" ]]; then
    echo "Error: Cargo.toml not found in $PROJECT_DIR"
    exit 1
fi

cargo fmt    --all -- --check
cargo clippy --all-targets --all-features -- --D warnings
cargo test   --all-features
cargo check  --all-targets --all-features

echo "All checks passed"