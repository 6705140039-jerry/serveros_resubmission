#!/bin/bash
# Simple system monitor daemon
while true; do
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    MEM=$(free -m | awk 'NR==2{printf "%.1f%%", $3*100/$2}')
    DISK=$(df -h / | awk 'NR==2{print $5}')
    LOAD=$(uptime | awk -F'load average:' '{print $2}' | awk '{print $1}' | tr -d ',')
    echo "[$TIMESTAMP] Memory: $MEM | Disk: $DISK | Load: $LOAD"
    sleep 10
done
