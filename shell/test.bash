#!/usr/bin/env bash
# Bash test: arrays, associative maps, namerefs, process substitution, and traps.
set -Eeuo pipefail

readonly PROJECT="Coder"
declare -a languages=("Go" "Rust" "Lua" "Dart")
declare -A extensions=()
key="Go"; extensions["$key"]=".go"
key="Rust"; extensions["$key"]=".rs"
key="Lua"; extensions["$key"]=".lua"
key="Dart"; extensions["$key"]=".dart"

summary() {
    local -n names=$1
    printf '%s supports %d languages: %s\n' "$PROJECT" "${#names[@]}" "${names[*]}"
}

cleanup() {
    printf 'cleanup: %s\n' "${BASH_COMMAND:-done}" >&2
}
trap cleanup EXIT

mapfile -t sorted_languages < <(printf '%s\n' "${languages[@]}" | sort)
[[ "${sorted_languages[0]}" == "Dart" ]]
lookup="Lua"
[[ "${extensions[$lookup]}" == ".lua" ]]
summary languages
