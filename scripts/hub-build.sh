#!/usr/bin/env bash
# Hub landing build — stage static files into docs/ (GitHub Pages root, main/docs).
# Mirrors the Cyber site deploy pattern; CNAME is copied on EVERY build so a
# fresh wipe never drops the custom domain (the Cyber-site --fresh pitfall).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
rm -rf "$ROOT/docs"
mkdir -p "$ROOT/docs"
cp "$ROOT/index.html" "$ROOT/docs/index.html"
cp "$ROOT/CNAME" "$ROOT/docs/CNAME"
for f in robots.txt sitemap.xml; do
  [ -f "$ROOT/$f" ] && cp "$ROOT/$f" "$ROOT/docs/"
done
for d in assets img svg; do
  [ -d "$ROOT/$d" ] && cp -R "$ROOT/$d" "$ROOT/docs/"
done
echo "Hub build OK — docs/ has $(ls "$ROOT/docs" | wc -l | tr -d ' ') file(s)"