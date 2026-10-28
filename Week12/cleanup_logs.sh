#!/bin/bash
# cleanup_logs.sh - Deletes .log files older than N days (default 7)
# Usage: ./cleanup_logs.sh [-d directory] [-n days] [-t]
#   -d directory to clean | -n age in days | -t test (dry-run) mode

set -u

LOG_DIR="/var/log/myapp"
DAYS=7
DRY_RUN=false
SCRIPT_LOG="$HOME/cleanup_logs.log"

# Write a timestamped message to screen and script log
log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$SCRIPT_LOG"
}

# Print error and exit
die() {
    log "ERROR: $1"
    exit 1
}

# Parse options
while getopts "d:n:t" opt; do
    case "$opt" in
        d) LOG_DIR="$OPTARG" ;;
        n) DAYS="$OPTARG" ;;
        t) DRY_RUN=true ;;
        *) die "Invalid option. Usage: $0 [-d directory] [-n days] [-t]" ;;
    esac
done

# Error handling: validate input
[[ "$DAYS" =~ ^[0-9]+$ ]] || die "Days must be a whole number (got '$DAYS')."
[ -d "$LOG_DIR" ]         || die "Directory '$LOG_DIR' does not exist."
[ -r "$LOG_DIR" ]         || die "No read permission on '$LOG_DIR'."
[ -w "$LOG_DIR" ] || [ "$DRY_RUN" = true ] || die "No write permission on '$LOG_DIR' (try sudo)."

log "Starting cleanup: dir=$LOG_DIR, older than $DAYS days, dry-run=$DRY_RUN"

# Find regular *.log files older than N days
mapfile -t OLD_FILES < <(find "$LOG_DIR" -type f -name "*.log" -mtime +"$DAYS" 2>/dev/null)

if [ "${#OLD_FILES[@]}" -eq 0 ]; then
    log "No log files older than $DAYS days. Nothing to do."
    exit 0
fi

deleted=0
failed=0
for file in "${OLD_FILES[@]}"; do
    if [ "$DRY_RUN" = true ]; then
        log "[DRY-RUN] Would delete: $file"
    elif rm -f -- "$file"; then
        log "Deleted: $file"
        ((deleted++))
    else
        log "FAILED to delete: $file"
        ((failed++))
    fi
done

log "Done. Found=${#OLD_FILES[@]}, Deleted=$deleted, Failed=$failed"
[ "$failed" -eq 0 ] || exit 2