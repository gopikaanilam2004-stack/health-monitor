#!/bin/bash
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$BASE_DIR/config.cfg"

RESULTS=()
ALERT=0

echo "===== SYSTEM HEALTH ====="

while read SERVER; do
[ -z "$SERVER" ] && continue

echo "---- $SERVER ----"

if [ "$SERVER" == "localhost" ]; then
cd "$BASE_DIR"

RESULTS+=("localhost,$(bash checks/cpu.sh)")
RESULTS+=("localhost,$(bash checks/memory.sh)")
RESULTS+=("localhost,$(bash checks/disk.sh)")

while read line; do
RESULTS+=("localhost,$line")
done < <(bash checks/services.sh)

else
SSH="ssh root@$SERVER"

RESULTS+=("$SERVER,$($SSH 'cd /root/health-monitor && bash checks/cpu.sh')")
RESULTS+=("$SERVER,$($SSH 'cd /root/health-monitor && bash checks/memory.sh')")
RESULTS+=("$SERVER,$($SSH 'cd /root/health-monitor && bash checks/disk.sh')")

while read line; do
RESULTS+=("$SERVER,$line")
done < <($SSH "cd /root/health-monitor && bash checks/services.sh")
fi

done < servers/servers.txt

for r in "${RESULTS[@]}"; do
echo "$r"
[[ "$r" == *"ALERT"* ]] && ALERT=1
done

bash generate_report.sh "${RESULTS[@]}"

if [ "$EMAIL_ALERT" == "yes" ] && [ $ALERT -eq 1 ]; then
bash email_alert.sh "ALERT DETECTED" "$EMAIL"
fi

bash graph.sh
