#!/usr/bin/env bash
# Refresh <lastmod> in public/sitemap.xml from each page's last git commit date.
# Run before a deploy whenever page content changed.
set -euo pipefail
cd "$(dirname "$0")/.."
for f in index members rush about; do
  d=$(git log -1 --format=%cs -- "public/$f.html")
  [ -n "$d" ] || continue
  loc=$([ "$f" = index ] && echo "/" || echo "/$f.html")
  perl -0pi -e "s|(<loc>https://[^<]*\Q$loc\E</loc>\s*<lastmod>)[0-9-]+|\${1}$d|" public/sitemap.xml
done
echo "sitemap lastmod refreshed:"
grep -E '<loc>|<lastmod>' public/sitemap.xml | paste - - | sed 's/^/  /'
