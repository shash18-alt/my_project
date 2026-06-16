#!/usr/bin/env bash

echo "===== CPU INFO ====="
grep "cpu cores" /proc/cpuinfo | head -1

echo
echo "===== MEMORY INFO ====="
grep "MemTotal" /proc/meminfo

echo
echo "===== PID 1 COMMAND ====="
cat /proc/1/cmdline | tr '\0' ' '
echo

echo
echo "===== SYSTEM UPTIME ====="
cat /proc/uptime
echo

