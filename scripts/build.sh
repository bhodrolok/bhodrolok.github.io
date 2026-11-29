#!/usr/bin/env bash
# Build the site the way the footer expects it:
#   1. collect git metadata (build-info.json)
#   2. build once and measure how long it takes
#   3. store that duration in build-info.json
#   4. build again so the footer shows the measured value
#
# Extra arguments are passed through to `zola build`.
set -euo pipefail

cd "$(dirname "$0")/.."

if ! command -v zola >/dev/null 2>&1; then
  echo "error: zola is not installed (https://www.getzola.org/documentation/getting-started/installation/)" >&2
  exit 1
fi

./scripts/build-info.sh

start=$(date +%s%N)
zola build "$@"
end=$(date +%s%N)

ms=$(( (end - start) / 1000000 ))
secs=$(awk -v ms="$ms" 'BEGIN { printf "%.3f", ms / 1000 }')

./scripts/build-info.sh --build-seconds "$secs"

zola build "$@" >/dev/null
echo "Generated site in about ${secs}s -> public/"
