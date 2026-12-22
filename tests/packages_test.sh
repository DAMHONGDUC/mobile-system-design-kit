#!/usr/bin/env bash
# Analyzes and tests every package at once. Frozen packages may use deprecated Flutter names; nothing else may.
set -u
cd "$(dirname "$0")/.." || exit 1
FLUTTER=${FLUTTER:-flutter}
LOGS=$(mktemp -d)
trap 'rm -rf "${LOGS:?}"' EXIT

check() {
  local package=$1 findings
  cd "$package" || return 1
  "$FLUTTER" pub get >/dev/null || return 1
  findings=$("$FLUTTER" analyze --no-pub 2>&1 | grep -E '^ *(error|warning|info) ' | { [[ $package == */legacy/* ]] && grep -v deprecated_member_use || cat; })
  [ -z "$findings" ] || { echo "$findings"; return 1; }
  [ ! -d test ] || "$FLUTTER" test --no-pub -r expanded
}

bash flutter/tool/widget_bodies.sh flutter/packages && echo "✔ widget bodies" || exit 1

packages=(flutter/packages/*/ flutter/legacy/*/)
pids=()
for package in "${packages[@]}"; do
  (check "${package%/}") >"$LOGS/$(basename "$package")" 2>&1 &
  pids+=($!)
done

failed=0
for i in "${!packages[@]}"; do
  name=$(basename "${packages[$i]}")
  if wait "${pids[$i]}"; then echo "✔ $name"; else echo "✘ $name"; cat "$LOGS/$name"; failed=1; fi
done
exit $failed
