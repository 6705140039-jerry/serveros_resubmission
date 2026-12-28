# Lab 11: Cron and Task Automation

## Objective
Learn how to schedule automated tasks using Cron in Ubuntu Server.

## Tasks Completed

### 1. Cron Scheduling
- Created a heartbeat task that runs every minute.
- Scheduled automated backups daily at 2:00 AM.
- Configured disk monitoring every 10 minutes.

### 2. Automated Backup
- Created backup.sh.
- Backed up important data from /srv/importantdata.
- Stored compressed backups in /backups.
- Kept the five most recent backups.
- Tested backup creation and verified archive contents.

### 3. System-wide Cron Jobs
- Created disk-monitor in /etc/cron.d/.
- Created cleanup-temp in /etc/cron.daily/.
- Tested the temporary file cleanup script.

### 4. Monitoring and Troubleshooting
- Checked Cron service using systemctl.
- Verified heartbeat logs.
- Checked backup logs.
- Created and tested cron-health.sh.

## Scripts Included

| File | Description |
|---|---|
| backup.sh | Automated backup script |
| cron-health.sh | Cron service health check |
| disk-monitor | Disk usage monitoring |
| cleanup-temp | Daily temporary file cleanup |

## Testing Results
- Cron service: Active
- Heartbeat task: Successful
- Backup creation: Successful
- Backup archive verification: Successful
- Cleanup script: Successful
- Disk monitoring: Verified

## Conclusion
Successfully completed the Cron and Task Automation practical lab using Ubuntu Server.
