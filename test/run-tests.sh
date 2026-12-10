#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
./build.sh >/dev/null
out="$(./elfinfo ./elfinfo)"
printf '%s\n' "$out" | grep -qF 'class:    ELF64'
printf '%s\n' "$out" | grep -qF 'type:     0x0002'
printf '%s\n' "$out" | grep -qF 'machine:  0x003e'
printf '%s\n' "$out" | grep -qF 'entry:    0x'
printf '%s\n' "$out" | grep -qF 'sections: '
printf '%s\n' "$out" | grep -qF '.text'
printf '%s\n' "$out" | grep -qF '.shstrtab'
help_out="$(./elfinfo --help)"
printf '%s\n' "$help_out" | grep -qF 'usage: elfinfo [--help] <elf64-file>'
printf 'tiny' > build/not-elf.bin
set +e
./elfinfo build/not-elf.bin >/dev/null 2>&1
rc=$?
set -e
if [ "$rc" -ne 65 ]; then
  echo "FAIL: expected exit 65 for non-ELF, got $rc" >&2
  exit 1
fi
set +e
./elfinfo >/dev/null 2>&1
rc=$?
set -e
if [ "$rc" -ne 64 ]; then
  echo "FAIL: expected exit 64 for usage, got $rc" >&2
  exit 1
fi
set +e
./elfinfo build/missing.bin >/dev/null 2>&1
rc=$?
set -e
if [ "$rc" -ne 66 ]; then
  echo "FAIL: expected exit 66 for missing file, got $rc" >&2
  exit 1
fi
echo "all elfinfo tests passed"
