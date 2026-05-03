#!/bin/bash
echo "CPU Usage Trend:"
grep CPU logs/health.log | tail -10 | awk '{print $4}' | tr -d '%' | while read val; do
printf "%3s%% | " "$val"
printf "%0.s#" $(seq 1 $((val/2)))
echo
done
