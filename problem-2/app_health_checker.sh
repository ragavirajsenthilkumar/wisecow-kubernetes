#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

URL="${1:-https://localhost:8443}"
LOG_FILE="$SCRIPT_DIR/health_check.log"

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

RESULT=$(curl -k -sS -o /dev/null \
    -w '%{http_code} %{time_total}' \
    --connect-timeout 5 \
    --max-time 10 \
    "$URL" 2>/dev/null)

CURL_EXIT=$?

HTTP_STATUS=$(echo "$RESULT" | awk '{print $1}')
RESPONSE_TIME=$(echo "$RESULT" | awk '{print $2}')

if [[ "$CURL_EXIT" -eq 0 && "$HTTP_STATUS" =~ ^2[0-9][0-9]$ ]]; then
    STATUS="UP"
    MESSAGE="Application is working correctly"
else
    STATUS="DOWN"
    HTTP_STATUS="${HTTP_STATUS:-000}"
    RESPONSE_TIME="${RESPONSE_TIME:-N/A}"
    MESSAGE="Application is unavailable or returned an unsuccessful HTTP response"
fi

echo "======================================"
echo "       APPLICATION HEALTH CHECK"
echo "======================================"
echo "Application URL : $URL"
echo "HTTP Status     : $HTTP_STATUS"
echo "Response Time   : $RESPONSE_TIME seconds"
echo "Application     : $STATUS"
echo "Message         : $MESSAGE"
echo "======================================"

echo "[$TIMESTAMP] URL=$URL STATUS=$STATUS HTTP=$HTTP_STATUS RESPONSE_TIME=$RESPONSE_TIME" >> "$LOG_FILE"

if [[ "$STATUS" == "DOWN" ]]; then
    echo "ALERT: Application health check failed!"
    exit 1
fi

exit 0