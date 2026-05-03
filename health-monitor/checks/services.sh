#!/bin/bash
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$BASE_DIR/config.cfg"

TIME=$(date "+%Y-%m-%d %H:%M:%S")

for SERVICE in $SERVICES; do
systemctl is-active --quiet $SERVICE
if [ $? -eq 0 ]; then
STATUS="PASS"
else
STATUS="ALERT"
fi

echo "$TIME SERVICE: $SERVICE [$STATUS]" >> "$BASE_DIR/logs/health.log"
echo "SERVICE-$SERVICE,NA,NA,$STATUS"
done
