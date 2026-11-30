#!/bin/bash
# Script 6: Quick System Health Report

echo "============================================"
echo "  SYSTEM HEALTH REPORT - $(date +%Y-%m-%d)"
echo "============================================"
echo ""
echo "[CPU INFO]"
grep -m1 "model name" /proc/cpuinfo | cut -d':' -f2 | xargs
echo ""
echo "[MEMORY USAGE]"
grep -E 'MemTotal|MemFree' /proc/meminfo
echo ""
echo "[DISK USAGE]"
df -h /c
echo ""
echo "[TOP 5 PROCESSES BY CPU TIME]"
powershell.exe -NoProfile -Command 'Get-Process | Sort-Object CPU -Descending | Select-Object -First 5 Id, ProcessName, CPU | Format-Table'
echo ""
echo "[UPTIME]"
powershell.exe -NoProfile -Command '(Get-Date) - (Get-CimInstance Win32_OperatingSystem).LastBootUpTime'
echo "============================================"
