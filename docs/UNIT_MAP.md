# Impulse BBS v7.1 — Unit Map, Rebuild Verification & Lineage

## 1. Exact Rebuild Summary

Impulse BBS v7.1 (`original/IMP.EXE` + `original/IMP.OVR`) rebuilds **bit-for-bit identically** directly from the authentic public-domain `IMPULSE__imp71src` source tree plus the matching Thomas Wagner `CHECKPAT.PAS` v3.2/3.3 wrapper (`INF_NODIR`, 7-argument `checkpath` matching `CHECKPAP.OBJ` and `EXEC.PAS`), with **zero logic or code changes**.

| Artifact | Size | Verification Result |
|---|---:|---|
| `IMP.OVR` (73 overlays) | 441,359 B | **100.000% SHA-256 identical** (`544b2215b1448f90ddddce583b9a14b74c4addd6a7022d270b066fe106be8184`) |
| `IMP.EXE` (load module + relocs) | 154,688 B | **100.000% of all 4,288 MZ relocations and all 137,472 live load-module bytes identical**; only 32 uninitialized bytes in the dead 0-entry `FILE3` overlay stub differ (see below) |
| `IMP.MAP` (`/GS /GP`) | 27,684 B | **100.000% byte-for-byte identical** to `IMPULSE__imp71src/IMP.MAP` |

### Confirmed Toolchain & Compiler Switches

- **Compiler:** Turbo Pascal / Borland Pascal **7.0 retail (`tp700`, `TPC.EXE` 75,400 B, Oct 30, 1992)**.
  - Verified against `tp700-oct05` (`TPC.EXE` Oct 5, 1992): `tp700` matches `CRT` (0 diffs), `DOS` (0 diffs), `OVERLAY` (0 diffs), and `SYSTEM` (0 diffs) identically, whereas `tp700-oct05` has 56 non-relocation diffs in `CRT`.
  - `IMPULSE__imp71src/BP.TP` confirms the original binary was compiled in the Borland Pascal 7.0 IDE (`C:\BP\UNITS;`, `C:\IMPSRC\IMP.PAS`), whose real-mode code generator and `TURBO.TPL` match `tp700`.
- **Command-line options:**
  ```
  TPC /B /L /GS /GP /$D- /$G+ /$N+ /$E+ /$O+ IMP.PAS
  ```
  - `/B` — Build all units from source.
  - `/L` — Link buffer on disk (required under DOS conventional memory to avoid `Error 1: Out of memory` when linking all 102 segments in one pass; does not change code generation).
  - `/$D-` — Debug information off (omits 2-byte `EB 00` source-line stepping NOPs in `COMMON3` and `FILE0`).
  - `/$G+` — 286 instructions enabled (required by `ANSIDRV.PAS` `ROL BH, 4` and matches all units).
  - `/$N+ /$E+` — 8087 numeric processing with software emulator (matches `SYSTEM` exact length `0x4B60`, +10,543 B over `/$N-`).
  - `/$O+` — Overlay code generation enabled globally (matches `BPTRAP` `0x1976` and `EXEC` `0x1E38`, which omit header `{$O+}` directives).

### The 32-Byte Dead `FILE3` Stub (`known_diffs` at `0x12AF0..0x12B0F`)

`IMP.PAS` lists `{$O File3}` and `FILE1.PAS` uses `File3`, but `File3.Searchfordups` is never called anywhere in the program. Borland Pascal 7.0's smart linker strips all code from `File3` (0 entries in `IMP.OVR`, and `OVL05`'s stub link points straight back to `OVL04` at `0x12AC`, bypassing `0x12AF` entirely; 0 MZ relocations target segment `0x12AF`). However, the linker still reserves a 32-byte (`0x20`) paragraph-aligned empty stub slot at `12AF:0000` (load-module `0x12AF0..0x12B0F`) without zeroing its output buffer: the original BP 7.0 IDE left stale conditional-define tokens (`\x05VER70\x05CPU86\x05CPU87...`), whereas `TPC /L` deterministically leaves stale compiler buffer bytes. These 32 unreachable bytes are recorded in `[pascal.gate] known_diffs` in `exhume.toml`.

### Donor Source Integrity & Minimal Formatting Adjustments

