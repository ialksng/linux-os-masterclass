#!/usr/bin/env bash
set -euo pipefail

# Strict mode: -e exit on error, -u unset var error, -o pipefail catch pipe errors
TMPDIR_DEMO="$(mktemp -d)"
trap 'rm -rf "$TMPDIR_DEMO"' EXIT   # Always cleans up, even on failure!

files=("app.log" "my report.txt" "data.csv")
for f in "${files[@]}"; do
  printf 'ok\n' > "$TMPDIR_DEMO/$f"   # ALWAYS double-quote expansions!
done

count() {
  local dir="$1"
  find "$dir" -maxdepth 1 -type f | wc -l | tr -d ' '
}

echo "created_files=$(count "$TMPDIR_DEMO") trap_cleanup=armed"
