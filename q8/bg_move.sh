#!/bin/bash

dir="$1"

if [ ! -d "$dir" ]; then
    echo "Directory does not exist!"
    exit 1
fi

mkdir -p "$dir/backup"

echo "Main Script PID: $$"

# Move each file to backup in background
for file in "$dir"/*; do
    if [ -f "$file" ]; then
        mv "$file" "$dir/backup/" &
        echo "Moved $(basename "$file") in background with PID: $!"
    fi
done

wait

echo "All background move operations completed."
