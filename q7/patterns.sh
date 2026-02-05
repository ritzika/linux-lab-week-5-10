#!/bin/bash

input_file="$1"

for word in $(cat "$input_file")
do
    lower_word=$(echo "$word" | tr 'A-Z' 'a-z')

    if [[ "$lower_word" =~ ^[aeiou]+$ ]]; then
        echo "$word" >> vowels.txt
    elif [[ "$lower_word" =~ ^[bcdfghjklmnpqrstvwxyz]+$ ]]; then
        echo "$word" >> consonants.txt
    elif [[ "$lower_word" =~ ^[bcdfghjklmnpqrstvwxyz] && "$lower_word" =~ [aeiou] && "$lower_word" =~ [bcdfghjklmnpqrstvwxyz] ]]; then
        echo "$word" >> mixed.txt
    fi
done

echo "Processing complete. Output is in the files."
