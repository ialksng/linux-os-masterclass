#!/usr/bin/env bash
set -euo pipefail

# Real grep + awk + sort + uniq -c log analysis pipeline (zero temp clutter!)
LOG_SAMPLE=$(cat <<'EOF'
2026-12-26 INFO  GET /api/users 200
2026-12-26 ERROR POST /api/login 500
2026-12-26 INFO  GET /api/users 200
2026-12-26 WARN  GET /api/slow 429
2026-12-26 ERROR GET /api/orders 500
2026-12-26 ERROR POST /api/login 500
EOF
)

echo "=== Error Status Breakdown ==="
printf '%s\n' "$LOG_SAMPLE" \
  | grep -E 'ERROR' \
  | awk '{print $4, $5}' \
  | sort \
  | uniq -c \
  | sort -nr
