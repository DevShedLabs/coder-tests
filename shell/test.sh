#!/bin/sh
# POSIX shell test: functions, case matching, loops, pipelines, and traps.
set -eu

readonly PROJECT_NAME="Coder language tests"

log() {
    printf '[%s] %s\n' "$1" "$2"
}

status_label() {
    case "$1" in
        0) printf '%s\n' "passed" ;;
        1) printf '%s\n' "pending" ;;
        *) printf '%s\n' "unknown" ;;
    esac
}

cleanup() {
    rm -f "${TMP_FILE:-}"
}
trap cleanup EXIT INT TERM

TMP_FILE=$(mktemp "${TMPDIR:-/tmp}/language-test.XXXXXX")
values="3 1 2"
for value in $values; do
    printf '%s\n' "$value"
done | sort -n > "$TMP_FILE"

[ "$(cat "$TMP_FILE" | tr '\n' ' ')" = "1 2 3 " ]
[ "$(status_label 0)" = "passed" ]

log "INFO" "$PROJECT_NAME passed"
