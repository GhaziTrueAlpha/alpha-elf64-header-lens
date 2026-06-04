# ELF64 Header Lens

> Debugging a stripped binary or a hand-linked ELF usually means reaching for readelf just to see the type, entry point, and section sizes. This tiny NASM utility makes only raw Linux x86-64 syscalls, reads an ELF64 file once, and prints a compact header summary plus a section table with resolved names, sizes, and offsets. It is small enough to drop into a minimal rescue image or boot environment where binutils is not installed.

**Stack:** Assembly (x86-64 NASM)

**Status:** v0.16.0 development checkpoint (2026-06-04)

## Recent checkpoints
- v0.11.0 (2025-01-24): Dump program header, section header, and shstrtab index counts
- v0.12.0 (2025-01-28): outline Report 64-bit entry point and program/section header table offsets implementation notes in DEVLOG
- v0.13.0 (2025-02-07): polish Report 64-bit entry point and program/section header table offsets implementation notes in DEVLOG
- v0.14.0 (2025-10-23): Report 64-bit entry point and program/section header table offsets
- v0.15.0 (2026-06-02): Add section table walker that prints indices, sizes, and file offsets
- v0.16.0 (2026-06-04): document Resolve section names through e_shstrndx and pad name columns implementation notes in DEVLOG

## Next milestone
- v0.17.0: Resolve section names through e_shstrndx and pad name columns
