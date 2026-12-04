#!/usr/bin/env bash
# Author: Vanshika
set -eu
if (( $# != 1 )); then echo 'Usage: ./backup.sh <folder>' >&2; exit 2; fi
if [[ ! -d "$1" ]]; then echo "Folder does not exist: $1" >&2; exit 2; fi
source_dir=$(realpath -- "$1")
dest="$HOME/DeveloperPortfolio_Backups"
mkdir -p -- "$dest"
dest=$(realpath -- "$dest")
case "$dest/" in "$source_dir/"*|"$source_dir/") echo 'Choose a source outside the backup destination hierarchy.' >&2; exit 2;; esac
if [[ "$source_dir" == / ]]; then echo 'Select a project directory.' >&2; exit 2; fi
stamp=$(date +%F_%H-%M-%S)
archive="$dest/backup_$stamp.tar.gz"
tmp=$(mktemp "$dest/.backup.XXXXXXXX")
trap 'rm -f -- "$tmp"' EXIT
if tar -czf "$tmp" -C "$(dirname -- "$source_dir")" -- "$(basename -- "$source_dir")" && ln -- "$tmp" "$archive"; then
  result="Created $(basename -- "$archive") ($(du -h -- "$archive" | cut -f1))"
  printf '%s %s\n' "$stamp" "$result" >> "$dest/backup.log"
  echo "$result"
else
  printf '%s Backup failed for %s\n' "$stamp" "$source_dir" >> "$dest/backup.log"
  exit 1
fi
