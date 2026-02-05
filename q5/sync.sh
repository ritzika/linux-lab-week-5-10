#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Usage: $0 <dirA> <dirB>"
    exit 1
fi

dirA="$1"
dirB="$2"

if [ ! -d "$dirA" ] || [ ! -d "$dirB" ]; then
    echo "Both inputs must be valid directories."
    exit 1
fi

echo "Files only in $dirA:"
for file in "$dirA"/*; do
    filename=$(basename "$file")
    if [ ! -e "$dirB/$filename" ]; then
        echo "$filename"
    fi
done

echo
echo "Files only in $dirB:"
for file in "$dirB"/*; do
    filename=$(basename "$file")
    if [ ! -e "$dirA/$filename" ]; then
        echo "$filename"
    fi
done

echo
echo "Comparing files present in both directories:"
for file in "$dirA"/*; do
    filename=$(basename "$file")

    if [ -f "$dirA/$filename" ] && [ -f "$dirB/$filename" ]; then
        if cmp -s "$dirA/$filename" "$dirB/$filename"; then
            echo "$filename : Contents match"
        else
            echo "$filename : Contents differ"
        fi
    fi
done
