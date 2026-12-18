
CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80
PROC_THRESHOLD=300

LOG_FILE="/tmp/health-monitor.log"


log() {
    timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $1"
    echo "[$timestamp] $1" >> "$LOG_FILE"
}


greater_than() {
    awk -v value="$1" -v threshold="$2" 'BEGIN { exit !(value > threshold) }'
}


cpu_idle=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d'%' -f1)
cpu_used=$(awk -v idle="$cpu_idle" 'BEGIN { printf "%.1f", 100 - idle }')

if greater_than "$cpu_used" "$CPU_THRESHOLD"; then
    log "WARNING: CPU usage ${cpu_used}% exceeds ${CPU_THRESHOLD}%"
else
    log "OK: CPU usage ${cpu_used}%"
fi

mem_total=$(free -m | awk '/^Mem:/ {print $2}')
mem_used=$(free -m | awk '/^Mem:/ {print $3}')
mem_pct=$(awk -v used="$mem_used" -v total="$mem_total" 'BEGIN { printf "%.1f", (used / total) * 100 }')

if greater_than "$mem_pct" "$MEM_THRESHOLD"; then
    log "WARNING: Memory usage ${mem_pct}% (${mem_used}/${mem_total} MB) exceeds ${MEM_THRESHOLD}%"
else
    log "OK: Memory usage ${mem_pct}% (${mem_used}/${mem_total} MB)"
fi

disk_pct=$(df -P / | awk 'NR==2 {print $5}' | cut -d'%' -f1)

if [ "$disk_pct" -gt "$DISK_THRESHOLD" ]; then
    log "WARNING: Disk usage ${disk_pct}% exceeds ${DISK_THRESHOLD}%"
else
    log "OK: Disk usage ${disk_pct}%"
fi


proc_count=$(ps -e --no-headers | wc -l)

if [ "$proc_count" -gt "$PROC_THRESHOLD" ]; then
    log "WARNING: Process count ${proc_count} exceeds ${PROC_THRESHOLD}"
else
    log "OK: Process count ${proc_count}"
fi
