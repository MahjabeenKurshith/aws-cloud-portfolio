#!/usr/bin/env bash
# Collect a basic diagnostic snapshot. Review and redact before sharing.
set -euo pipefail

OUT="${1:-/tmp/server-diagnostics-$(date +%Y%m%d-%H%M%S).txt}"

{
  echo "=== DIAGNOSTICS ==="
  date -Is
  echo
  echo "=== HOST ==="
  hostnamectl 2>/dev/null || hostname
  echo
  echo "=== UPTIME ==="
  uptime
  echo
  echo "=== MEMORY ==="
  free -h
  echo
  echo "=== FILESYSTEMS ==="
  df -hT
  echo
  echo "=== INODES ==="
  df -ih
  echo
  echo "=== NETWORK INTERFACES ==="
  ip -br addr
  echo
  echo "=== TOP PROCESSES ==="
  ps -eo pid,ppid,stat,comm,%cpu,%mem --sort=-%cpu | head -n 12
  echo
  echo "=== FAILED SYSTEMD UNITS ==="
  systemctl --failed --no-pager 2>/dev/null || true
} > "$OUT"

chmod 600 "$OUT"
printf 'Diagnostic report created: %s\\n' "$OUT"
printf 'Review and redact it before sharing. It may contain identifying system details.\\n'
