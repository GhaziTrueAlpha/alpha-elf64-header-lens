# ELF64 Header Lens

> Debugging a stripped binary or a hand-linked ELF usually means reaching for readelf just to see the type, entry point, and section sizes. This tiny NASM utility makes only raw Linux x86-64 syscalls, reads an ELF64 file once, and prints a compact header summary plus a section table with resolved names, sizes, and offsets. It is small enough to drop into a minimal rescue image or boot environment where binutils is not installed.

**Stack:** Assembly (x86-64 NASM)

**Status:** v0.2.0 development checkpoint (2019-11-15)

## Recent checkpoints
- v0.1.0 (2019-11-09): Scaffold NASM build script and usage banner
- v0.2.0 (2019-11-15): capture Add self-contained syscall output helpers for strings, hex, and decimals implementation notes in...

## Next milestone
- v0.3.0: Add self-contained syscall output helpers for strings, hex, and decimals
