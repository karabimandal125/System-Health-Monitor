#!/bin/bash
echo "== SYSTEM HEALTH REPORT =="
cpu=$(top -bn1 | grep "Cpu" | awk '{print 100 - $8}')
memory=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
disk=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
ping -c 1 google.com > /dev/null 2>&1

if [ $? -eq 0 ]
then
    internet="Connected"
else
    internet="Not Connected"
fi
if (( $(echo "$memory > 80" | bc -l) ))
then
    status="Warning: High Memory Usage"
elif [ $disk -gt 80 ]
then
    status="Warning: Disk Almost Full"
else
    status="System is Healthy"
fi
echo "CPU Usage: $cpu%"
echo "Memory Usage: $memory%"
echo "Disk Usage: $disk%"
echo "Internet: $internet"
echo "Status: $status"
echo "===== SYSTEM HEALTH REPORT =====" > report.txt
echo "CPU Usage: $cpu%" >> report.txt
echo "Memory Usage: $memory%" >> report.txt
echo "Disk Usage: $disk%" >> report.txt
echo "Internet: $internet" >> report.txt
echo "Status: $status" >> report.txt
