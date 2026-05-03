#!/bin/bash
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$BASE_DIR/config.cfg"

CPU=$(top -bn1 | grep "Cpu(s)" | awk -F',' '{print 100 - $4}' | awk '{print int($1)}')
TIME=$(date "+%Y-%m-%d %H:%M:%S")

[ "$CPU" -gt "$CPU_THRESHOLD" ] && STATUS="ALERT" || STATUS="PASS"

echo "$TIME CPU: $CPU% [$STATUS]" >> "$BASE_DIR/logs/health.log"
echo "CPU,$CPU,$CPU_THRESHOLD,$STATUS"
