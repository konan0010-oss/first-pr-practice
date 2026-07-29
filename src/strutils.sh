#!/usr/bin/env bash
# Small collection of string utility functions.

to_upper() {
    printf '%s' "$1" | tr '[:lower:]' '[:upper:]'
}

to_lower() {
    printf '%s' "$1" | tr '[:upper:]' '[:lower:]'
}

reverse_string() {
    printf '%s' "$1" | rev
}

is_palindrome() {
    local input clean reversed
    input="$1"
    clean=$(printf '%s' "$input" | tr '[:upper:]' '[:lower:]' | tr -d ' ')
    reversed=$(printf '%s' "$clean" | rev)
    [ "$clean" = "$reversed" ]
}
