#!/bin/bash

LOGFILE="/var/log/vps-health.log"

DATE=$(date)

DISK=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
RAM=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2 * 100.0}')
LOAD=$(uptime | awk -F'load average:' '{ print $2 }')

echo "========== $DATE ==========" >> $LOGFILE
echo "Disk usage: ${DISK}%" >> $LOGFILE
echo "RAM usage: ${RAM}%" >> $LOGFILE
echo "Load average:$LOAD" >> $LOGFILE

# Warnings
if [ "$DISK" -gt 80 ]; then
    echo "WARNING: Disk usage above 80%" >> $LOGFILE
fi

if [ "$RAM" -gt 80 ]; then
    echo "WARNING: RAM usage above 80%" >> $LOGFILE
fi

echo "" >> $LOGFILE
