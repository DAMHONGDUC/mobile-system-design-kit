#!/usr/bin/env bash
# Docs stay short and their links resolve.
set -u
cd "$(dirname "$0")/.." || exit 1
failed=0

limit() {
  local lines
  lines=$(wc -l <"$1") || { failed=1; return; }
  [ "$lines" -le "$2" ] || { echo "✘ $1: $lines lines, limit $2"; failed=1; }
}
limit README.md 80
limit docs/rules/COMPONENTS.md 100
limit docs/guides/RESPONSIVE.md 120

while IFS= read -r doc; do
  case $doc in README.md | docs/rules/COMPONENTS.md | docs/guides/RESPONSIVE.md) ;; *) echo "✘ $doc: not one of the kit's three docs"; failed=1 ;; esac
  while IFS= read -r link; do
    [ -e "$(dirname "$doc")/${link%%#*}" ] || { echo "✘ $doc: dead link $link"; failed=1; }
  done < <(grep -oE '\]\([^)#][^)]*\)' "$doc" | sed 's/^](//; s/)$//' | grep -v '://')
done < <(git ls-files --cached --others --exclude-standard '*.md' | while IFS= read -r file; do [ -e "$file" ] && echo "$file"; done)

[ $failed = 0 ] && echo "✔ docs"
exit $failed
