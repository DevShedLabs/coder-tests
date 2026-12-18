#!/usr/bin/env bash
# Bash test: arrays, associative maps, namerefs, process substitution, and traps.
set -Eeuo pipefail

readonly PROJECT="Coder"
declare -a languages=("Go" "Rust" "Lua" "Dart")
declare -A extensions=(
    ["Go"]=".go"
    ["Rust"]=".rs"
    ["Lua"]=".lua"
    ["Dart"]=".dart"
)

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
[[ "${extensions["Lua"]}" == ".lua" ]]
summary languages
