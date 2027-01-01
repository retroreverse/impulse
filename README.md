# Impulse BBS v7.1

## What This Is

Complete, byte-exact 16-bit MS-DOS Turbo Pascal source reconstruction of **Impulse BBS v7.1** (`IMP.EXE` + `IMP.OVR`, 100/100 units). `IMP.OVR` and `IMP.MAP` are 100% bit-identical, and `IMP.EXE` matches 100% of live bytes and all 4,288 relocations.

## Repository Layout

- `src/` — Reconstructed Turbo Pascal 7.0 source files (`.PAS` / `.INC`) and linked `.OBJ` helpers (`CHECKPAP.OBJ`, `OVERXMS.OBJ`, `SPAWNP.OBJ`).
- `BUILD.BAT` — Standalone MS-DOS / FreeDOS / DOSBox build script (outputs to `BUILD\`).
- `docs/` — Reconstruction documentation (`UNIT_MAP.md`, `LINEAGE_MAP.md`).
- `re/` — Reverse-engineering metadata (`units.toml`, `symbols.toml`, `dseg.toml`).
- `exhume.toml` & `matched.txt` — Automated verification configuration and matched unit list.

## Toolchain
- **Compiler:** Borland Turbo Pascal 7.0 retail (Oct 30, 1992, `TPC.EXE` + `TURBO.TPL`)
- **Switches:** `/B /L /GS /GP /$D- /$G+ /$N+ /$E+ /$O+`

## Building Under DOS
Ensure Turbo Pascal 7.0 retail (`TPC.EXE` and `TURBO.TPL`) is on your `PATH` (or set `TPC=C:\TP7\TPC.EXE`), then run from this directory:

```dos
BUILD.BAT
```

Outputs are written to `BUILD\IMP.EXE`, `BUILD\IMP.OVR`, and `BUILD\IMP.MAP` (or pass a custom output directory: `BUILD.BAT OUT`).

## Verification
| Binary | Size | SHA-256 (Original) | Status |
|---|---:|---|---|
| `IMP.OVR` | 441,359 B | `544b2215b1448f90ddddce583b9a14b74c4addd6a7022d270b066fe106be8184` | **Byte-exact (`cmp -s 0`)** |
| `IMP.EXE` | 154,688 B | `4f038a6d38e22385f610a15827ba6ad31f9c6e08c8dd3dba8c0d6f1ae4307f64` | **100% live bytes & all 4,288 relocs exact** (32 uninitialized dead-stub bytes in unreferenced `FILE3` overlay stub; see `exhume.toml` `known_diffs`) |
| `IMP.MAP` | 27,684 B | — | **Byte-exact** to `IMPULSE__imp71src/IMP.MAP` |

## Documentation
- [docs/UNIT_MAP.md](docs/UNIT_MAP.md)
- [docs/LINEAGE_MAP.md](docs/LINEAGE_MAP.md)

## Running the Rebuilt Binaries

The original DOS distribution archive (`imp71.zip` (614,502 B)) is attached to this repository's **GitHub Releases** so you have all default menus, data files, ANSI screens, and documentation needed to run the BBS. Extract the original archive into a DOS / DOSBox directory and replace the `.EXE` / `.OVR` files with the freshly compiled binaries from `BUILD\`.

## Lineage & Source Provenance

- **BBS Lineage:** WWIV / Telegard / Renegade lineage (`WWIV -> Telegard 2.5 -> Renegade -> Impulse BBS`)
- **Surviving Original / Donor Source:** Partial/released Impulse 7.1 source (`imp71src`, including `IMP.MAP`) plus sibling lineage source (`Renegade Y2K`, `Iniquity 2.6`, `Telegard 2.5`)
- **Original vs. Reconstructed Coverage:** 83 / 99 units (**83.8%**) match surviving Impulse / lineage donor source; the remaining 16 / 99 units (**16.2%**) were reconstructed or reconciled directly from the v7.1 binary (see [`docs/LINEAGE_MAP.md`](docs/LINEAGE_MAP.md) for the full unit-by-unit breakdown).

## Preservation & Rights Disclaimer

I claim **no ownership, copyright, or rights of any kind** over this software or this reconstructed source code. All rights remain with the original author(s) and rights holder(s).

This full decompilation is shared solely for historical preservation, education, bug fixing, and keeping decades-old software running on modern systems where the original source code is no longer publicly available. With modern LLMs, anyone can already decompile legacy binaries like this on their own—by sharing the finished reconstruction, I hope to save others from repeating the exact same compute-heavy experiments, wasting time, money, and electricity, and driving up power and GPU prices for everyone else.

- **If you are the original rights holder and lost your source code:** You are completely free to take this reconstruction and make it your own.
- **If you are the original rights holder and do not want this code hosted here:** Please contact me and I will gladly remove the reconstructed source code right away. If removed, I will replace it with a deterministic decompiler and script pipeline so that anyone who already owns an original binary can regenerate the code locally without needing an LLM—avoiding the wasted power, money, time, and hardware/energy cost of repeating the work.
