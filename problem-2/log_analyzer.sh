#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="${1:-$SCRIPT_DIR/sample_access.log}"

if [[ ! -f "$LOG_FILE" ]]; then
    echo "ERROR: Log file not found: $LOG_FILE"
    exit 1
fi

status_codes() {
    awk -F '"' '{
        response = $3
        sub(/^[[:space:]]+/, "", response)
        split(response, fields, /[[:space:]]+/)
        if (fields[1] ~ /^[0-9][0-9][0-9]$/)
            print fields[1]
    }' "$LOG_FILE"
}

TOTAL=$(status_codes | wc -l | tr -d '[:space:]')

ERROR_404=$(status_codes | awk '$1 == "404" { count++ } END { print count+0 }')

echo "======================================"
echo "       NGINX LOG ANALYZER REPORT"
echo "======================================"

echo ""
echo "Log file: $LOG_FILE"
echo "Total HTTP requests: $TOTAL"
echo "404 Errors: $ERROR_404"

echo ""
echo "HTTP Status Code Summary:"
status_codes | sort | uniq -c | sort -nr

echo ""
echo "Top 5 Requested Pages:"
awk -F '"' '{
    split($2, request, /[[:space:]]+/)
    if (request[2] != "")
        print request[2]
}' "$LOG_FILE" | sort | uniq -c | sort -nr | sed -n '1,5p'

echo ""
echo "Top 5 IP Addresses:"
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr | sed -n '1,5p'

echo ""
echo "======================================"
echo "          ANALYSIS COMPLETED"
echo "======================================"