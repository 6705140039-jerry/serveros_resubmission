# Lab 12 – Systemd Service Management

## Objective
Understand systemd service management, create custom services, configure automatic restart, manage service dependencies, create systemd timers, and monitor logs using journalctl.

## 1. Understand systemd
- Checked systemd version.
- Listed running services.
- Examined SSH service configuration.
- Learned about systemd unit types and locations.

## 2. Create a Custom Service
Created a system monitoring script named `sysmonitor.sh`.

The script monitors:
- Memory usage
- Disk usage
- System load
- Current timestamp

Created `sysmonitor.service` to run the monitoring script continuously.

## 3. Enable Auto-start and Auto-restart
Configured the service with:
- Type=simple
- Restart=on-failure
- RestartSec=5
- WantedBy=multi-user.target

Enabled the service at system startup and tested automatic restart by terminating its process.

Result:
- Service status: active (running)
- Service enabled: enabled
- Restart count: 1

## 4. Manage Dependencies and Timers
Created `alerter.service` with:
- After=sysmonitor.service
- Requires=sysmonitor.service

Created `diskreport.service` to record disk usage.

Created `diskreport.timer` to execute the disk report every two minutes.

## 5. Logging with journalctl
Practiced:
- Viewing service logs.
- Following logs in real time.
- Filtering logs by time.
- Viewing recent entries.
- Checking system errors.
- Checking journal disk usage.
- Cleaning archived logs older than seven days.

## 6. Final Verification

Results:
- sysmonitor service: active
- sysmonitor enabled: enabled
- diskreport timer: active
- Monitor log entries: 24

## Files Included

| File | Description |
|---|---|
| sysmonitor.sh | System monitoring script |
| sysmonitor.service | System monitoring service |
| alerter.service | Alert checker service |
| diskreport.service | Disk usage reporting service |
| diskreport.timer | Runs disk report every two minutes |
| README.md | Lab documentation |

## Conclusion

Successfully completed Lab 12 – Systemd Service Management. Learned how to create and manage systemd services, configure automatic startup and restart, establish service dependencies, schedule tasks using systemd timers, and monitor service logs using journalctl.
