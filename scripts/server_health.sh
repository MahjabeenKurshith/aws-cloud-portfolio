#!/usr/bin/env bash
# Read-only summary of basic Linux server health.
set -u

section() { printf '\\n===== %s =====\\n' "$1"; }

section "Timestamp"
date -Is

section "Host"
hostname
uname -r
uptime

section "CPU"
if command -v nproc >/dev/null 2>&1; then
  printf 'Logical CPUs: '
  nproc
fi
if command -v lscpu >/dev/null 2>&1; then
  lscpu | grep -E '^(Architecture|CPU\\(s\\)|Model name):' || true
fi

section "Memory"
free -h

section "Filesystem"
df -hT

section "Inodes"
df -ih

section "Top processes by memory"
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -n 6

section "Running services (first 15)"
if command -v systemctl >/dev/null 2>&1; then
  systemctl --type=service --state=running --no-pager | head -n 18
fi
