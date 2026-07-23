#!/bin/bash

#############################################
# Project: AWS S3 Backup Automation
# Description:
# Create a compressed backup of a Linux directory
# and upload it automatically to Amazon S3.
#############################################

#=========================
# Variables
#=========================

time=$(date +"%m-%d-%Y_%H-%M-%S")

backup_source="/home/ec2-user/bash"
destination="/home/ec2-user/backup"

filename="file-backup-$time.tar.gz"

log_file="/home/ec2-user/backup/logfile.log"

s3_bucket="s3-bash-new2"

file_to_upload="$destination/$filename"

#=========================
# Check AWS CLI
#=========================

if ! command -v aws &> /dev/null
then
    echo "AWS CLI is not installed."
    exit 1
fi

#=========================
# Check if backup already exists
#=========================

if [ -f "$file_to_upload" ]
then
    echo "Error: $filename already exists." | tee -a "$log_file"
    exit 1
fi

#=========================
# Create Backup
#=========================

tar -czvf "$file_to_upload" "$backup_source"

if [ $? -ne 0 ]
then
    echo "Backup creation failed." | tee -a "$log_file"
    exit 1
fi

echo "$(date): Backup created successfully." | tee -a "$log_file"

#=========================
# Upload Backup to Amazon S3
#=========================

if aws s3 cp "$file_to_upload" "s3://$s3_bucket"
then
    echo "$(date): File uploaded successfully to S3 bucket: $s3_bucket" | tee -a "$log_file"
else
    echo "$(date): Failed to upload backup to S3." | tee -a "$log_file"
    exit 1
fi

~
