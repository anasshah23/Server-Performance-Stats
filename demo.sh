#!/bin/bash

# -------------------------------
# Advanced Load & System Monitor
# Sends email alert if load exceeds threshold
# Includes CPU, Memory, Disk, and Top processes
# -------------------------------

# 1-minute load average (decimal)
load=$(awk '{print $0}' /proc/loadavg)

# Threshold for alert (adjust for your CPU cores)
threshold=0.0   # Set low for testing, 4-6 for production

# List of recipients (space-separated)
recipients="tempjoin2020@gmail.com anas.shah2332@gmail.com"

# Compare load with threshold (supports decimals)
if awk "BEGIN {exit !($load >= $threshold)}"; then

    # CPU usage (total)
    cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print 100-$8"% used"}')

    # Memory usage
    mem_info=$(free -h | awk 'NR==2{printf "Used: %s / Total: %s (%.2f%%)", $3, $2, $3*100/$2 }')

    # Disk usage (root partition)
    disk_info=$(df -h / | awk 'NR==2{printf "Used: %s / Total: %s (%s)", $3, $2, $5}')

    # Top 5 CPU-consuming processes
    top_cpu=$(ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6)

    # Top 5 memory-consuming processes
    top_mem=$(ps -eo pid,comm,%mem --sort=-%mem | head -n 6)

    # Construct email body
    email_body="ALERT: Load is $load on $(hostname)

CPU Usage: $cpu_usage
Memory Usage: $mem_info
Disk Usage: $disk_info

Top 5 CPU-consuming processes:
$top_cpu

Top 5 Memory-consuming processes:
$top_mem
"
# Subject line
    subject="ALERT: High Load on $(hostname) - Load=$load"

    # Send email to all recipients
    for recipient in $recipients; do
        echo "$email_body" | msmtp "$recipient"
    done
fi

echo "Executed Successfully! Load=$load, threshold=$threshold"

