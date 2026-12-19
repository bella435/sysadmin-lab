#!/bin/bash
THRESHOLD=80
USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "WARNING: disk usage is ${USAGE}%" >> ~/disk_alert.log
else
    echo "OK: disk usage is ${USAGE}%"
fi
