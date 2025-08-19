# SSH Client Monitor

Monitors SSH connection and disconnection events in real-time by tailing the system's authentication log file (`auth.log`)

It extracts relevant information such as the username, IP address, and timestamp, and logs these events in a structured format to a custom log file.

## Features

- Detects successful SSH login attempts
- Detects SSH disconnections
- Logs events with timestamps, usernames, and IP addresses
- Real-time monitoring using `tail -F`
- Lightweight and easy to deploy on most Linux systems

## Requirements

- Bash shell
- Access to `/var/log/auth.log` (Debian/Ubuntu) or `/var/log/secure` (CentOS/RHEL)
- Sudo/Root privileges to read system logs and write to `/var/log/sshmon/`

## Installation

Run `make install` and verify the service is running.

```bash
systemctl status sshmon.service
```

## Sample Event Log

```bash
[sshmon] (master) ~/./d/sshmon$ tail -f /var/log/sshmon/sshmon.log

[Aug 19 16:44:07] ✅ CONNECTED    : user from 192.168.1.11
[Aug 19 17:44:59] ❌ DISCONNECTED : user from 192.168.1.11
```

---
