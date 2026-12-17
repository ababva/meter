#!/bin/sh
set -eu
bin=$(mktemp)
trap 'rm -f "$bin"' EXIT
clang -Wall -Wextra -Werror meter.c -o "$bin"
check() {
    actual=$("$bin" "$1")
    test "$actual" = "$2"
    printf 'PASS [%s] => %s\n' "$1" "$actual"
}
check --help 'Usage: meter <text>'
check hello '5 bytes'
check --diag 'meter 1.0 | mode=diagnostic | units=bytes'
check --Diag '6 bytes'
check '' '0 bytes'
check 'Я' '2 bytes'
