#!/bin/bash
echo "=== Top 5 CPU ==="
ps aux --sort=-%cpu | head -6
echo
echo "=== Top 5 memory ==="
ps aux --sort=-%mem | head -6
echo
echo "=== Listening ports ==="
ss -tln
echo
echo "=== Disk usage ==="
df -h /
