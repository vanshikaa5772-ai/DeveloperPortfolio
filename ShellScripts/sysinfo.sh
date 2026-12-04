#!/usr/bin/env bash
# Author: Vanshika
set -eu
export LC_ALL=C
printf 'System report | Vanshika | 2601410050 | %s\n' "$(date)"
lscpu | awk -F: '/^Model name:/ {sub(/^ +/, "", $2); print "CPU model:", $2}'
printf 'Physical cores: '
lscpu -p=SOCKET,CORE | awk '!/^#/ {cores[$0]=1} END {print length(cores)}'
free -h | awk '/^Mem:/ {print "Memory total:", $2, "| used:", $3}'
printf '\nTop 3 processes by CPU (percent, PID, command)\n'
ps -eo pcpu=,pid=,comm= | sort -nr | head -3
printf '\nReport generated successfully.\n'
