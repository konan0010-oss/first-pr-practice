#!/usr/bin/env bash
# Small collection of string utility functions.

to_upper() {
    printf '%s' "$1" | tr '[:lower:]' '[:upper:]'
}

to_lower() {
    printf '%s' "$1" | tr '[:upper:]' '[:lower:]'
}

reverse_string() {
    local input="$1" reversed="" i
    for (( i=${#input}-1; i>=0; i-- )); do
        reversed+="${input:i:1}"
    done
    printf '%s' "$reversed"
}

is_palindrome() {
    local input clean reversed
    input="$1"
    clean=$(printf '%s' "$input" | tr '[:upper:]' '[:lower:]' | tr -d ' ')
    reversed=$(reverse_string "$clean")
    [ "$clean" = "$reversed" ]
}
