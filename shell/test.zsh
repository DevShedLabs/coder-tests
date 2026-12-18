#!/usr/bin/env zsh
# Zsh test: typed parameters, glob qualifiers, associative arrays, and pipelines.
setopt errexit nounset pipefail

typeset -r project="Coder"
typeset -a languages=(Go Rust Lua Dart)
typeset -A extensions=(Go .go Rust .rs Lua .lua Dart .dart)

function describe() {
    local language=$1
    print -r -- "${language}: ${extensions[$language]}"
}

sorted=( ${(f)"$(printf '%s\n' $languages | sort)"} )
[[ $sorted[1] == Dart ]]
[[ ${#languages} -eq 4 ]]

for language in $languages; do
    describe "$language"
done
print -r -- "$project zsh test passed"
