#!/usr/bin/env bash
# Build the site the way the footer expects it:
#   1. collect git metadata (build-info.json)
#   2. build with zola
#   3. inject the measured build time into every generated HTML page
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

if [ -d public ]; then
  find public -type f -name '*.html' -print0 | xargs -0 -r sed -i "s/__ADDA_BUILD_TIME__/${secs}/g"
fi

echo "Generated site in about ${secs}s -> public/"
