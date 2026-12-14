#!/usr/bin/env bash
# Report filesystems at or above a configurable usage threshold.
set -euo pipefail

THRESHOLD="${1:-80}"
if ! [[ "$THRESHOLD" =~ ^[0-9]+$ ]] || (( THRESHOLD < 1 || THRESHOLD > 100 )); then
  echo "Usage: $0 [threshold_percent: 1-100]" >&2
  exit 2
fi

echo "Disk usage threshold: ${THRESHOLD}%"
df -P -x tmpfs -x devtmpfs | awk -v threshold="$THRESHOLD" '
  NR == 1 { print; next }
  {
    usage=$5
    gsub(/%/, "", usage)
    if (usage + 0 >= threshold) {
      print "WARNING: " $0
      found=1
    }
  }
  END {
    if (!found) print "OK: no filesystem is at or above the threshold."
  }
'
