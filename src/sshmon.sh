#!/bin/bash

# SSH Monitor Script (Bash Version)
# Watches auth.log (or secure) for SSH connection/disconnection events

LOGFILE="/var/log/auth.log"       # Change to /var/log/secure on CentOS/RHEL
OUTPUT_LOG="/var/log/sshmon/sshmon.log"  # Log file to write the output

# Ensure log file exists and is writable
touch "$OUTPUT_LOG"
chmod 644 "$OUTPUT_LOG"

echo "Monitoring SSH connections in $LOGFILE..." >> "$OUTPUT_LOG"

# Tail the log file in real time and redirect the output to sshmon.log
tail -F "$LOGFILE" | while read -r line; do
    if [[ "$line" =~ Accepted\ .*for\ ([a-zA-Z0-9._-]+)\ from\ ([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+) ]]; then
        USER="${BASH_REMATCH[1]}"
        IP="${BASH_REMATCH[2]}"
        TIME=$(echo "$line" | awk '{print $1, $2, $3}')
        echo -e "[$TIME] ✅ CONNECTED    : $USER from $IP" >> "$OUTPUT_LOG"
    elif [[ "$line" =~ Disconnected\ from\ user\ ([a-zA-Z0-9._-]+)\ ([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+) ]]; then
        USER="${BASH_REMATCH[1]}"
        IP="${BASH_REMATCH[2]}"
        TIME=$(echo "$line" | awk '{print $1, $2, $3}')
        echo -e "[$TIME] ❌ DISCONNECTED : $USER from $IP" >> "$OUTPUT_LOG"
    fi
done