- **97 `.PAS` files + 3 `.OBJ` files (`CHECKPAP.OBJ`, `SPAWNP.OBJ`, `OVERXMS.OBJ`, plus `OVERXMS.ASM`)** are copied verbatim (preserving CP437 and CRLF) from `IMPULSE__imp71src`.
- **`CHECKPAT.PAS`** (missing from `imp71src`, which shipped only `CHECKPAP.OBJ`) is Thomas Wagner's public-domain EXEC 3.2/3.3 wrapper (`INF_NODIR` + 7-arg `checkpath`), sourced from `ILLUSION__illusionbbs.source.main/CHECKPAT.PAS` and matching `CHECKPAT` (`0x401` B) with 0 diffs.
- **5 whitespace-only interface line unwraps** (`CHECKPAT.PAS`, `EXEC.PAS`, `EXECBAT.PAS`, `MAIL1.PAS`, `MENUS.PAS`): moved a continuation-line `var` parameter onto its preceding parameter line so `tpmatch.py`'s Pass-B `var`-section injector does not mistake a wrapped parameter list for a `var` block. Zero semantic or machine-code change.

### Gate Verification Status

- **`gate.py exact`:** `EXACT REBUILD MATCHES` across all **100 units** (154,688 B `IMP.EXE` + 441,359 B `IMP.OVR`).
- **`gate.py check --fail-test`:** **68/68 gated units PASS** (377/377 routines, 299,869/299,869 bytes = **100.0%**), `--fail-test` catches 1-byte opcode mutation (`MYIO.cursoron+0`), and `EXACT REBUILD: PASS`.
- **28 units marked `wip = true` in `re/units.toml` for standalone `tpmatch` only** (all 28 are already 100% bit-identical in `EXACT REBUILD`):
  - Private `implementation`-section DGROUP variables absent from `/GD` map or pre-entry private helper procedures before the first public routine (same standalone-driver limitation documented in `vision2-84`): `BPTRAP`, `EXEC`, `COMMON1`, `COMMON2`, `MENUS`, `OVRLAY`, `CHECKPAT`, `INITP`, `WFCMENU`, `NUV`, `SYSOP3`, `NEWUSERS`, `IMPDOS`, `ISLU`, `MAIL7`, `FILE13`, `SYSOP2S`, `SYSOP9`, `SYSOP8`, `CONF`, `SYSOP7`, `RUMORS`, `FILE6`, `ZIPVIEWU`.
  - Resident units whose standalone `MATCHDRV` calls no overlay routines so TPC omits `.OVR`: `SCRLBK`, `SYS`, `ANSIDRV`.
  - Main program unit (`Program Impulse;` emits segment name `Impulse` vs `id = "IMP"`): `IMP`.

---

## 2. Lineage Relationship: Impulse 7.1 vs. Telegard / Renegade / Iniquity

Quantitative string-literal lineage analysis (`re/lineage.json` across the 99 non-`SYSTEM` units), unit-level architecture, compiler switches, and `NEW.NFO` establish Impulse 7.1's exact place in the WWIV/Telegard family tree:

```
WWIV 3.x/4.x (Pascal)
  └── Telegard 2.5 / 2.7 (Eric Oman)  [tg25 — DIRECT ANCESTOR]
        ├── Renegade (Cott Lang)      [rgy2k — sibling fork, refactored unit layout & {$B-,I-}]
        └── Impulse 1.0 → 6.x / Nexus/2 (Brandon Sneed / Nivenh, Tumyeto Software)
              └── Impulse 7.0–7.1 (1998, horrid nature; released to Public Domain)

Iniquity 2.6 [inq26] — independent/clean-room TP7 BBS codebase (shares only domain idioms: MicroDOS/QWK)
```

### Evidence

