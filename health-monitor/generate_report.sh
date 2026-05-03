#!/bin/bash
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
REPORT="$BASE_DIR/reports/report.html"

echo "<html><body>" > $REPORT
echo "<h2>Server Health Report</h2>" >> $REPORT
echo "<table border='1'>" >> $REPORT
echo "<tr><th>Server</th><th>Component</th><th>Usage</th><th>Threshold</th><th>Status</th></tr>" >> $REPORT

for entry in "$@"; do
SERVER=$(echo $entry | cut -d',' -f1)
COMP=$(echo $entry | cut -d',' -f2)
USE=$(echo $entry | cut -d',' -f3)
THR=$(echo $entry | cut -d',' -f4)
STAT=$(echo $entry | cut -d',' -f5)

COLOR="green"
[ "$STAT" == "ALERT" ] && COLOR="red"

echo "<tr style='color:$COLOR'><td>$SERVER</td><td>$COMP</td><td>$USE</td><td>$THR</td><td>$STAT</td></tr>" >> $REPORT
done

echo "</table><h3>Logs</h3><pre>" >> $REPORT
tail -10 logs/health.log >> $REPORT
echo "</pre></body></html>" >> $REPORT
