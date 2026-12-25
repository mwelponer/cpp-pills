#!/bin/bash
# Build the CMake target that corresponds to the file open in the editor.
# A file directly in a topic folder is its own program (01_basics/loops.cpp
# -> 01_basics_loops). A file nested one level deeper belongs to the
# multi-file pill named after that directory (headers/log.cpp -> 01_basics_headers).
set -euo pipefail

export PATH="/opt/homebrew/bin:/usr/local/bin:${PATH:-}"

file="${1:-}"
if [[ -z "$file" ]]; then
    echo "Usage: build-active-pill.sh <source-file>" >&2
    exit 1
fi

root="$(cd "$(dirname "$0")/.." && pwd)"
case "$file" in
    "$root"/pills/*) ;;
    *)
        echo "Open a file under pills/ to build a pill. Got: $file" >&2
        exit 1
        ;;
esac

rel="${file#"$root"/pills/}"
topic="${rel%%/*}"
rest="${rel#*/}"

if [[ "$rest" == */* ]]; then
    sub="${rest%%/*}"
    target="${topic}_${sub}"
else
    base="$(basename "$rest")"
    base="${base%.*}"
    target="${topic}_${base}"
fi

cmake -S "$root" -B "$root/build"
cmake --build "$root/build" --target "$target"
ln -sfn "$root/build/$target" "$root/build/active-pill"
echo "Built $target"
