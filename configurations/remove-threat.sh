#!/bin/bash
# Restricted Wazuh Active Response example.
# Deletes only direct child files in /var/tmp/FIM-Lab.
# Test only with EICAR in an isolated, authorized lab.

set -u

LOG_FILE="/var/ossec/logs/active-responses.log"
ALLOWED_DIR="/var/tmp/FIM-Lab"

log_message() {
    printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$1" >> "$LOG_FILE"
}

if ! command -v jq >/dev/null 2>&1; then
    log_message "ERROR: jq is not installed; response aborted"
    exit 1
fi

if ! IFS= read -r INPUT_JSON; then
    log_message "ERROR: no Active Response input received"
    exit 1
fi

FILENAME="$(printf '%s' "$INPUT_JSON" | jq -r '.parameters.alert.data.virustotal.source.file // empty')"
COMMAND="$(printf '%s' "$INPUT_JSON" | jq -r '.command // empty')"

if [ "$COMMAND" != "add" ]; then
    exit 0
fi

# Wazuh Active Response key-check handshake.
printf '%s\n' '{"version":1,"origin":{"name":"remove-threat","module":"active-response"},"command":"check_keys","parameters":{"keys":[]}}'

if ! IFS= read -r RESPONSE; then
    log_message "ERROR: missing Active Response key-check response"
    exit 1
fi

COMMAND2="$(printf '%s' "$RESPONSE" | jq -r '.command // empty')"
if [ "$COMMAND2" != "continue" ]; then
    log_message "Remove threat response aborted: key check did not continue"
    exit 0
fi

if [ -z "$FILENAME" ]; then
    log_message "Rejected response: no source file path in alert"
    exit 0
fi

# Accept only a direct file inside the dedicated directory.
# Canonicalize the parent directory to reject traversal and symlinked parents.
PARENT_DIR="$(dirname -- "$FILENAME")"
BASE_NAME="$(basename -- "$FILENAME")"
REAL_PARENT="$(realpath -e -- "$PARENT_DIR" 2>/dev/null || true)"

if [ "$REAL_PARENT" != "$ALLOWED_DIR" ] || [ "$BASE_NAME" = "." ] || [ "$BASE_NAME" = ".." ]; then
    log_message "Rejected file path: $FILENAME"
    exit 0
fi

if [ -f "$FILENAME" ] && [ ! -L "$FILENAME" ]; then
    if rm -f -- "$FILENAME"; then
        log_message "Successfully removed threat: $FILENAME"
    else
        log_message "Error removing threat: $FILENAME"
        exit 1
    fi
else
    log_message "Target missing, not a regular file, or is a symlink: $FILENAME"
fi

exit 0
