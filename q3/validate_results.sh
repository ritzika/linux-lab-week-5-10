#!/bin/bash

fail_one_count=0
pass_all_count=0

while IFS=',' read -r roll name m1 m2 m3
do
    failed_subjects_count=0

    if [ "$m1" -lt 33 ]; then
        ((failed_subjects_count++))
    fi

    if [ "$m2" -lt 33 ]; then
        ((failed_subjects_count++))
    fi

    if [ "$m3" -lt 33 ]; then
        ((failed_subjects_count++))
    fi

    if [ "$failed_subjects_count" -eq 1 ]; then
        echo "Failed in exactly one subject: $roll, $name"
        ((fail_one_count++))
    fi

    if [ "$failed_subjects_count" -eq 0 ]; then
        echo "Passed in all subjects: $roll, $name"
        ((pass_all_count++))
    fi

done < marks.txt

echo "Students failed in exactly ONE subject: $fail_one_count"
echo "Students passed in ALL subjects: $pass_all_count"
