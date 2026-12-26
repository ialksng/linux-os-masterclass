#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
TMP="$(mktemp)"
DEMO_DIR="$(mktemp -d /tmp/safe_clean_test_XXXXXX)"
trap 'rm -f "$TMP"; rm -rf "$DEMO_DIR"' EXIT
PASS=0
FAIL=0

echo "=== C Internals Tests (gcc -std=c11 -Wall -Wextra -Wpedantic -Werror -pthread) ==="
for f in $(find "$ROOT/c_internals" -name "*.c" | sort); do
  rel="${f#$ROOT/}"
  if gcc -std=c11 -Wall -Wextra -Wpedantic -Werror -O1 -pthread "$f" -o "$TMP"; then
    if out="$("$TMP")"; then
      echo "PASS: $rel | $(echo "$out" | tr '\n' '; ')"
      PASS=$((PASS+1))
    else
      echo "FAIL (run): $rel"; FAIL=$((FAIL+1))
    fi
  else
    echo "FAIL (compile): $rel"; FAIL=$((FAIL+1))
  fi
done

echo ""
echo "=== Bash Script Tests (bash -n + live run) ==="
for s in 01_strict_basics.sh 02_log_analyzer.sh 03_sys_health.sh; do
  fp="$ROOT/bash_scripts/$s"
  if bash -n "$fp" && out="$(bash "$fp")"; then
    echo "PASS: bash_scripts/$s | $(echo "$out" | tr '\n' '; ')"
    PASS=$((PASS+1))
  else
    echo "FAIL: bash_scripts/$s"; FAIL=$((FAIL+1))
  fi
done

# Test 04_safe_cleanup.sh: syntax + dry-run + refuse /etc + apply in /tmp
SC="$ROOT/bash_scripts/04_safe_cleanup.sh"
touch "$DEMO_DIR/old.tmp"
if bash -n "$SC" \
   && bash "$SC" "$DEMO_DIR" --dry-run | grep -q "old.tmp" \
   && [[ -f "$DEMO_DIR/old.tmp" ]] \
   && ! bash "$SC" /etc --dry-run >/dev/null 2>&1 \
   && bash "$SC" "$DEMO_DIR" --apply | grep -q "APPLIED" \
   && [[ ! -f "$DEMO_DIR/old.tmp" ]]; then
  echo "PASS: bash_scripts/04_safe_cleanup.sh | dry-run kept file; /etc refused; --apply removed old.tmp"
  PASS=$((PASS+1))
else
  echo "FAIL: bash_scripts/04_safe_cleanup.sh"; FAIL=$((FAIL+1))
fi

echo ""
echo "SUMMARY: PASS=$PASS FAIL=$FAIL"
exit "$FAIL"
