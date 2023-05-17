# ELF64 Header Lens

> Debugging a stripped binary or a hand-linked ELF usually means reaching for readelf just to see the type, entry point, and section sizes. This tiny NASM utility makes only raw Linux x86-64 syscalls, reads an ELF64 file once, and prints a compact header summary plus a section table with resolved names, sizes, and offsets. It is small enough to drop into a minimal rescue image or boot environment where binutils is not installed.

**Stack:** Assembly (x86-64 NASM)

**Status:** v0.10.0 development checkpoint (2023-05-17)

## Recent checkpoints
- v0.5.0 (2021-04-09): polish Validate ELF64 magic, class byte, and little-endian encoding implementation notes in DEVLOG
- v0.6.0 (2021-04-24): review Validate ELF64 magic, class byte, and little-endian encoding implementation notes in DEVLOG
- v0.7.0 (2021-05-02): Validate ELF64 magic, class byte, and little-endian encoding
- v0.8.0 (2021-05-08): expand Print ELF class, object type, and target machine fields implementation notes in DEVLOG
- v0.9.0 (2023-05-11): Print ELF class, object type, and target machine fields
- v0.10.0 (2023-05-17): summarize Dump program header, section header, and shstrtab index counts implementation notes in DEVLOG

## Next milestone
- v0.11.0: Dump program header, section header, and shstrtab index counts
