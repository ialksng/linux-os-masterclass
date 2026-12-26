#!/usr/bin/env bash
set -euo pipefail

# Safe read-only Linux health snapshot
echo "kernel=$(uname -sr)"
echo "cpus=$(nproc)"
echo "pagesize=$(getconf PAGESIZE)B"
free -h | awk 'NR==2 {print "mem_total="$2" mem_used="$3" mem_avail="$7}'
df -h / | awk 'NR==2 {print "root_size="$2" root_used_pct="$5}'
