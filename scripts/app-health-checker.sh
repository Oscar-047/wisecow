
if [ -z "$1" ]; then
    echo "Usage: $0 <URL>"
    echo "Example: $0 http://localhost:4499"
    exit 2
fi

URL="$1"
TIMEOUT=5
LOG_FILE="/tmp/app-health-checker.log"


log() {
    timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $1"
    echo "[$timestamp] $1" >> "$LOG_FILE"
}

status=$(curl -s -o /dev/null -w "%{http_code}" --max-time "$TIMEOUT" "$URL" 2>/dev/null)
curl_exit=$?


if [ "$curl_exit" -ne 0 ]; then
    log "DOWN: $URL — request failed (curl exit $curl_exit, timeout ${TIMEOUT}s)"
    exit 1
fi

if [ "$status" -ge 200 ] && [ "$status" -lt 300 ]; then
    log "UP: $URL — HTTP $status"
    exit 0
else
    log "DOWN: $URL — HTTP $status"
    exit 1
fi