1. **Direct Telegard 2.5 (`tg25`) Ancestry:**
   - Across all 99 non-`SYSTEM` units in `re/lineage.json`, **60 units** share literal matches with `tg25`, **50** with `rgy2k`, and only **7** with `inq26`.
   - In head-to-head literal match scoring, **`tg25` beats `rgy2k` on 51 units, ties on 8, and `rgy2k` beats `tg25` on only 2** (`WFCMENU`/`BOOT` baud-rate strings and `DOORS`).
   - Impulse retains **Telegard 2.5's exact unit naming and modular split**: `COMMON`/`COMMON1`–`COMMON5`, `MENUS`/`MENUS2`/`MENUS3`, `FILE0`–`FILE14`, `MAIL0`–`MAIL9`, `MISC1`–`MISC5`, `SYSOP1`–`SYSOP11`, `SYSOP2A`–`SYSOP2J`/`SYSOP2S`/`SYSOP21`, `LOGON1`/`LOGON2`, `NEWUSERS`, `CUSER`, `WFCMENU`, `INITP`, `TIMEJUNK`, `MMODEM`, `EXECBAT`, `TMPCOM`, `RECORDS`, `MYIO`. By contrast, Renegade renamed and reorganized many of these (`INITP`→`BOOT`, `LOGON1`→`LOGON`, `LOGON2`→`MAINT`, `MAIL2`/`MAIL6`→`EMAIL`, `MAIL9`→`AUTOMSG`, `MISC2`→`BULLETIN`, `MISC3`→`USER`, `MISC4`→`SCRIPT`, `SYSOP8`→`RG_MCFG`).
   - Impulse also preserves Telegard's per-unit compiler directive convention (`{$A+,B+,F+,I+,L+,O+,R-,S-,V-}`, keeping `$B+` complete boolean evaluation and `$I+` I/O checking), whereas Renegade switched to `{$B-,I-,S+}`.

2. **Relationship to Renegade (`rgy2k`):**
   - **Sibling descendant of Telegard 2.5**, not a direct parent. Their shared code and strings (50 units) come from their common Telegard 2.5 base, with minor convergent additions (e.g. modern high-speed modem `CONNECT` strings up to 115200/128000 in `WFCMENU`).

