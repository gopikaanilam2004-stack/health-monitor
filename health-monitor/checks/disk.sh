#!/bin/bash
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$BASE_DIR/config.cfg"

DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
TIME=$(date "+%Y-%m-%d %H:%M:%S")

[ "$DISK" -gt "$DISK_THRESHOLD" ] && STATUS="ALERT" || STATUS="PASS"

echo "$TIME DISK: $DISK% [$STATUS]" >> "$BASE_DIR/logs/health.log"
echo "DISK,$DISK,$DISK_THRESHOLD,$STATUS"
