# AWS S3 Backup Automation using Bash

## Overview

This project automates Linux VM backups using Bash scripting.

The script creates a compressed backup of a Linux directory, uploads it automatically to Amazon S3 using AWS CLI, and runs on a schedule using Cron.

---

## Architecture

Linux VM
   ↓
Bash Script
   ↓
Create tar.gz Backup
   ↓
AWS CLI
   ↓
Amazon S3 Bucket

---

## Features

- Automated Linux VM backup
- File compression using tar.gz
- Upload backup to Amazon S3
- AWS CLI validation
- Scheduled execution using Cron
- Logging
- Error handling

---

## Technologies Used

- Bash
- Linux
- AWS EC2
- AWS CLI
- Amazon S3
- Cron

---

## Project Workflow

1. Check AWS CLI installation
2. Generate backup filename
3. Compress files using tar.gz
4. Upload backup to Amazon S3
5. Save logs
6. Run automatically using Cron

---

## Screenshots

### Bash Script

![](images/script.png)

---

### Backup Output

![](images/output.png)

---

### Amazon S3 Bucket

![](images/s3-bucket.png)

---

### Cron Schedule

![](images/cron.png)

---

## Future Improvements

- Restore Script
- Email Notifications
- Backup Rotation
- Backup Verification

---

## Author

Yousef Draz