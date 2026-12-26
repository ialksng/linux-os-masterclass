#!/usr/bin/env bash
set -euo pipefail

# Safely clean *.tmp files ONLY inside an allowlisted directory (dry-run by default!)
ALLOWED_BASE="/tmp"
TARGET="${1:-}"
DRY_RUN="${2:---dry-run}"

if [[ -z "$TARGET" ]]; then
  echo "Usage: $0 <dir-under-/tmp> [--dry-run|--apply]" >&2
  exit 1
fi

REAL_TARGET="$(realpath -e -- "$TARGET")"
REAL_BASE="$(realpath -e -- "$ALLOWED_BASE")"

# Strict allowlist check: prevents "/", "/etc", or symlink escape!
if [[ "$REAL_TARGET" != "$REAL_BASE/"* ]]; then
  echo "REFUSED: $REAL_TARGET is outside allowlist $REAL_BASE/" >&2
  exit 2
fi

if [[ "$DRY_RUN" == "--dry-run" ]]; then
  echo "[DRY-RUN] Would remove:"
  find "$REAL_TARGET" -maxdepth 1 -type f -name '*.tmp' -print
elif [[ "$DRY_RUN" == "--apply" ]]; then
  find "$REAL_TARGET" -maxdepth 1 -type f -name '*.tmp' -delete
  echo "[APPLIED] Cleaned *.tmp in $REAL_TARGET"
else
  echo "Unknown mode: $DRY_RUN (use --dry-run or --apply)" >&2
  exit 3
fi
