# first-pr-practice

A tiny collection of Bash string utility functions, created as a practice
project for making a first GitHub pull request.

## Functions

`src/strutils.sh` provides:

- `to_upper "text"` — converts a string to uppercase
- `to_lower "text"` — converts a string to lowercase
- `reverse_string "text"` — reverses a string
- `is_palindrome "text"` — returns success (exit code 0) if the string is a
  palindrome (case-insensitive, ignoring spaces)

## Usage

```bash
source src/strutils.sh

to_upper "hello"       # HELLO
reverse_string "hello" # olleh
is_palindrome "Was it a car or a cat I saw" && echo "palindrome!"
```

## Running tests

```bash
bash tests/test_strutils.sh
```

## License

MIT
