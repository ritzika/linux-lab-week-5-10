#!/bin/bash

grep -E '^[a-zA-Z0-9]+@[a-zA-Z]+\.com$' emails.txt > valid.txt

# For uniques
sort valid.txt | uniq > temp.txt
mv temp.txt valid.txt

grep -Ev '^[a-zA-Z0-9]+@[a-zA-Z]+\.com$' emails.txt > invalid.txt

echo "Processing completed. Valid emails in valid.txt and invalid emails in invalid.txt"
