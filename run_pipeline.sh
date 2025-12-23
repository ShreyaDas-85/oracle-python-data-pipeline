#!/bin/bash

# Define variables
PROJECT_DIR=$(pwd)
LOG_FILE="$PROJECT_DIR/execution_log.txt"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

echo "======================================" >> "$LOG_FILE"
echo "Job Started: $TIMESTAMP" >> "$LOG_FILE"

# 1. Check if Python is installed
if ! command -v python &> /dev/null
then
    echo "ERROR: Python could not be found." >> "$LOG_FILE"
    exit 1
fi

# 2. Execute the Python Script
echo "Running Python extraction script..." >> "$LOG_FILE"
python db_export.py >> "$LOG_FILE" 2>&1

# 3. Check exit status of the last command
if [ $? -eq 0 ]; then
    echo "STATUS: Success - Report Generated." >> "$LOG_FILE"
else
    echo "STATUS: Failed - Check Python errors in log." >> "$LOG_FILE"
fi

echo "Job Finished: $(date "+%Y-%m-%d %H:%M:%S")" >> "$LOG_FILE"