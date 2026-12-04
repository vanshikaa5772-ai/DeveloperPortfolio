#!/usr/bin/env bash
# Author: Vanshika
# Run from the repository root on the Linux machine used for evaluation.
set -eu
export LC_ALL=C
for cmd in 'ls -la ~' 'ps aux | head -10' 'df -h' 'free -h'; do
  printf '\n$ %s\n' "$cmd"
  case "$cmd" in
    'ls -la ~') ls -la ~ ;;
    'ps aux | head -10') ps aux | head -10 ;;
    'df -h') df -h ;;
    'free -h') free -h ;;
  esac
done > Linux/commands_output.txt
model=$(lscpu | awk -F: '/^Model name:/ {sub(/^ +/, "", $2); print $2}')
cores=$(lscpu -p=SOCKET,CORE | awk '!/^#/ {cores[$0]=1} END {print length(cores)}')
mem=$(free -h | awk '/^Mem:/ {print $2 " total, " $7 " available"}')
source /etc/os-release
os="$PRETTY_NAME; kernel $(uname -r)"
rootdev=$(findmnt -n -o SOURCE /)
storage=$(lsblk -snpro NAME,TYPE,SIZE,ROTA "$rootdev" 2>/dev/null | awk '$2=="disk" {print $1, $3, ($4==0 ? "non-rotational" : "rotational"); exit}' || true)
profile=$(mktemp)
trap 'rm -f "$profile"' EXIT
{
 echo '# Workstation profile'
 printf '\nCapture environment: %s. Hardware values are those exposed to this Linux session.\n\n' "${LAB_ENVIRONMENT:-Local Linux terminal}"
 echo '| Component | Specification |'; echo '| --- | --- |'
 printf '| CPU model and physical cores | %s; %s cores |\n' "$model" "$cores"
 printf '| Total and available memory | %s |\n' "$mem"
 printf '| Primary storage | %s |\n' "${storage:-Underlying disk unavailable in this environment}"
 printf '| Operating system and kernel | %s |\n\n' "$os"
 sed -n '/^## Binary Number Representation/,$p' Linux/system_profile.md
} > "$profile"
cat "$profile" > Linux/system_profile.md
