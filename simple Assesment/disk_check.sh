#!/bin/bash

DISK_USAGE=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$DISK_USAGE" -gt 70 ]; then
    echo "WARNING: Disk usage is above 70%!"
else
    echo "Disk usage is normal."
fi

