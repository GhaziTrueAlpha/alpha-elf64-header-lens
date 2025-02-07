# ELF64 Header Lens

> Debugging a stripped binary or a hand-linked ELF usually means reaching for readelf just to see the type, entry point, and section sizes. This tiny NASM utility makes only raw Linux x86-64 syscalls, reads an ELF64 file once, and prints a compact header summary plus a section table with resolved names, sizes, and offsets. It is small enough to drop into a minimal rescue image or boot environment where binutils is not installed.

**Stack:** Assembly (x86-64 NASM)

**Status:** v0.13.0 development checkpoint (2025-02-07)

## Recent checkpoints
- v0.8.0 (2021-05-08): expand Print ELF class, object type, and target machine fields implementation notes in DEVLOG
- v0.9.0 (2023-05-11): Print ELF class, object type, and target machine fields
- v0.10.0 (2023-05-17): summarize Dump program header, section header, and shstrtab index counts implementation notes in DEVLOG
- v0.11.0 (2025-01-24): Dump program header, section header, and shstrtab index counts
- v0.12.0 (2025-01-28): outline Report 64-bit entry point and program/section header table offsets implementation notes in DEVLOG
- v0.13.0 (2025-02-07): polish Report 64-bit entry point and program/section header table offsets implementation notes in DEVLOG

## Next milestone
- v0.14.0: Report 64-bit entry point and program/section header table offsets
