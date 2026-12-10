# ELF64 Header Lens

Debugging a stripped binary or a hand-linked ELF usually means reaching for readelf just to see the type, entry point, and section sizes. This tiny NASM utility makes only raw Linux x86-64 syscalls, reads an ELF64 file once, and prints a compact header summary plus a section table with resolved names, sizes, and offsets. It is small enough to drop into a minimal rescue image or boot environment where binutils is not installed.

**Stack:** Assembly (x86-64 NASM)  
**Edition:** Public  
**Maintainer:** Alpha Insiders

## Features
- Pure syscall ELF64 header dump (class, type, machine, entry, phoff, shoff, counts)
- Section table walker with shstrtab name resolution and aligned columns
- Bounds-checked parsing with extended e_shnum support and clear exit codes
- Regression script that builds the binary and exercises headers and error paths

## Quick start
```bash
Run ./build.sh (needs nasm and ld), then ./elfinfo ./elfinfo or ./elfinfo /path/to/binary. Use --help for usage; exit codes are 0 ok, 64 usage, 65 not ELF64, 66 open failed, 74 read failed.
```

## Project layout
- `CHANGELOG.md`
- `LICENSE`
- `README.md`
- `VERSION`
- `build.sh`
- `docs/DEVLOG.md`
- `src/elf.asm`
- `src/io.asm`
- `src/sections.asm`
- `test/run-tests.sh`

## Versioning
This repository follows a versioned commit timeline: each commit in the history records a concrete milestone, starting from 0.1.0 up to v1.0.0. See `CHANGELOG.md` for the full release timeline.

## License
MIT © 2026 Alpha Insiders
