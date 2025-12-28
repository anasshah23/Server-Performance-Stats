# Server-Performance-Stats
Quick overview of server health and resource utilization.

A lightweight **Bash-based server monitoring script** that checks system load and sends email alerts when predefined thresholds are exceeded.

## Features

* Monitors **system load average**
* Captures **CPU, memory, and disk usage**
* Lists **top CPU- and memory-consuming processes**
* Sends **email alerts** using `msmtp`
* Supports **multiple recipients**
* Simple, cron-friendly, and production-ready

## Use Case

Ideal for **DevOps engineers, system administrators, and learners** who want basic server health monitoring without heavy monitoring tools.

## Requirements

* Linux system
* `bash`
* `msmtp` (configured SMTP client)
* Standard utilities: `awk`, `top`, `free`, `df`, `ps`

## How It Works

1. Reads the 1-minute system load average
2. Compares it against a defined threshold
3. Collects system performance statistics
4. Sends a detailed alert email when the threshold is exceeded

## Configuration

* Set the load threshold based on CPU cores
* Add one or more email recipients
* Customize the alert subject and message as needed

## Execution

Make the script executable and run:

```bash
chmod +x monitor.sh
./monitor.sh
```

## Automation

Can be scheduled using `cron` for periodic monitoring.

## Output

* Email alert with system statistics
* Console message confirming script execution

