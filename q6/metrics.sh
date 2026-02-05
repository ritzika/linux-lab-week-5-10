#!/bin/bash

# converting to lowercase and removing punctuations
# converting to lowercase for unique words matching later
words=$(tr -c 'a-zA-Z0-9' '\n' < input.txt | tr 'A-Z' 'a-z' | sed '/^$/d')

longest=$(echo "$words" | awk '{ if (length > max) { max = length; word = $0 } } END { print word }')

shortest=$(echo "$words" | awk 'NR == 1 { min = length; word = $0 } { if (length < min) { min = length; word = $0 } } END { print word }')

avg=$(echo "$words" | awk '{ sum += length; count++ } END { if (count > 0) print sum/count; else print 0 }')

unique=$(echo "$words" | sort | uniq | wc -l)

echo "Longest word: $longest"
echo "Shortest word: $shortest"
echo "Average word length: $avg"
echo "Total number of unique words: $unique"
