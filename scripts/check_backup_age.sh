#!/usr/bin/env bash
# =============================================================================
#  Zabbix Custom Check — Age (in hours) of the Newest Database Backup Archive
#  Author : Jean Amaral (Reference Template — Sanitized)
#  Returns: Integer hours since newest matching file was modified, or -1 if none.
# =============================================================================
set -euo pipefail

BACKUP_DIR="${1:-}"
PATTERN="${2:-*.gz}"

if [[ -z "${BACKUP_DIR}" || ! -d "${BACKUP_DIR}" ]]; then
    echo "-1"
    exit 0
fi

# Find newest matching backup file using modification epoch timestamp
LATEST_MTIME="$(find "${BACKUP_DIR}" -maxdepth 2 -type f -name "${PATTERN}" -printf '%T@\n' 2>/dev/null | sort -nr | head -n1 || true)"

if [[ -z "${LATEST_MTIME}" ]]; then
    echo "-1"
    exit 0
fi

NOW_EPOCH="$(date +%s)"
LATEST_EPOCH="${LATEST_MTIME%.*}"
AGE_SECONDS=$(( NOW_EPOCH - LATEST_EPOCH ))

if (( AGE_SECONDS < 0 )); then
    AGE_SECONDS=0
fi

echo $(( AGE_SECONDS / 3600 ))
