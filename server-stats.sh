#!/bin/bash

echo "============================="
echo "      SERVER PERFORMANCE"
echo "============================"
echo "Generated on: $(date)"
echo ""
echo "Server Statistics Report"

echo ""
echo "CPU USAGE"
echo "---------------------------"

CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}'|cut -d ',' -f1)

CPU_USAGE=$(awk "BEGIN {printf \"%.2f\", 100 - $CPU_IDLE}")

echo "CPU USAGE: $CPU_USAGE%"

echo ""

echo "MEMORY USAGE"

echo "--------------------------"

TOTAL_RAM=$(free | awk 'NR==2 {print $2}')
USED_RAM=$(free | awk 'NR==2 {print $3}')
FREE_RAM=$(free | awk 'NR==2 {print $4}')

RAM_PERCENTAGE=$(awk "BEGIN {printf \"%.2f\", ($USED_RAM/$TOTAL_RAM)*100}")

echo "Total RAM: $TOTAL_RAM KB"
echo "USED RAM: $USED_RAM KB"
echo "Free RAM: $FREE_RAM KB"
echo "RAM Usage: $RAM_PERCENTAGE%"

echo ""
echo "DISK USAGE"
echo "-------------------------"

TOTAL_DISK=$(df -h / | awk 'NR==2 {print $2}')
USED_DISK=$(df -h / | awk 'NR==2 {print $3}')
FREE_DISK=$(df -h / |awk 'NR==2 {print $4}')
DISK_PERCENTAGE=$(df -h / | awk 'NR==2 {print $5}')

echo "Total Disk: $TOTAL_DISK"
echo "Used Disk: $USED_DISK"
echo "Available Disk: $FREE_DISK"
echo "Disk Usage: $DISK_PERCENTAGE"

echo ""
echo "TOP 5 PROCESSES BY CPU USAGE"
echo "---------------------------"

ps aux --sort=-%cpu | head -n 6

echo ""
echo "TOP 5 PROCESSES BY MEMORY USAGE"
echo "---------------------------"

ps aux --sort=-%mem | head -n 6

echo "OS INFORMATION"
echo "---------------------------"

cat /etc/os-release | grep PRETTY_NAME | cut -d '"' -f2

echo ""
echo "SYSYEM UPTIME"
echo "----------------------------"

uptime -p
