#!/usr/bin/env bash
# Local preview with fresh git metadata.
# Re-run this (or ./scripts/build-info.sh) after committing content changes
# to see updated "created / modified / iteration" values.
set -euo pipefail

cd "$(dirname "$0")/.."

./scripts/build-info.sh
exec zola serve "$@"
