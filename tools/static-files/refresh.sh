#!/usr/bin/env bash
# Refresh the static files the browser downloads, in a local copy of the site.
#
#   refresh.sh SITE_DIR
#
# Run it by hand. It copies the fonts component from the repository, writes the
# component manifest, checks everything, and only then replaces the contents of SITE_DIR
# (a checkout of the branch the site is published from). It never commits or
# pushes: review the result, then commit and push by hand.
#
# Environment:
#   BASE       base address the browser downloads the static files from
#              default https://hawkff.github.io/serenitty/
#   FONTS_URL  download address of fonts_component.zip written into the manifest
#              default ${BASE}components/fonts_component.zip
#   REPO       repository checkout, default the one this script is in
set -euo pipefail

site=${1:?usage: refresh.sh SITE_DIR}
BASE=${BASE:-https://hawkff.github.io/serenitty/}
FONTS_URL=${FONTS_URL:-${BASE}components/fonts_component.zip}
here=$(dirname "$(readlink -f "$0")")
REPO=${REPO:-$(dirname "$(dirname "$here")")}

[ -d "$site" ] || { echo "no such directory: $site" >&2; exit 1; }
[ -f "$REPO/build/components/query4_0.json" ] ||
  { echo "REPO=$REPO is not a checkout of this repository" >&2; exit 1; }

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/components"

fail() { echo "refresh: $*" >&2; exit 1; }

# The component manifest names the CRX by SHA-256 and size; both must match the file.
zip="$REPO/build/components/fonts_component.zip"
manifest="$REPO/build/components/query4_0.json"
sha=$(sha256sum "$zip" | cut -d' ' -f1)
size=$(stat -c %s "$zip")
grep -qi "\"sha256\": \"$sha\"" "$manifest" || fail "fonts_component.zip does not match the sha256 in query4_0.json"
grep -q "\"size\": $size\b" "$manifest" || fail "fonts_component.zip does not match the size in query4_0.json"
cp "$zip" "$tmp/components/"
# Escape the characters that are special in a sed replacement.
fonts_url_escaped=$(printf '%s' "$FONTS_URL" | sed -e 's/[&#\\]/\\&/g')
sed -E "s#\"url\": \"[^\"]*fonts_component\.zip\"#\"url\": \"$fonts_url_escaped\"#" "$manifest" > "$tmp/components/query4_0.json"
grep -qF "\"url\": \"$FONTS_URL\"" "$tmp/components/query4_0.json" || fail "could not set the fonts URL in query4_0.json"

# GitHub Pages would otherwise run the files through Jekyll.
: > "$tmp/.nojekyll"

rsync -a --checksum --delete --exclude .git --exclude CNAME "$tmp/" "$site/"

echo
echo "updated $site ($(du -sh --exclude .git "$site" | cut -f1))"
if git -C "$site" rev-parse --git-dir > /dev/null 2>&1; then
  git -C "$site" status --short
  echo "review, then: git -C $site add -A && git -C $site commit -m 'Update static files' && git -C $site push"
fi
