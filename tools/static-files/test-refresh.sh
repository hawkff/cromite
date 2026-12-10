#!/usr/bin/env bash
# Offline test of refresh.sh with a fake repository.
set -euo pipefail
here=$(dirname "$(readlink -f "$0")")
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT

mkdir -p "$t/repo/build/components" "$t/site/filters"
head -c 4096 /dev/urandom > "$t/repo/build/components/fonts_component.zip"
sha=$(sha256sum "$t/repo/build/components/fonts_component.zip" | cut -d' ' -f1)
cat > "$t/repo/build/components/query4_0.json" <<EOF
)]}' {"urls": [ { "url": "https://hawkff.github.io/serenitty/components/fonts_component.zip" } ],
"out": { "sha256": "${sha^^}" }, "size": 4096 }
EOF
# A file the site no longer serves must go.
printf '! Title: old\n' > "$t/site/filters/old.txt"

run() { REPO="$t/repo" BASE=https://example.org/x/ "$here/refresh.sh" "$t/site" > "$t/log" 2>&1; }

run || { cat "$t/log"; echo "FAIL: first run"; exit 1; }
for f in components/fonts_component.zip components/query4_0.json .nojekyll; do
  [ -f "$t/site/$f" ] || { echo "FAIL: missing $f"; exit 1; }
done
[ ! -e "$t/site/filters" ] || { echo "FAIL: filters/ left on the site"; exit 1; }
grep -q '"url": "https://example.org/x/components/fonts_component.zip"' "$t/site/components/query4_0.json" ||
  { echo "FAIL: manifest URL"; exit 1; }

# A fonts pack that does not match the manifest must abort and leave the site untouched.
cp "$t/site/components/query4_0.json" "$t/before.json"
head -c 4096 /dev/urandom > "$t/repo/build/components/fonts_component.zip"
if run; then echo "FAIL: mismatched fonts pack accepted"; exit 1; fi
cmp -s "$t/before.json" "$t/site/components/query4_0.json" || { echo "FAIL: site changed after error"; exit 1; }

echo "PASS"
