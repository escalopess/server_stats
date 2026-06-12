#!/bin/bash


mi_cpu=$(LANG=C top -bn2 -d 1 | grep -i "cpu(s)" | tail -n 1 | awk '{print 100 - $8}')

echo "Total CPU usage: $mi_cpu%"
echo ""
mi_memoria=$(free | grep Mem | awk '{print ($3/$2)*100}')

echo "Total memory usage: $mi_memoria%"
echo ""
mi_disco=$(df -h / | grep /dev/root | awk '{print ($5)}')

echo "Total Disk usage: $mi_disco"
echo ""
echo "--- Top 5 processes by CPU usage ---"
echo ""
ps -eo pcpu,pmem,cmd --sort=-pcpu | head -n 6
echo ""

echo "--- Top 5 processes by memory usage ---"
echo ""
ps -eo pmem,pcpu,cmd --sort=-pmem | head -n 6
echo ""
echo "--- OS RELEASE ----"
echo ""
cat /etc/os-release | grep PRETTY_NAME
echo ""
uptime
echo ""
echo "--- Failed Login Attempts ---"
grep -c "Failed" /var/log/auth.log
