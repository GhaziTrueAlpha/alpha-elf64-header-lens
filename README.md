# ELF64 Header Lens

> Debugging a stripped binary or a hand-linked ELF usually means reaching for readelf just to see the type, entry point, and section sizes. This tiny NASM utility makes only raw Linux x86-64 syscalls, reads an ELF64 file once, and prints a compact header summary plus a section table with resolved names, sizes, and offsets. It is small enough to drop into a minimal rescue image or boot environment where binutils is not installed.

**Stack:** Assembly (x86-64 NASM)

**Status:** v0.8.0 development checkpoint (2021-05-08)

## Recent checkpoints
- v0.3.0 (2020-02-04): Add self-contained syscall output helpers for strings, hex, and decimals
- v0.4.0 (2021-04-05): Open argv path, stream file into bss buffer, and add I/O error exits
- v0.5.0 (2021-04-09): polish Validate ELF64 magic, class byte, and little-endian encoding implementation notes in DEVLOG
- v0.6.0 (2021-04-24): review Validate ELF64 magic, class byte, and little-endian encoding implementation notes in DEVLOG
- v0.7.0 (2021-05-02): Validate ELF64 magic, class byte, and little-endian encoding
- v0.8.0 (2021-05-08): expand Print ELF class, object type, and target machine fields implementation notes in DEVLOG

## Next milestone
- v0.9.0: Print ELF class, object type, and target machine fields
