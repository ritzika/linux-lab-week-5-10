#!/bin/bash

LOGFILE="$1"

if [ ! -f "$LOGFILE" ]; then
    echo "Error: File does not exist."
    exit 1
fi

if [ ! -r "$LOGFILE" ]; then
    echo "Error: File is not readable."
    exit 1
fi

TOTAL_ENTRIES=$(wc -l < "$LOGFILE")
INFO_COUNT=$(grep -c " INFO " "$LOGFILE")
WARNING_COUNT=$(grep -c " WARNING " "$LOGFILE")
ERROR_COUNT=$(grep -c " ERROR " "$LOGFILE")

RECENT_ERROR=$(grep " ERROR " "$LOGFILE" | tail -n 1)

if [ -z "$RECENT_ERROR" ]; then
    RECENT_ERROR="No ERROR messages found."
fi

DATE=$(date +%Y-%m-%d)
REPORT_FILE="logsummary_${DATE}.txt"

{
    echo "Log Summary Report"
    echo "===================="
    echo "Log File: $LOGFILE"
    echo "Generated On: $(date)"
    echo
    echo "Total Log Entries: $TOTAL_ENTRIES"
    echo "INFO Messages: $INFO_COUNT"
    echo "WARNING Messages: $WARNING_COUNT"
    echo "ERROR Messages: $ERROR_COUNT"
    echo
    echo "Most Recent ERROR:"
    echo "$RECENT_ERROR"
} > "$REPORT_FILE"

echo "Report generated: $REPORT_FILE"
