#!/bin/bash
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$BASE_DIR/config.cfg"

MEM=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2 * 100}')
TIME=$(date "+%Y-%m-%d %H:%M:%S")

[ "$MEM" -gt "$MEMORY_THRESHOLD" ] && STATUS="ALERT" || STATUS="PASS"

echo "$TIME MEMORY: $MEM% [$STATUS]" >> "$BASE_DIR/logs/health.log"
echo "MEMORY,$MEM,$MEMORY_THRESHOLD,$STATUS"
