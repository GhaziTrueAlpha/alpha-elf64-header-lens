#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build
nasm -f elf64 -I src/ -o build/elfinfo.o src/elf.asm
ld -o elfinfo build/elfinfo.o
echo "built ./elfinfo"
