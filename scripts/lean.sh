#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
export LEAN_PATH="$PWD/build/lean"
mkdir -p build/lean/Certificate/Cpp
for m in "$@"; do
  echo "Checking Certificate.$m"
  lean -j 3 -s 65536 -o "build/lean/Certificate/$m.olean" "Certificate/$m.lean"
done
