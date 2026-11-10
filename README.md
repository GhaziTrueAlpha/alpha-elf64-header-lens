# ELF64 Header Lens

> Debugging a stripped binary or a hand-linked ELF usually means reaching for readelf just to see the type, entry point, and section sizes. This tiny NASM utility makes only raw Linux x86-64 syscalls, reads an ELF64 file once, and prints a compact header summary plus a section table with resolved names, sizes, and offsets. It is small enough to drop into a minimal rescue image or boot environment where binutils is not installed.

**Stack:** Assembly (x86-64 NASM)

**Status:** v0.21.0 development checkpoint (2026-11-10)

## Recent checkpoints
- v0.16.0 (2026-06-04): document Resolve section names through e_shstrndx and pad name columns implementation notes in DEVLOG
- v0.17.0 (2026-09-08): Resolve section names through e_shstrndx and pad name columns
- v0.18.0 (2026-10-10): Harden section walker with extended e_shnum and overflow checks
- v0.19.0 (2026-10-21): prepare Add regression script checking headers, names, and error exit codes implementation notes in DEVLOG
- v0.20.0 (2026-11-08): Add regression script checking headers, names, and error exit codes
- v0.21.0 (2026-11-10): record Handle --help, print section count summary, and extend regression tests implementation notes in DEVLOG

## Next milestone
- v1.0.0: Handle --help, print section count summary, and extend regression tests