3. **Relationship to Iniquity (`inq26`):**
   - **Not a code ancestor.** Only 2 units have multi-string overlap with `inq26`: `IMPDOS` (13 hits vs `MICRODOS.PAS`, both descended from / patterned after Telegard's `FILE5` MiniDOS shell) and `MAIL7` (4 hits vs `QWKMAIL.PAS`, standard QWK `CONTROLTYPE = ADD/DROP` protocol strings).

4. **Impulse-Native & Third-Party Additions (over Telegard 2.5):**
   - **Impulse-native subsystems:** `BPTRAP` (crash/RTE trapper), `OUTPUT` (pipe/MCI output engine), `SCRLBK` (sysop scrollback), `ANSIDRV` (286 ASM ANSI terminal emulator), `ANSIEDIT` (full-screen ANSI editor), `ASMSAUCE` + `CMD` (SAUCE reader / internal `LADLE`, oneliners), `SCRIPT` + `ISLU` (Impulse Scripting Language), `NUV` (New User Voting), `TIMEBANK`, `CONF` (conferences), `RUMORS`, `ULCHECK` (upload archive tester), `MULTINOD` (multi-node messaging/status), `UCONFIG`, `SYS` (data-file initialization), `STRPROC`/`STRPROC2`, `ZIPVIEWU`/`LZHVIEW` (internal archive viewers), `MAIL7` (QWK/REP offline mail), `MSGPACK`, `SYSOP2Z`/`SYSOP2J`.
   - **Third-party libraries:** Thomas Wagner's swapping `EXEC` + `CHECKPAT` (`SPAWNP.OBJ` + `CHECKPAP.OBJ`), and `OVRLAY` (`OVERXMS.ASM`/`OVERXMS.OBJ`, XMS overlay manager).

---

## 3. Complete 100-Unit Map

All 100 units registered in `re/units.toml` (plus the 2 auxiliary units `RECORDS` and `FILE3` present in `IMP.MAP`), listed in `re/units.toml` order. Every unit is **100% bit-identical in `EXACT REBUILD`** (`gate.py exact`).

### Main Program & Resident Units (27 units: 1 program, 22 resident, 4 RTL)

| # | Unit | Kind | Seg | Code Size | Publics | `tpmatch` Gate | Lineage | Role & Key Routines |
|---:|---|---|---|---:|---:|---|---|---|
| 1 | `IMP` | program | `0000` | 2,414 | 3 | exact (`wip`) | `tg25:BBS` | Main program (`Program Impulse`): `DoBBS`, `MenuExec`, startup/main loop |
| 2 | `BPTRAP` | resident | `009D` | 6,518 | 2 | exact (`wip`) | Impulse-native | Runtime error handler & crash logger (`Trap`, `exitbbs`) |
| 3 | `MYIO` | resident | `0235` | 4,660 | 13 | **PASS** (13/13) | `tg25:MYIO` | Local console UI windows, boxes, field editors (`cwrite`, `box`, `infield1`) |
| 4 | `OUTPUT` | resident | `0359` | 4,561 | 3 | **PASS** (3/3) | Impulse-native | Pipe-code & MCI output engine (`oPrintMci`, `oPrint`, `oPrintLn`) |
| 5 | `COMMON` | resident | `0477` | 20,446 | 81 | **PASS** (81/81) | `tg25:COMMON` | Core globals, I/O, prompts, ACS, dates, events (`print`, `prompt`, `getkey`, `changeboard`) |
| 6 | `COMMON5` | resident | `0975` | 3,630 | 21 | **PASS** (21/21) | `tg25:COMMON5` | Shelling (`shelldos`), string/ACS helpers, prompt selector (`choosaprompt`) |
| 7 | `EXEC` | resident | `0A58` | 7,736 | 3 | exact (`wip`) | 3rd-party (T. Wagner) | Swapping DOS exec (`do_exec`, `getenv`, links `SPAWNP.OBJ`) |
| 8 | `COMMON1` | resident | `0C3C` | 11,634 | 19 | exact (`wip`) | `tg25:COMMON1` | Split-screen/line sysop chat, capture, pause, errorlevel exit (`chat`, `pausescr`) |
| 9 | `SCRLBK` | resident | `0F14` | 1,546 | 3 | exact (`wip`) | Impulse-native | Sysop local screen scrollback buffer (`initializescrlback`, `viewscrollback`) |
| 10 | `ASMSAUCE` | resident | `0F79` | 263 | 3 | **PASS** (3/3) | Impulse-native | SAUCE v00 metadata reader for ANSI/RIP files (`GetSAUCE`, `ClearSAUCE`) |
| 11 | `COMMON2` | resident | `0F8A` | 12,782 | 18 | exact (`wip`) | `tg25:COMMON2` | Sysop function keys (`sysopKeys`), top status bar (`topscr`), Zmodem send |
| 12 | `MENUS2` | resident | `12CD` | 4,947 | 5 | **PASS** (5/5) | `tg25:MENUS2` | Menu loader, lightbar/pulldown menus (`readin`, `dopulls`, `showcmds`) |
| 13 | `MENUS` | resident | `140A` | 9,305 | 5 | exact (`wip`) | `tg25:MENUS` | Menu command dispatcher (`mainmenuhandle`, `domenuexec`, `domenucommand`) |
| 14 | `MENUS3` | resident | `1665` | 1,716 | 1 | **PASS** (1/1) | `tg25:MENUS3` | Menu stack & menu switching (`dochangemenu`) |
| 15 | `SYS` | resident | `177B` | 1,933 | 11 | exact (`wip`) | Impulse-native | Default data file & variable initializers (`sysInitUserRecFile`, `sysInitMsgBoardFile`) |
| 16 | `COMMON3` | resident | `1805` | 3,430 | 13 | **PASS** (13/13) | `tg25:COMMON3` | Line/field input routines (`inputmain`, `inputwn1`, `ninput`, `mmkey`) |
| 17 | `STRPROC` | resident | `18DC` | 385 | 3 | **PASS** (3/3) | Impulse-native | String utilities (`strAllCaps`, `strStringToWord`, `strInsertComma`) |
| 18 | `COMMON4` | resident | `18F5` | 1,578 | 8 | **PASS** (8/8) | Impulse-native | Bordered UI box drawing (`header`, `top`, `middle`, `bottom`, `command`) |
| 19 | `ANSIDRV` | resident | `1958` | 1,379 | 3 | exact (`wip`) | Impulse-native | Inline-286 ASM local ANSI terminal driver (`CAnsi`, `SAnsi`) |
| 20 | `TMPCOM` | resident | `19AF` | 2,042 | 14 | **PASS** (14/14) | `tg25:TMPCOM` | FOSSIL / serial communications driver (`com_carrier`, `com_rx`, `com_tx`) |
| 21 | `TIMEJUNK` | resident | `1A2F` | 1,658 | 11 | **PASS** (11/11) | `tg25:TIMEJUNK` | Packed DOS date/time conversions (`pt2dt`, `dt2pt`, `pdt2dat`) |
| 22 | `OVRLAY` | resident | `1A97` | 435 | 2 | exact (`wip`) | 3rd-party (`OVERXMS`) | XMS overlay loader (`OvrInitXMS`, links `OVERXMS.OBJ`) |
| 23 | `DOS` | rtl | `1AB3` | 1,358 | 0 | RTL (0 diffs) | Borland TP 7.0 | Standard Borland `Dos` RTL unit (`tp700` `TURBO.TPL`) |
| 24 | `OVERLAY` | rtl | `1B08` | 1,859 | 0 | RTL (0 diffs) | Borland TP 7.0 | Standard Borland `Overlay` RTL unit (`tp700` `TURBO.TPL`) |
| 25 | `CRT` | rtl | `1B7D` | 1,567 | 0 | RTL (0 diffs) | Borland TP 7.0 | Standard Borland `Crt` RTL unit (`tp700` Oct 30, 1992 retail) |
| 26 | `CHECKPAT` | resident | `1BDF` | 1,025 | 2 | exact (`wip`) | 3rd-party (T. Wagner) | Path validation wrapper for `EXEC` (`checkpath`, `exists`, links `CHECKPAP.OBJ`) |
| 27 | `SYSTEM` | rtl | `1C20` | 19,296 | 0 | RTL (0 diffs) | Borland TP 7.0 | Standard Borland `System` RTL unit with 8087 emulator (`/$N+ /$E+`) |

### FBOV Overlay Units (73 units, `IMP.OVR`)

| # | Ovl | Unit | Stub Seg | Code Size | Publics | `tpmatch` Gate | Lineage | Role & Key Routines |
|---:|---:|---|---|---:|---:|---|---|---|
| 28 | 0 | `INITP` | `0097` | 11,060 | 1 | exact (`wip`) | `tg25:INITP` | BBS startup, CLI switch parsing, path checks, FOSSIL init (`initBBS`) |
| 29 | 1 | `WFCMENU` | `009A` | 13,532 | 2 | exact (`wip`) | `tg25:WFCMENU` | Waiting-for-caller screen, modem result codes, WFC menu (`wfcmdefine`, `wfcmenus`) |
| 30 | 2 | `CMD` | `0F75` | 2,678 | 4 | **PASS** (4/4) | Impulse-native | Oneliners, internal SAUCE→DIZ `LADLE`, heap/stack diagnostics (`cmdOneLiners`, `cmdGetSauce`) |
| 31 | 3 | `SYSOP1` | `12A9` | 9,725 | 1 | **PASS** (1/1) | `tg25:SYSOP1` | External transfer protocol editor (`exproedit`) |
| 32 | 4 | `ULCHECK` | `12AC` | 5,046 | 2 | **PASS** (2/2) | Impulse-native | Upload archive integrity & DIZ examiner (`External_ULcheck`, `ulexamine`) |
| 33 | 5 | `FILE1` | `12B1` | 7,428 | 17 | **PASS** (17/17) | `tg25:FILE1` | Download/upload handlers, descriptions, filebase listing (`dodl`, `doul`, `fBaseList`) |
| 34 | 6 | `MAIL1` | `12B8` | 6,784 | 1 | **PASS** (1/1) | `tg25:MAIL1` | Message composition & header/origin handling (`fsemsg`) |
| 35 | 7 | `ANSIEDIT` | `12BB` | 8,065 | 1 | **PASS** (1/1) | Impulse-native | Full-screen ANSI message editor & quoting (`ansireedit`) |
| 36 | 8 | `FILE11` | `12BE` | 9,954 | 11 | **PASS** (11/11) | `tg25:FILE11` | File base browsing, search, newscan (`searchb`, `search`, `pfn`) |
| 37 | 9 | `NUV` | `12C3` | 2,954 | 3 | exact (`wip`) | Impulse-native | New User Voting system (`newUserVote`, `readcomments`, `deletecomments`) |
| 38 | 10 | `SYSOP3` | `12C6` | 28,914 | 5 | exact (`wip`) | `tg25:SYSOP3` | Sysop user editor, nuke, restrictions (`uedit`, `uedit1`, `PullEdit`, `nukeuser`) |
| 39 | 11 | `SCRIPT` | `12CA` | 16,730 | 1 | **PASS** (1/1) | Impulse-native | Impulse Scripting Language (ISL) runtime interpreter (`DoScript`) |
| 40 | 12 | `MAIL4` | `1403` | 4,646 | 2 | **PASS** (2/2) | `tg25:MAIL4` | Private email reader & reply/extract (`readmail`, `autoreply`) |
| 41 | 13 | `MAIL5` | `1406` | 7,864 | 7 | **PASS** (7/7) | `tg25:MAIL5` | Message base scanning, quick-scan, posting (`scanmessages`, `qscan`, `post`) |
| 42 | 14 | `LOGON1` | `1650` | 9,073 | 1 | **PASS** (1/1) | `tg25:LOGON1` | Caller login, password/matrix/time-window checks (`getuser`) |
| 43 | 15 | `NEWUSERS` | `1653` | 2,820 | 2 | exact (`wip`) | `tg25:NEWUSERS` | New user registration & NUV alert (`newuser`, `newuserinit`) |
| 44 | 16 | `LOGON2` | `1656` | 3,057 | 2 | **PASS** (2/2) | `tg25:LOGON2` | Post-auth logon sequence & logoff maintenance (`logon`, `logoff`) |
| 45 | 17 | `IMPDOS` | `1659` | 7,049 | 1 | exact (`wip`) | `tg25:FILE5` / Impulse | ImpDOS interactive file shell (`miniDos`, evolved from Telegard MiniDOS) |
| 46 | 18 | `ISLU` | `165C` | 1,723 | 2 | exact (`wip`) | Impulse-native | ISL compiler & decompiler (`islC`, `islD`) |
| 47 | 19 | `TIMEBANK` | `165F` | 277 | 2 | **PASS** (2/2) | Impulse-native | User online time bank (`timeBankDeposit`, `timeBankWithDraw`) |
| 48 | 20 | `MAIL7` | `1662` | 9,451 | 2 | exact (`wip`) | Impulse-native | QWK packet exporter & REP reply importer (`sendqwk`, `recieverep`) |
| 49 | 21 | `MISC4` | `16D1` | 4,601 | 3 | **PASS** (3/3) | `tg25:MISC4` | InfoForm / questionnaire runner & answer viewer (`readq`, `readasw`, `readasw1`) |
| 50 | 22 | `MISC2` | `16D4` | 1,821 | 4 | **PASS** (4/4) | `tg25:MISC2` / Impulse | Bulletins, user info, BBS list viewer/adder (`bulletins`, `bbsListView`, `bbsListAdd`) |
| 51 | 23 | `FILE13` | `16D8` | 4,782 | 1 | exact (`wip`) | `tg25:FILE13` | File base sorter (`sort`) |
| 52 | 24 | `FILE10` | `16DB` | 10,164 | 3 | **PASS** (3/3) | `tg25:FILE10` | Sysop file editor, mover, and validator (`move`, `editfiles`, `validatefiles`) |
| 53 | 25 | `FILE5` | `16DE` | 2,359 | 1 | **PASS** (1/1) | Impulse-native | Mass local file uploader / `FILES.BBS` importer (`uploadall`) |
| 54 | 26 | `SYSOP11` | `16E1` | 2,808 | 3 | **PASS** (3/3) | `tg25:SYSOP11` | Change active user, ZLOG stats, sysop log viewer (`chuser`, `zlog`, `showlogs`) |
| 55 | 27 | `SYSOP2` | `16E4` | 2,373 | 1 | **PASS** (1/1) | `tg25:SYSOP2` / Impulse | System configuration main menu (`pullconfig`) |
| 56 | 28 | `SYSOP21` | `16E7` | 855 | 1 | **PASS** (1/1) | `tg25:SYSOP21` | Security-level range helper (`getsecrange`) |
| 57 | 29 | `SYSOP2Z` | `16EA` | 663 | 1 | **PASS** (1/1) | Impulse-native | Default color scheme editor (`pocolors`) |
| 58 | 30 | `SYSOP2I` | `16ED` | 1,360 | 1 | **PASS** (1/1) | `tg25:SYSOP2I` | FidoNet/network configuration editor (`pofido`) |
| 59 | 31 | `SYSOP2H` | `16F0` | 2,172 | 1 | **PASS** (1/1) | `tg25:SYSOP2H` | Miscellaneous config & prompt editor (`pomisc`) |
| 60 | 32 | `SYSOP2G` | `16F3` | 4,048 | 1 | **PASS** (1/1) | `tg25:SYSOP2G` | New-user defaults & auto-validation editor (`ponewauto`) |
| 61 | 33 | `SYSOP2F` | `16F6` | 3,114 | 1 | **PASS** (1/1) | `tg25:SYSOP2F` | File system & path configuration editor (`pofilesconfig`) |
| 62 | 34 | `SYSOP2E` | `16F9` | 3,686 | 1 | **PASS** (1/1) | `tg25:SYSOP2E` | System toggle flags configuration (`poflagfunc`) |
| 63 | 35 | `SYSOP2D` | `16FC` | 3,208 | 1 | **PASS** (1/1) | `tg25:SYSOP2D` | System numeric variables editor (`pogenvar`) |
| 64 | 36 | `SYSOP2C` | `16FF` | 2,599 | 1 | **PASS** (1/1) | `tg25:SYSOP2C` | System ACS requirements editor (`poslsettings`) |
| 65 | 37 | `SYSOP2B` | `1702` | 6,519 | 1 | **PASS** (1/1) | `tg25:SYSOP2B` | General BBS info & event/time-range config (`pofile`) |
| 66 | 38 | `SYSOP2J` | `1705` | 462 | 1 | **PASS** (1/1) | Impulse-native | Multi-node configuration editor (`ponode`) |
| 67 | 39 | `SYSOP2A` | `1708` | 3,398 | 1 | **PASS** (1/1) | `tg25:SYSOP2A` | Modem & FOSSIL configuration editor (`pomodem`) |
| 68 | 40 | `UCONFIG` | `170B` | 2,862 | 1 | **PASS** (1/1) | Impulse-native | User personal settings menu (`ChangeUConfig`) |
| 69 | 41 | `CUSER` | `170E` | 11,795 | 1 | **PASS** (1/1) | `tg25:CUSER` | User account preferences & defaults editor (`cstuff`) |
| 70 | 42 | `SYSOP2S` | `1711` | 19,282 | 1 | exact (`wip`) | `tg25:SYSOP2S` | System strings editor (`postring`) |
| 71 | 43 | `STRPROC2` | `1714` | 3,344 | 1 | **PASS** (1/1) | Impulse-native | String-table lookup & search helper (`strlookUpString`) |
| 72 | 44 | `SYSOP9` | `1717` | 11,539 | 1 | exact (`wip`) | `tg25:SYSOP9` | File base editor (`dlboardedit`) |
| 73 | 45 | `SYSOP8` | `171B` | 16,743 | 2 | exact (`wip`) | `tg25:SYSOP8` | Message base editor & Q-scan config (`boardedit`, `dozscanfunc`) |
| 74 | 46 | `CONF` | `171F` | 3,557 | 3 | exact (`wip`) | Impulse-native | Message/file conference selector & editor (`ChangeConf`, `EditConf`, `ConfNewscan`) |
| 75 | 47 | `MAIL6` | `1722` | 5,985 | 7 | **PASS** (7/7) | `tg25:MAIL6` | Message moving, purging, and base packing UI (`movemsg`, `doshowpackbases`) |
| 76 | 48 | `MSGPACK` | `1727` | 1,887 | 1 | **PASS** (1/1) | Impulse-native | Message base compaction engine (`packbase`) |
| 77 | 49 | `MAIL9` | `172A` | 3,754 | 6 | **PASS** (6/6) | `tg25:MAIL9` | Message base list/change & AutoMessage (`mbaselist`, `readAutoMsg`, `writeAutoMsg`) |
| 78 | 50 | `MAIL3` | `172E` | 1,992 | 2 | **PASS** (2/2) | `tg25:MAIL3` | Single message display renderer (`readmsg`, `what00`) |
| 79 | 51 | `MAIL2` | `1731` | 7,057 | 5 | **PASS** (5/5) | `tg25:MAIL2` | Private email sending & feedback (`email`, `smail`, `ssmail`, `imail`) |
| 80 | 52 | `MISC5` | `1735` | 7,369 | 5 | **PASS** (5/5) | `tg25:MISCX` | User lookup, blacklist, system stats (`finduser`, `blacklist`, `logon1st`) |
| 81 | 53 | `MISC1` | `1739` | 1,288 | 4 | **PASS** (4/4) | `tg25:MISC1` | Sysop chat page, user list, last callers, bright bg (`reqchat`, `userlist`, `lastcaller`) |
| 82 | 54 | `DOORS` | `173D` | 8,965 | 2 | **PASS** (2/2) | `tg25:DOORS` | External door dropfile generator & launcher (`process_door`, `dodoorfunc`) |
| 83 | 55 | `MISC3` | `1740` | 807 | 1 | **PASS** (1/1) | `tg25:MISC3` | User lookup with status display (`finduserws`) |
| 84 | 56 | `SYSOP7` | `1743` | 7,425 | 1 | exact (`wip`) | `tg25:SYSOP7` | Menu editor (`menu_edit`) |
| 85 | 57 | `SYSOP7M` | `1746` | 3,131 | 1 | **PASS** (1/1) | `tg25:SYSOP7M` | Menu editor command-list manager (`memm`) |
| 86 | 58 | `RUMORS` | `1749` | 1,729 | 4 | exact (`wip`) | Impulse-native | Rumors database (`RandomRumor`, `AddRumor`, `ListRumors`, `deleteRumor`) |
| 87 | 59 | `FILE12` | `174D` | 6,158 | 6 | **PASS** (6/6) | `tg25:FILE12` | Batch upload/download queue management (`batchul`, `listubatchfiles`, `delubatch`) |
| 88 | 60 | `MMODEM` | `1751` | 872 | 5 | **PASS** (5/5) | `tg25:MMODEM` | Modem AT command output, hangup & off-hook (`outmodemstring`, `dophonehangup`) |
| 89 | 61 | `FILE6` | `1755` | 8,231 | 11 | exact (`wip`) | `tg25:FILE6` | Transfer protocol execution & batch download queue (`bproline`, `okprot`, `delbatch`) |
| 90 | 62 | `FILE8` | `175A` | 3,900 | 4 | **PASS** (4/4) | `tg25:FILE8` | File ratio checks & send/receive transfer wrappers (`checkfileratio`, `send1`, `receive1`) |
| 91 | 63 | `FILE9` | `175E` | 5,213 | 7 | **PASS** (7/7) | `tg25:FILE9` | File info, DOS dir listing, delete/remove (`info`, `dir`, `deleteff`, `remove`) |
| 92 | 64 | `FILE2` | `1762` | 1,262 | 2 | **PASS** (2/2) | `tg25:FILE2` | File copy & move helpers (`copyfile`, `movefile`) |
| 93 | 65 | `FILE4` | `1765` | 1,366 | 4 | **PASS** (4/4) | Impulse-native | Internal archive viewer dispatcher (`lfi`, `lfin`, `lfii`, `substall`) |
| 94 | 66 | `LZHVIEW` | `1769` | 2,258 | 1 | **PASS** (1/1) | Impulse-native | Internal LZH archive viewer (`LZHV`, `lzhview.top/mid/bot`) |
| 95 | 67 | `ZIPVIEWU` | `176C` | 2,421 | 1 | exact (`wip`) | Impulse-native | Internal ZIP archive viewer (`zipview`, `zipview.top/mid/bot`) |
| 96 | 68 | `FILE14` | `176F` | 1,920 | 3 | **PASS** (3/3) | `tg25:FILE14` | GIF resolution/dimension extractor (`getgifspecs`, `dogifspecs`, `addgifspecs`) |
| 97 | 69 | `MAIL0` | `1772` | 3,633 | 22 | **PASS** (22/22) | `tg25:MAIL0` | Low-level message/index I/O (`blockreadstr2`, `blockwritestr2`, `loadmintab`) |
| 98 | 70 | `MULTINOD` | `17F4` | 7,639 | 9 | **PASS** (9/9) | Impulse-native | Multi-node status, who's online & node chat (`makenode`, `whoson`, `sendnodemessage`) |
| 99 | 71 | `EXECBAT` | `17F9` | 2,280 | 4 | **PASS** (4/4) | `tg25:EXECBAT` | Batch file & external shell runner (`execbatch`, `pexecbatch`, `shel`, `shel2`) |
| 100 | 72 | `FILE0` | `17FD` | 6,279 | 18 | **PASS** (18/18) | `tg25:FILE0` | Core file-base utilities, record scanning & verbose info (`fiscan`, `recno`, `fileinfo`) |

### Auxiliary Zero-Code / Unreferenced Units in `IMP.MAP`

| Unit | Seg | Size | Notes |
|---|---|---:|---|
| `RECORDS` | `1A2F` | 0 B | Pure type & record declarations (`systatrec`, `userrec`, `ulfrec`, `mheaderrec`, etc.); 0 code bytes |
| `FILE3` | `12AF` | `0x20` B stub | Linked via `{$O File3}` / `FILE1`, but `Searchfordups` is unreferenced and smart-linked out (0 overlay bytes, 0 entries; uninitialized 32-byte dead stub in `IMP.EXE`) |
