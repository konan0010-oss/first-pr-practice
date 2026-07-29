#!/usr/bin/env bash
# Simple assertion-based tests for src/strutils.sh
# Run with: bash tests/test_strutils.sh

set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../src/strutils.sh"

pass_count=0
fail_count=0

assert_eq() {
    local description="$1" expected="$2" actual="$3"
    if [ "$expected" = "$actual" ]; then
        echo "PASS: $description"
        pass_count=$((pass_count + 1))
    else
        echo "FAIL: $description (expected '$expected', got '$actual')"
        fail_count=$((fail_count + 1))
    fi
}

assert_true() {
    local description="$1"
    if "${@:2}"; then
        echo "PASS: $description"
        pass_count=$((pass_count + 1))
    else
        echo "FAIL: $description"
        fail_count=$((fail_count + 1))
    fi
}

assert_false() {
    local description="$1"
    if ! "${@:2}"; then
        echo "PASS: $description"
        pass_count=$((pass_count + 1))
    else
        echo "FAIL: $description"
        fail_count=$((fail_count + 1))
    fi
}

assert_eq "to_upper converts to uppercase" "HELLO" "$(to_upper "hello")"
assert_eq "to_lower converts to lowercase" "hello" "$(to_lower "HELLO")"
assert_eq "reverse_string reverses a word" "olleh" "$(reverse_string "hello")"

assert_true "is_palindrome recognizes a simple palindrome" is_palindrome "racecar"
assert_true "is_palindrome ignores case and spaces" is_palindrome "Was it a car or a cat I saw"
assert_false "is_palindrome rejects a non-palindrome" is_palindrome "hello"

echo ""
echo "$pass_count passed, $fail_count failed"

if [ "$fail_count" -ne 0 ]; then
    exit 1
fi
