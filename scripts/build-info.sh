#!/bin/sh
# Collect git metadata used by the adda theme.
#
# Output (default: build-info.json in the project root):
#   site   -> latest revision of the whole repo
#   pages  -> per content file: created, modified, iteration count, last sha
#   recent -> the most recently modified pages, newest first
#
# The theme reads this through load_data(..., required=false), so a missing
# file (or a plain `zola serve` without running this) degrades gracefully.
set -eu

cd "$(dirname "$0")/.."

OUT="build-info.json"
build_seconds=""
while [ $# -gt 0 ]; do
  case "$1" in
    --build-seconds) build_seconds="${2:-}"; shift 2 ;;
    *) OUT="$1"; shift ;;
  esac
done

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  printf '{"site":null,"pages":[],"recent":[]}\n' > "$OUT"
  exit 0
fi

json_escape() {
  printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g'
}

sha=$(git rev-parse --short HEAD 2>/dev/null || printf '')
sha_full=$(git rev-parse HEAD 2>/dev/null || printf '')
branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || printf 'main')
commit_date=$(git log -1 --format=%cI HEAD 2>/dev/null || printf '')
generated_at=$(date -u +%Y-%m-%dT%H:%M:%SZ)

pages=$(mktemp)
recent=$(mktemp)
trap 'rm -f "$pages" "$recent"' EXIT
: > "$pages"
: > "$recent"

if [ -n "$sha_full" ]; then
  for f in $(git ls-files content | grep -E '\.md$'); do
    [ -f "$f" ] || continue

    rel=${f#content/}
    case "$rel" in
      _index.md) url="/" ;;
      */_index.md) url="/${rel%/_index.md}/" ;;
      *.md) url="/${rel%.md}/" ;;
      *) continue ;;
    esac
    title=$(printf '%s' "$url" | sed 's:/$::')
    [ -n "$title" ] || title="/"

    last_iso=$(git log -1 --format=%cI -- "$f" 2>/dev/null || true)
    [ -n "$last_iso" ] || continue
    last_ts=$(git log -1 --format=%ct -- "$f" 2>/dev/null || printf '0')
    first_iso=$(git log --follow --reverse --format=%cI -- "$f" 2>/dev/null | head -n 1)
    iterations=$(git log --follow --oneline -- "$f" 2>/dev/null | wc -l | tr -d ' ')
    last_sha=$(git log -1 --format=%h -- "$f" 2>/dev/null || true)

    if [ -z "$first_iso" ]; then
      first_iso=$last_iso
    fi

    entry="{\"path\":\"$(json_escape "$f")\",\"rel\":\"$(json_escape "$rel")\",\"url\":\"$(json_escape "$url")\",\"title\":\"$(json_escape "$title")\",\"created\":\"$first_iso\",\"modified\":\"$last_iso\",\"iterations\":${iterations:-0},\"last_sha\":\"$last_sha\"}"
    printf '%s\n' "$entry" >> "$pages"
    if [ "$rel" != "_index.md" ]; then
      printf '%s\t%s\n' "$last_ts" "$entry" >> "$recent"
    fi
  done
fi

if [ -n "$sha_full" ]; then
  if [ -n "$build_seconds" ]; then
    site_json=$(printf '{"sha":"%s","sha_full":"%s","branch":"%s","commit_date":"%s","generated_at":"%s","build_seconds":%s}' \
      "$sha" "$sha_full" "$branch" "$commit_date" "$generated_at" "$build_seconds")
  else
    site_json=$(printf '{"sha":"%s","sha_full":"%s","branch":"%s","commit_date":"%s","generated_at":"%s"}' \
      "$sha" "$sha_full" "$branch" "$commit_date" "$generated_at")
  fi
elif [ -n "$build_seconds" ]; then
  site_json=$(printf '{"build_seconds":%s}' "$build_seconds")
else
  site_json="null"
fi

{
  printf '{\n'
  printf '  "site": %s,\n' "$site_json"
  printf '  "pages": ['
  if [ -s "$pages" ]; then
    paste -sd, "$pages"
  fi
  printf '],\n'
  printf '  "recent": ['
  if [ -s "$recent" ]; then
    sort -r "$recent" | head -n 6 | cut -f2- | paste -sd, -
  fi
  printf ']\n}\n'
} > "$OUT"

echo "Wrote $OUT ($(wc -l < "$pages" | tr -d ' ') pages)"
