#!/usr/bin/env bash
# Bash test: indexed arrays, functions, process substitution, and traps.
set -Eeuo pipefail

readonly PROJECT="Coder"
languages=("Go" "Rust" "Lua" "Dart")

extension_for() {
    case "$1" in
        Go) printf '%s\n' '.go' ;;
        Rust) printf '%s\n' '.rs' ;;
        Lua) printf '%s\n' '.lua' ;;
        Dart) printf '%s\n' '.dart' ;;
        *) return 1 ;;
    esac
}

summary() {
    printf '%s supports %d languages: %s\n' "$PROJECT" "${#languages[@]}" "${languages[*]}"
}

cleanup() {
    printf 'cleanup: %s\n' "${BASH_COMMAND:-done}" >&2
}
trap cleanup EXIT

sorted_languages=()
while IFS= read -r language; do
    sorted_languages+=("$language")
done < <(printf '%s\n' "${languages[@]}" | sort)

[[ "${sorted_languages[0]}" == "Dart" ]]
[[ "$(extension_for Lua)" == ".lua" ]]
summary
