# Impulse 7.1 — Lineage Donor Map

## Donor Source Corpus
- **imp71**: `<bbs-lineage>/src_work/IMPULSE__imp71src` — top directives: `{$A+,B+,F+,I+,L+,O+,R-,S-,V-}` (44), `{$A+,B+,D-,E+,F+,I+,L+,N-,O+,R-,S-,V-}` (12), `{$I-}` (9), `{$I+}` (9), `{$A+,B+,E+,F+,I+,L+,N-,O+,R-,S-,V-}` (6)
- **rgy2k**: `<bbs-lineage>/src_work/RENEGADE__rgy2ksrc` — top directives: `{$A+,B-,D-,E-,F+,I-,L-,N-,O+,R-,S+,V-}` (78), `{$A+,B-,D-,E-,F+,I-,L-,N-,O+,R-,S-,V-}` (4), `{$A-,B-,D-,E-,F+,G+,I-,L-,N-,O+,P+,Q-,R-,S-,T-,V-,X+}` (2), `{$A+,B-,D-,E-,F+,I-,L-,N-,O-,R-,S-,V-}` (1), `{$A+,B-,D-,E-,F+,I-,L-,N-,O+,R-,S-,V-,X-}` (1)
- **inq26**: `<bbs-lineage>/src_work/INIQUITY__inq26src` — top directives: `{$F-,A+,O+,G+,R-,S+,I+,Q-,V-,B-,X+,T-,P-,D-,L-,N-,E+}` (60), `{$I-}` (19), `{$I+}` (15), `{$F-,A+,O+,G+,R-,S+,I+,Q-,V-,B-,X+,T-,P-,N-,E+}` (9), `{$D+,L+}` (2)
- **tg25**: `<bbs-lineage>/ex_tgsrc` — top directives: `{$A+,B+,D-,E+,F+,I+,L+,N-,O+,R-,S+,V-}` (83), `{$I-}` (6), `{$I+}` (5), `{$A+,B+,D-,E+,F+,I+,L-,N-,O+,R-,S+,V-}` (4), `{$A+,B+,D-,E+,F+,I+,L+,N-,O-,R-,S+,V-}` (3)

## Resident & Main Program Units (14/26 with donor hits)

| Unit | Size | Strs | Suggested | Top Donor Units (hits / score) |
|------|-----:|-----:|-----------|--------------------------------|
| `IMP` | 2,416 | 10 | `IMP` | `imp71:IMPULSE__imp71src/IMP.PAS` (9 / 108.94), `tg25:BBS.PAS` (4 / 56.85), `rgy2k:RENEGADE__rgy2ksrc/logon.pas` (2 / 8.26) |
| `RES00` | 6,528 | 71 | `BPTRAP` | `imp71:IMPULSE__imp71src/BPTRAP.PAS` (70 / 1105.9), `rgy2k:RENEGADE__rgy2ksrc/archive2.pas` (1 / 10.73), `tg25:ARCHIVE2.PAS` (1 / 10.73) |
| `RES01` | 4,672 | 1 | `—` | — |
| `RES02` | 4,576 | 1 | `—` | `imp71:IMPULSE__imp71src/COMMON2.PAS` (1 / 7.21), `imp71:IMPULSE__imp71src/MAIL1.PAS` (1 / 7.21), `imp71:IMPULSE__imp71src/MAIL3.PAS` (1 / 7.21) |
| `RES03` | 20,448 | 16 | `COMMON` | `imp71:IMPULSE__imp71src/COMMON.PAS` (14 / 114.93), `tg25:COMMON.PAS` (9 / 90.45), `rgy2k:RENEGADE__rgy2ksrc/common.pas` (7 / 47.7) |
| `RES04` | 3,632 | 7 | `COMMON5` | `imp71:IMPULSE__imp71src/COMMON5.PAS` (7 / 64.25), `imp71:IMPULSE__imp71src/EXEC.PAS` (1 / 4.12), `imp71:IMPULSE__imp71src/EXECOLD.PAS` (1 / 4.12) |
| `RES05` | 7,744 | 2 | `—` | `imp71:IMPULSE__imp71src/EXEC.PAS` (2 / 12.38), `imp71:IMPULSE__imp71src/EXECOLD.PAS` (2 / 12.38), `imp71:IMPULSE__imp71src/COMMON5.PAS` (1 / 4.12) |
| `RES06` | 11,648 | 20 | `COMMON1` | `imp71:IMPULSE__imp71src/COMMON1.PAS` (18 / 228.76), `tg25:COMMON1.PAS` (13 / 167.03), `rgy2k:RENEGADE__rgy2ksrc/syschat.pas` (3 / 35.04) |
| `RES07` | 1,552 | 0 | `—` | — |
| `RES08` | 272 | 0 | `—` | — |
| `RES09` | 12,784 | 36 | `COMMON2` | `imp71:IMPULSE__imp71src/COMMON2.PAS` (30 / 302.51), `tg25:COMMON2.PAS` (11 / 125.25), `rgy2k:RENEGADE__rgy2ksrc/common2.pas` (5 / 65.79) |
| `RES10` | 4,960 | 11 | `MENUS2` | `imp71:IMPULSE__imp71src/MENUS2.PAS` (7 / 96.05), `tg25:MENUS2.PAS` (4 / 54.42), `imp71:IMPULSE__imp71src/MENUS.PAS` (2 / 26.26) |
| `RES11` | 9,312 | 25 | `MENUS` | `imp71:IMPULSE__imp71src/MENUS.PAS` (19 / 211.73), `tg25:MENUS.PAS` (14 / 151.78), `rgy2k:RENEGADE__rgy2ksrc/menus.pas` (10 / 82.47) |
| `RES12` | 1,728 | 3 | `—` | `imp71:IMPULSE__imp71src/MENUS3.PAS` (1 / 25.66) |
| `RES13` | 1,936 | 9 | `SYS` | `imp71:IMPULSE__imp71src/SYS.PAS` (9 / 51.48), `imp71:IMPULSE__imp71src/SYSOP9.PAS` (3 / 13.53), `tg25:SYSOP9.PAS` (2 / 9.84) |
| `RES14` | 3,440 | 3 | `—` | `imp71:IMPULSE__imp71src/COMMON3.PAS` (1 / 11.66), `imp71:IMPULSE__imp71src/SYSOP6.PAS` (1 / 11.66), `rgy2k:RENEGADE__rgy2ksrc/file10.pas` (1 / 11.66) |
| `RES15` | 400 | 0 | `—` | — |
| `RES16` | 1,584 | 0 | `—` | — |
| `RES17` | 1,392 | 0 | `—` | — |
| `RES18` | 2,048 | 0 | `—` | — |
| `RES19` | 1,664 | 2 | `—` | `imp71:IMPULSE__imp71src/TIMEJUNK.PAS` (2 / 36.42), `tg25:TIMEJUNK.PAS` (2 / 36.42), `imp71:IMPULSE__imp71src/MAIL4.PAS` (1 / 21.99) |
| `RES20` | 448 | 0 | `—` | — |
| `RES21` | 1,360 | 0 | `—` | — |
| `RES22` | 1,872 | 0 | `—` | — |
| `RES23` | 1,568 | 0 | `—` | — |
| `RES24` | 1,040 | 0 | `—` | — |

## FBOV Overlay Units (69/73 with donor hits)

| Unit | Size | Strs | Suggested | Top Donor Units (hits / score) |
|------|-----:|-----:|-----------|--------------------------------|
| `OVL00` | 11,060 | 77 | `INITP` | `imp71:IMPULSE__imp71src/INITP.PAS` (75 / 788.3), `tg25:INITP.PAS` (18 / 153.03), `tg25:INIT.PAS` (16 / 90.26) |
| `OVL01` | 13,532 | 97 | `WFCMENU` | `imp71:IMPULSE__imp71src/WFCMENU.PAS` (95 / 1019.99), `tg25:WFCMENU.PAS` (13 / 216.01), `rgy2k:RENEGADE__rgy2ksrc/boot.pas` (19 / 166.43) |
| `OVL02` | 2,678 | 14 | `CMD` | `imp71:IMPULSE__imp71src/CMD.PAS` (12 / 170.47), `imp71:IMPULSE__imp71src/LADLE.PAS` (4 / 63.84) |
| `OVL03` | 9,725 | 66 | `SYSOP1` | `imp71:IMPULSE__imp71src/SYSOP1.PAS` (64 / 850.79), `tg25:SYSOP1.PAS` (62 / 815.51), `rgy2k:RENEGADE__rgy2ksrc/sysop1.pas` (51 / 664.39) |
| `OVL04` | 5,046 | 13 | `ULCHECK` | `imp71:IMPULSE__imp71src/ULCHECK.PAS` (8 / 85.79) |
| `OVL05` | 7,428 | 29 | `FILE1` | `imp71:IMPULSE__imp71src/FILE1.PAS` (22 / 255.39), `tg25:FILE1.PAS` (10 / 114.38), `rgy2k:RENEGADE__rgy2ksrc/file1.pas` (6 / 47.54) |
| `OVL06` | 6,784 | 15 | `MAIL1` | `imp71:IMPULSE__imp71src/MAIL1.PAS` (11 / 108.75), `tg25:MAIL1.PAS` (8 / 87.91), `rgy2k:RENEGADE__rgy2ksrc/mail1.pas` (5 / 43.75) |
| `OVL07` | 8,065 | 5 | `ANSIEDIT` | `imp71:IMPULSE__imp71src/ANSIEDIT.PAS` (5 / 39.97), `imp71:IMPULSE__imp71src/MAIL1.PAS` (2 / 23.13), `imp71:IMPULSE__imp71src/INITP.PAS` (1 / 3.6) |
| `OVL08` | 9,954 | 23 | `FILE11` | `imp71:IMPULSE__imp71src/FILE11.PAS` (23 / 316.14), `rgy2k:RENEGADE__rgy2ksrc/file11.pas` (3 / 37.51), `tg25:FILE11.PAS` (3 / 37.51) |
| `OVL09` | 2,954 | 13 | `NUV` | `imp71:IMPULSE__imp71src/NUV.PAS` (12 / 126.88), `imp71:IMPULSE__imp71src/NEWUSERS.PAS` (2 / 9.05), `imp71:IMPULSE__imp71src/SYSOP3.PAS` (2 / 9.05) |
| `OVL10` | 28,914 | 223 | `SYSOP3` | `imp71:IMPULSE__imp71src/SYSOP3.PAS` (172 / 2073.99), `tg25:SYSOP3.PAS` (163 / 1977.14), `rgy2k:RENEGADE__rgy2ksrc/sysop3.pas` (85 / 936.41) |
| `OVL11` | 16,730 | 56 | `SCRIPT` | `imp71:IMPULSE__imp71src/SCRIPT.PAS` (55 / 390.33), `inq26:INIQUITY__inq26src/src/go/ERRORS.PAS` (1 / 11.0), `inq26:INIQUITY__inq26src/src/go/IPLX.PAS` (1 / 11.0) |
| `OVL12` | 4,646 | 17 | `MAIL4` | `imp71:IMPULSE__imp71src/MAIL4.PAS` (11 / 161.73), `tg25:MAIL4.PAS` (10 / 153.71), `imp71:IMPULSE__imp71src/MAIL5.PAS` (3 / 49.32) |
| `OVL13` | 7,864 | 42 | `MAIL5` | `imp71:IMPULSE__imp71src/MAIL5.PAS` (31 / 533.23), `tg25:MAIL5.PAS` (29 / 500.36), `rgy2k:RENEGADE__rgy2ksrc/mail5.pas` (6 / 108.7) |
| `OVL14` | 9,073 | 58 | `LOGON1` | `imp71:IMPULSE__imp71src/LOGON1.PAS` (50 / 813.99), `tg25:LOGON1.PAS` (33 / 556.26), `rgy2k:RENEGADE__rgy2ksrc/logon.pas` (17 / 269.71) |
| `OVL15` | 2,820 | 11 | `NEWUSERS` | `imp71:IMPULSE__imp71src/NEWUSERS.PAS` (11 / 91.17), `tg25:NEWUSERS.PAS` (5 / 28.0), `rgy2k:RENEGADE__rgy2ksrc/newusers.pas` (4 / 23.71) |
| `OVL16` | 3,057 | 10 | `LOGON2` | `imp71:IMPULSE__imp71src/LOGON2.PAS` (6 / 52.72), `tg25:LOGON2.PAS` (5 / 48.07), `rgy2k:RENEGADE__rgy2ksrc/maint.pas` (2 / 12.02) |
| `OVL17` | 7,049 | 27 | `IMPDOS` | `imp71:IMPULSE__imp71src/IMPDOS.PAS` (20 / 253.25), `tg25:FILE5.PAS` (15 / 148.23), `inq26:INIQUITY__inq26src/src/go/MICRODOS.PAS` (13 / 130.95) |
| `OVL18` | 1,723 | 10 | `ISLU` | `imp71:IMPULSE__imp71src/ISLU.PAS` (10 / 170.24), `imp71:IMPULSE__imp71src/ISLC.PAS` (5 / 55.59), `imp71:IMPULSE__imp71src/ISLD.PAS` (3 / 25.55) |
| `OVL19` | 277 | 0 | `—` | — |
| `OVL20` | 9,451 | 32 | `MAIL7` | `imp71:IMPULSE__imp71src/MAIL7.PAS` (32 / 310.04), `inq26:INIQUITY__inq26src/src/go/QWKMAIL.PAS` (4 / 39.05) |
| `OVL21` | 4,601 | 12 | `MISC4` | `imp71:IMPULSE__imp71src/MISC4.PAS` (9 / 136.79), `tg25:MISC4.PAS` (8 / 131.98), `rgy2k:RENEGADE__rgy2ksrc/script.pas` (4 / 62.88) |
| `OVL22` | 1,821 | 9 | `MISC2` | `imp71:IMPULSE__imp71src/MISC2.PAS` (8 / 79.64), `rgy2k:RENEGADE__rgy2ksrc/bulletin.pas` (2 / 17.7), `tg25:MISC2.PAS` (2 / 17.7) |
| `OVL23` | 4,782 | 9 | `FILE13` | `imp71:IMPULSE__imp71src/FILE13.PAS` (8 / 94.46), `tg25:FILE13.PAS` (8 / 94.46), `inq26:INIQUITY__inq26src/src/go/CONFIG9.PAS` (1 / 6.44) |
| `OVL24` | 10,164 | 71 | `FILE10` | `imp71:IMPULSE__imp71src/FILE10.PAS` (57 / 749.47), `tg25:FILE10.PAS` (52 / 682.78), `rgy2k:RENEGADE__rgy2ksrc/file10.pas` (26 / 343.92) |
| `OVL25` | 2,359 | 14 | `FILE5` | `imp71:IMPULSE__imp71src/FILE5.PAS` (13 / 210.2), `imp71:IMPULSE__imp71src/FILE1.PAS` (2 / 22.53), `rgy2k:RENEGADE__rgy2ksrc/file5.pas` (1 / 22.17) |
| `OVL26` | 2,808 | 14 | `SYSOP11` | `imp71:IMPULSE__imp71src/SYSOP11.PAS` (11 / 126.71), `tg25:SYSOP11.PAS` (8 / 108.39), `rgy2k:RENEGADE__rgy2ksrc/sysop11.pas` (3 / 42.19) |
| `OVL27` | 2,373 | 24 | `SYSOP2` | `imp71:IMPULSE__imp71src/SYSOP2.PAS` (23 / 349.09), `inq26:INIQUITY__inq26src/src/go/CONFIG1.PAS` (1 / 18.78) |
| `OVL28` | 855 | 4 | `SYSOP21` | `imp71:IMPULSE__imp71src/SYSOP21.PAS` (3 / 35.04), `rgy2k:RENEGADE__rgy2ksrc/sysop21.pas` (3 / 35.04), `tg25:SYSOP21.PAS` (3 / 35.04) |
| `OVL29` | 663 | 3 | `SYSOP2Z` | `imp71:IMPULSE__imp71src/SYSOP2Z.PAS` (3 / 44.1) |
| `OVL30` | 1,360 | 14 | `SYSOP2I` | `imp71:IMPULSE__imp71src/SYSOP2I.PAS` (14 / 243.9), `tg25:SYSOP2I.PAS` (6 / 99.14), `rgy2k:RENEGADE__rgy2ksrc/sysop2b.pas` (1 / 5.26) |
| `OVL31` | 2,172 | 23 | `SYSOP2H` | `imp71:IMPULSE__imp71src/SYSOP2H.PAS` (14 / 206.46), `imp71:IMPULSE__imp71src/SYSOP2S.PAS` (2 / 13.74), `rgy2k:RENEGADE__rgy2ksrc/sysop2j.pas` (2 / 13.74) |
| `OVL32` | 4,048 | 13 | `SYSOP2G` | `imp71:IMPULSE__imp71src/SYSOP2G.PAS` (10 / 146.79), `tg25:SYSOP2G.PAS` (10 / 146.79), `imp71:IMPULSE__imp71src/SYSOP3.PAS` (3 / 26.63) |
| `OVL33` | 3,114 | 34 | `SYSOP2F` | `imp71:IMPULSE__imp71src/SYSOP2F.PAS` (27 / 518.83), `tg25:SYSOP2F.PAS` (8 / 89.56), `rgy2k:RENEGADE__rgy2ksrc/sysop2f.pas` (5 / 54.37) |
| `OVL34` | 3,686 | 32 | `SYSOP2E` | `imp71:IMPULSE__imp71src/SYSOP2E.PAS` (30 / 587.88), `rgy2k:RENEGADE__rgy2ksrc/sysop2e.pas` (5 / 65.95), `tg25:SYSOP2E.PAS` (5 / 65.95) |
| `OVL35` | 3,208 | 28 | `SYSOP2D` | `imp71:IMPULSE__imp71src/SYSOP2D.PAS` (25 / 499.67), `tg25:SYSOP2D.PAS` (4 / 29.62), `imp71:IMPULSE__imp71src/SYSOP2E.PAS` (1 / 6.18) |
| `OVL36` | 2,599 | 21 | `SYSOP2C` | `imp71:IMPULSE__imp71src/SYSOP2C.PAS` (20 / 322.89), `tg25:SYSOP2C.PAS` (2 / 27.86), `tg25:SYSOP2D.PAS` (1 / 13.59) |
| `OVL37` | 6,519 | 72 | `SYSOP2B` | `imp71:IMPULSE__imp71src/SYSOP2B.PAS` (60 / 847.58), `tg25:SYSOP2B.PAS` (26 / 269.85), `rgy2k:RENEGADE__rgy2ksrc/sysop2a.pas` (18 / 184.97) |
| `OVL38` | 462 | 5 | `SYSOP2J` | `imp71:IMPULSE__imp71src/SYSOP2J.PAS` (5 / 88.99) |
| `OVL39` | 3,398 | 33 | `SYSOP2A` | `imp71:IMPULSE__imp71src/SYSOP2A.PAS` (25 / 357.68), `tg25:SYSOP2A.PAS` (7 / 85.8), `rgy2k:RENEGADE__rgy2ksrc/sysop2b.pas` (2 / 11.44) |
| `OVL40` | 2,862 | 1 | `—` | `imp71:IMPULSE__imp71src/UCONFIG.PAS` (1 / 8.02) |
| `OVL41` | 11,795 | 64 | `CUSER` | `imp71:IMPULSE__imp71src/CUSER.PAS` (60 / 750.25), `tg25:CUSER.PAS` (39 / 462.42), `rgy2k:RENEGADE__rgy2ksrc/cuser.pas` (4 / 64.36) |
| `OVL42` | 19,282 | 176 | `SYSOP2S` | `imp71:IMPULSE__imp71src/SYSOP2S.PAS` (125 / 1568.08), `tg25:SYSOP2S.PAS` (5 / 61.66), `rgy2k:RENEGADE__rgy2ksrc/sysop2j.pas` (4 / 37.63) |
| `OVL43` | 3,344 | 0 | `—` | — |
| `OVL44` | 11,539 | 72 | `SYSOP9` | `imp71:IMPULSE__imp71src/SYSOP9.PAS` (71 / 979.91), `tg25:SYSOP9.PAS` (48 / 523.91), `rgy2k:RENEGADE__rgy2ksrc/sysop9.pas` (35 / 316.51) |
| `OVL45` | 16,743 | 114 | `SYSOP8` | `imp71:IMPULSE__imp71src/SYSOP8.PAS` (107 / 1471.3), `tg25:SYSOP8.PAS` (79 / 892.31), `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas` (53 / 506.82) |
| `OVL46` | 3,557 | 15 | `CONF` | `imp71:IMPULSE__imp71src/CONF.PAS` (12 / 143.51) |
| `OVL47` | 5,985 | 36 | `MAIL6` | `imp71:IMPULSE__imp71src/MAIL6.PAS` (30 / 421.34), `tg25:MAIL6.PAS` (30 / 421.34), `rgy2k:RENEGADE__rgy2ksrc/email.pas` (15 / 194.83) |
| `OVL48` | 1,887 | 0 | `—` | — |
| `OVL49` | 3,754 | 20 | `MAIL9` | `imp71:IMPULSE__imp71src/MAIL9.PAS` (18 / 183.92), `tg25:MAIL9.PAS` (8 / 109.07), `rgy2k:RENEGADE__rgy2ksrc/automsg.pas` (5 / 70.02) |
| `OVL50` | 1,992 | 10 | `MAIL3` | `imp71:IMPULSE__imp71src/MAIL3.PAS` (10 / 64.66), `tg25:MAIL3.PAS` (5 / 38.88), `rgy2k:RENEGADE__rgy2ksrc/mail5.pas` (2 / 12.09) |
| `OVL51` | 7,057 | 34 | `MAIL2` | `imp71:IMPULSE__imp71src/MAIL2.PAS` (26 / 428.81), `tg25:MAIL2.PAS` (25 / 420.23), `rgy2k:RENEGADE__rgy2ksrc/email.pas` (16 / 240.0) |
| `OVL52` | 7,369 | 28 | `MISC5` | `imp71:IMPULSE__imp71src/MISC5.PAS` (26 / 328.04), `tg25:MISCX.PAS` (17 / 252.1), `imp71:IMPULSE__imp71src/SYSOP11.PAS` (3 / 14.85) |
| `OVL53` | 1,288 | 12 | `MISC1` | `imp71:IMPULSE__imp71src/MISC1.PAS` (12 / 115.22), `tg25:MISC1.PAS` (4 / 45.2), `rgy2k:RENEGADE__rgy2ksrc/syschat.pas` (3 / 27.17) |
| `OVL54` | 8,965 | 40 | `DOORS` | `imp71:IMPULSE__imp71src/DOORS.PAS` (38 / 415.32), `rgy2k:RENEGADE__rgy2ksrc/doors.pas` (10 / 99.91), `tg25:DOORS.PAS` (9 / 75.13) |
| `OVL55` | 807 | 3 | `—` | `imp71:IMPULSE__imp71src/MISC3.PAS` (2 / 19.66), `rgy2k:RENEGADE__rgy2ksrc/user.pas` (2 / 19.66), `tg25:MISC3.PAS` (2 / 19.66) |
| `OVL56` | 7,425 | 64 | `SYSOP7` | `imp71:IMPULSE__imp71src/SYSOP7.PAS` (51 / 760.04), `tg25:SYSOP7.PAS` (28 / 340.9), `rgy2k:RENEGADE__rgy2ksrc/sysop7.pas` (26 / 316.12) |
| `OVL57` | 3,131 | 31 | `SYSOP7M` | `imp71:IMPULSE__imp71src/SYSOP7M.PAS` (31 / 535.09), `tg25:SYSOP7M.PAS` (9 / 96.76), `rgy2k:RENEGADE__rgy2ksrc/sysop7m.pas` (8 / 83.99) |
| `OVL58` | 1,729 | 9 | `RUMORS` | `imp71:IMPULSE__imp71src/RUMORS.PAS` (9 / 93.0) |
| `OVL59` | 6,158 | 21 | `FILE12` | `imp71:IMPULSE__imp71src/FILE12.PAS` (20 / 308.64), `tg25:FILE12.PAS` (20 / 308.64), `rgy2k:RENEGADE__rgy2ksrc/file12.pas` (13 / 211.85) |
| `OVL60` | 872 | 1 | `—` | `imp71:IMPULSE__imp71src/MMODEM.PAS` (1 / 8.26), `tg25:MMODEM.PAS` (1 / 8.26) |
| `OVL61` | 8,231 | 25 | `FILE6` | `imp71:IMPULSE__imp71src/FILE6.PAS` (21 / 246.85), `tg25:FILE6.PAS` (20 / 235.63), `rgy2k:RENEGADE__rgy2ksrc/file6.pas` (10 / 74.07) |
| `OVL62` | 3,900 | 12 | `FILE8` | `imp71:IMPULSE__imp71src/FILE8.PAS` (11 / 136.83), `tg25:FILE8.PAS` (9 / 122.39), `imp71:IMPULSE__imp71src/FILE12.PAS` (2 / 22.15) |
| `OVL63` | 5,213 | 29 | `FILE9` | `tg25:FILE9.PAS` (27 / 325.04), `imp71:IMPULSE__imp71src/FILE9.PAS` (25 / 311.03), `rgy2k:RENEGADE__rgy2ksrc/file10.pas` (8 / 93.66) |
| `OVL64` | 1,262 | 1 | `—` | `imp71:IMPULSE__imp71src/FILE2.PAS` (1 / 11.22) |
| `OVL65` | 1,366 | 4 | `FILE4` | `imp71:IMPULSE__imp71src/FILE4.PAS` (4 / 41.69) |
| `OVL66` | 2,258 | 11 | `LZHVIEW` | `imp71:IMPULSE__imp71src/LZHVIEW.PAS` (11 / 73.59), `inq26:INIQUITY__inq26src/src/go/DATETIME.PAS` (1 / 3.97), `inq26:INIQUITY__inq26src/src/go/MISC.PAS` (1 / 3.97) |
| `OVL67` | 2,421 | 5 | `ZIPVIEWU` | `imp71:IMPULSE__imp71src/ZIPVIEWU.PAS` (5 / 70.55) |
| `OVL68` | 1,920 | 7 | `FILE14` | `imp71:IMPULSE__imp71src/FILE14.PAS` (6 / 49.17), `tg25:FILE14.PAS` (6 / 49.17), `rgy2k:RENEGADE__rgy2ksrc/file14.pas` (5 / 45.05) |
| `OVL69` | 3,633 | 0 | `—` | — |
| `OVL70` | 7,639 | 26 | `MULTINOD` | `imp71:IMPULSE__imp71src/MULTINOD.PAS` (20 / 233.52), `imp71:IMPULSE__imp71src/INITP.PAS` (1 / 6.18), `imp71:IMPULSE__imp71src/MISC5.PAS` (1 / 6.18) |
| `OVL71` | 2,280 | 1 | `—` | `imp71:IMPULSE__imp71src/EXECBAT.PAS` (1 / 6.01), `tg25:EXECBAT.PAS` (1 / 6.01) |
| `OVL72` | 6,279 | 17 | `FILE0` | `imp71:IMPULSE__imp71src/FILE0.PAS` (10 / 109.11), `tg25:FILE0.PAS` (9 / 97.08), `rgy2k:RENEGADE__rgy2ksrc/file0.pas` (4 / 64.1) |

## Top Routine Anchors (for Direct Drop-In & Diff)

### `IMP` (program, 2,416 B) → suggested `IMP`
- `imp71:IMPULSE__imp71src/IMP.PAS:L83-241` **`DoBBS`** (9 hits) — `Critical error: Overlay manager erro`; `Unable to access STATUS.DAT`
- `tg25:BBS.PAS:L137-315` **`MenuExec`** (4 hits) — `Critical error: Overlay manager erro`; `Errors closing SLOGxxxx.LOG`

### `RES00` (resident, 6,528 B) → suggested `BPTRAP`
- `imp71:IMPULSE__imp71src/BPTRAP.PAS:L111-241` **`ErrorHandle`** (64 hits) — `in fixing bugs.  Please report bugs `; `Impulse has encountered an error.  T`
- `imp71:IMPULSE__imp71src/BPTRAP.PAS:L76-110` **`CapToTxt`** (4 hits) — `-[ END OF ERROR`; `ERROR.LOG`
- `imp71:IMPULSE__imp71src/BPTRAP.PAS:L41-75` **`showxy`** (2 hits) — `Errorlevel`; `Version`

### `RES03` (resident, 20,448 B) → suggested `COMMON`
- `imp71:IMPULSE__imp71src/COMMON.PAS:L1128-1200` **`getkey`** (2 hits) — `Time out has occurred.  Log off time`; `timedout`
- `tg25:COMMON.PAS:L1876-1932` **`getkey`** (2 hits) — `Time out has occurred.  Log off time`; `timedout`
- `tg25:COMMON1.PAS:L164-227` **`pausescr`** (2 hits) — `Time out has occurred.  Log off time`; `timedout`
- `imp71:IMPULSE__imp71src/COMMON.PAS:L450-471` **`changefileboard`** (3 hits) — `Password:`; `File base`

### `RES04` (resident, 3,632 B) → suggested `COMMON5`
- `imp71:IMPULSE__imp71src/COMMON5.PAS:L140-201` **`choosaprompt`** (5 hits) — `|U0Choose Your Prompt Type|NL`; `Prompt Select`
- `imp71:IMPULSE__imp71src/COMMON5.PAS:L89-126` **`shelldos`** (2 hits) — `temp.bat`; `COMSPEC`

### `RES06` (resident, 11,648 B) → suggested `COMMON1`
- `imp71:IMPULSE__imp71src/COMMON1.PAS:L784-830` **`exiterrorlevel`** (4 hits) — `Generate a run-time error? [Yes] :`; `Enter ERRORLEVEL (-1 to abort) :`
- `tg25:COMMON1.PAS:L715-755` **`exiterrorlevel`** (3 hits) — `Generate a run-time error? [Yes] :`; `Enter ERRORLEVEL (-1 to abort) :`
- `imp71:IMPULSE__imp71src/COMMON1.PAS:L204-232` **`chatfile`** (3 hits) — `Chat Capture OFF (Recorded in "`; `Recorded with user:`
- `tg25:COMMON1.PAS:L292-322` **`chatfile`** (3 hits) — `Chat Capture OFF (Recorded in "`; `Recorded with user:`
- `imp71:IMPULSE__imp71src/COMMON1.PAS:L499-670` **`moveuserup`** (5 hits) — `-{ Recorded in CHAT`; `|152|08/|15Way`
- `imp71:IMPULSE__imp71src/COMMON1.PAS:L671-720` **`chat`** (4 hits) — `-{ Recorded in CHAT`; `Chatted for`

### `RES09` (resident, 12,784 B) → suggested `COMMON2`
- `imp71:IMPULSE__imp71src/COMMON2.PAS:L151-406` **`sysopKeys`** (10 hits) — `Temporary SysOp access granted.`; `Normal access restored.`
- `tg25:COMMON2.PAS:L59-327` **`skey1`** (9 hits) — `Temporary SysOp access granted.`; `Normal access restored.`
- `rgy2k:RENEGADE__rgy2ksrc/common2.pas:L529-828` **`skey1`** (5 hits) — `Temporary SysOp access granted.`; `No carrier detected!`
- `imp71:IMPULSE__imp71src/COMMON2.PAS:L946-955` **`noansi`** (4 hits) — `|12Please inform sysop.`; `|12Error has occurred!`
- `imp71:IMPULSE__imp71src/COMMON2.PAS:L602-654` **`topscr`** (9 hits) — `Email Waiting:`; `Downloads:`
- `imp71:IMPULSE__imp71src/COMMON2.PAS:L77-143` **`SendZmodem`** (4 hits) — `est len 0 sz -s -m`; `Path+File to send:`

### `RES10` (resident, 4,960 B) → suggested `MENUS2`
- `imp71:IMPULSE__imp71src/MENUS2.PAS:L166-260` **`readin`** (6 hits) — `Fallback menu is *also* MISSING.  Pl`; `Dropping back to fallback menu...`
- `tg25:MENUS2.PAS:L26-114` **`readin`** (4 hits) — `Fallback menu is *also* MISSING.  Pl`; `Dropping back to fallback menu...`
- `rgy2k:RENEGADE__rgy2ksrc/renegade.pas:L133-386` **`MenuExec`** (2 hits) — `global.mnu`; `FIRSTCMD`
- `rgy2k:RENEGADE__rgy2ksrc/menus2.pas:L19-163` **`readin`** (2 hits) — `FIRSTCMD`; `GTITLE`
- `inq26:INIQUITY__inq26src/src/go/MENUS.PAS:L114-173` **`menuLoad`** (2 hits) — `FIRSTCMD`; `GTITLE`

### `RES11` (resident, 9,312 B) → suggested `MENUS`
- `imp71:IMPULSE__imp71src/MENUS.PAS:L360-677` **`semicmd`** (14 hits) — `Edit Message or File Conf? [M/F]:`; `Invalid command : Cmdkeys "`
- `tg25:MENUS.PAS:L291-551` **`semicmd`** (11 hits) — `Invalid command : Cmdkeys "`; `* Read private mail`
- `rgy2k:RENEGADE__rgy2ksrc/menus.pas:L431-797` **`semicmd`** (7 hits) — `* Message base edit`; `* File base edit`
- `imp71:IMPULSE__imp71src/MENUS.PAS:L31-69` **`readin2`** (3 hits) — `Dropping back to fallback menu...`; `Access denied.`
- `tg25:MENUS.PAS:L35-65` **`readin2`** (3 hits) — `Dropping back to fallback menu...`; `Access denied.`
- `imp71:IMPULSE__imp71src/MENUS2.PAS:L166-260` **`readin`** (2 hits) — `Dropping back to fallback menu...`; `FIRSTCMD`

### `RES13` (resident, 1,936 B) → suggested `SYS`
- `imp71:IMPULSE__imp71src/SYS.PAS:L56-107` **`sysInitUserREcFile`** (3 hits) — `Impulse Sysop`; `000-000-0000`
- `imp71:IMPULSE__imp71src/SYS.PAS:L159-186` **`sysInitFileBoardFile`** (3 hits) — `:DLOADS\`; `Unused`
- `imp71:IMPULSE__imp71src/SYSOP9.PAS:L107-141` **`dlbei`** (3 hits) — `:DLOADS\`; `Unused`
- `tg25:SYSOP9.PAS:L114-147` **`dlbei`** (2 hits) — `:DLOADS\`; `NEWDIR`
- `imp71:IMPULSE__imp71src/SYS.PAS:L41-55` **`sysDestroyFiles`** (2 hits) — `trap.msg`; `msgtmp`
- `imp71:IMPULSE__imp71src/SYS.PAS:L118-158` **`sysInitMsgBoardFile`** (2 hits) — `NEWBOARD`; `Unused`

### `RES19` (resident, 1,664 B) → suggested `RES19`
- `imp71:IMPULSE__imp71src/TIMEJUNK.PAS:L139-165` **`pdt2dat`** (2 hits) — `JanFebMarAprMayJunJulAugSepOctNovDec`; `SunMonTueWedThuFriSat`
- `tg25:TIMEJUNK.PAS:L139-165` **`pdt2dat`** (2 hits) — `JanFebMarAprMayJunJulAugSepOctNovDec`; `SunMonTueWedThuFriSat`

### `OVL00` (overlay, 11,060 B) → suggested `INITP`
- `imp71:IMPULSE__imp71src/INITP.PAS:L143-551` **`findbadpaths`** (47 hits) — `This path is bad or missing.`; `v2 Installed - 4kb Buffer`
- `imp71:IMPULSE__imp71src/INITP.PAS:L40-116` **`sc`** (22 hits) — `-E<E,N,#> Exits (E)rrorlevel or (N)o`; `-X<time> Exit to run external event `
- `tg25:INITP.PAS:L243-535` **`findbadpaths`** (16 hits) — `This path is bad or missing.`; `path is currently "`
- `tg25:INIT.PAS:L1119-1289` **`dostuff`** (15 hits) — `protocol.dat`; `uploads.dat`
- `tg25:INIT16E1.PAS:L813-955` **`dostuff`** (12 hits) — `protocol.dat`; `uploads.dat`
- `rgy2k:RENEGADE__rgy2ksrc/boot.pas:L77-456` **`findbadpaths`** (6 hits) — `This path is bad or missing.`; `slogxxxx.log`

### `OVL01` (overlay, 13,532 B) → suggested `WFCMENU`
- `imp71:IMPULSE__imp71src/WFCMENU.PAS:L89-147` **`getresultcode`** (52 hits) — `CONNECT 128000`; `CONNECT TELNET`
- `imp71:IMPULSE__imp71src/WFCMENU.PAS:L445-884` **`runoption`** (17 hits) — `|07Log on? |08(|15Y|07es|08/|15N|07o`; `|U1Edit Message or File Conf? |U9[|U`
- `imp71:IMPULSE__imp71src/WFCMENU.PAS:L419-444` **`InitItems`** (20 hits) — `Conference Editor`; `Sysop Loggings`
- `rgy2k:RENEGADE__rgy2ksrc/boot.pas:L77-456` **`findbadpaths`** (19 hits) — `CONNECT 115200`; `CONNECT 28800`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2b.pas:L57-260` **`WhichBaud`** (17 hits) — `CONNECT 115200`; `CONNECT 28800`
- `tg25:WFCMENU.PAS:L638-1048` **`wfcbat`** (8 hits) — `Do you REALLY want to pack the messa`; `[> Returned from "TERM.BAT" at`

### `OVL02` (overlay, 2,678 B) → suggested `CMD`
- `imp71:IMPULSE__imp71src/CMD.PAS:L78-150` **`Filter`** (6 hits) — `Copyright in 1995(98) by Tumyeto Sof`; `LADLE <ansifile> <template> <diz pat`
- `imp71:IMPULSE__imp71src/LADLE.PAS:L52-97` **`Exist`** (4 hits) — `Copyright in 1995(98) by Tumyeto Sof`; `DizPath -MUST- include ending \ mark`
- `imp71:IMPULSE__imp71src/CMD.PAS:L27-71` **`cmdOneliners`** (6 hits) — `No Onliners Exist!`; `oneline.bot`

### `OVL03` (overlay, 9,725 B) → suggested `SYSOP1`
- `imp71:IMPULSE__imp71src/SYSOP1.PAS:L131-363` **`pprint`** (50 hits) — `Type: (A)scii (C)ommand (E)xternal (`; `New environment setup commandline:`
- `tg25:SYSOP1.PAS:L145-377` **`pprint`** (49 hits) — `Type: (A)scii (C)ommand (E)xternal (`; `New environment setup commandline:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop1.pas:L95-307` **`nnon`** (39 hits) — `New environment setup commandline:`; `New max DOS chrs in commandline:`
- `imp71:IMPULSE__imp71src/SYSOP1.PAS:L381-441` **`nar`** (10 hits) — `Protocol to insert before? (0-`; `* Inserted new protocol`
- `tg25:SYSOP1.PAS:L395-456` **`nar`** (10 hits) — `Protocol to insert before? (0-`; `* Inserted new protocol`
- `rgy2k:RENEGADE__rgy2ksrc/sysop1.pas:L326-388` **`nar`** (9 hits) — `Protocol to insert before? (0-`; `Protocol to delete? (0-`

### `OVL04` (overlay, 5,046 B) → suggested `ULCHECK`
- `imp71:IMPULSE__imp71src/ULCHECK.PAS:L121-130` **`Start`** (5 hits) — `Testing Zip Interior`; `Getting Description`
- `imp71:IMPULSE__imp71src/ULCHECK.PAS:L241-328` **`printul`** (2 hits) — `remove.txt`; `ULCHECK`

### `OVL05` (overlay, 7,428 B) → suggested `FILE1`
- `imp71:IMPULSE__imp71src/FILE1.PAS:L68-105` **`nope`** (8 hits) — `This file is marked as PRIVATE.`; `Request this file now? [Y] :`
- `tg25:FILE1.PAS:L81-122` **`nope`** (7 hits) — `Request this file now? [Y] :`; `Not enough time to download.`
- `imp71:IMPULSE__imp71src/FILE1.PAS:L220-310` **`dodescrs`** (5 hits) — `|U2Enter Description:`; `Private File?`
- `rgy2k:RENEGADE__rgy2ksrc/file1.pas:L77-122` **`nope`** (3 hits) — `Request this file now? [Y] :`; `reqfile`
- `imp71:IMPULSE__imp71src/FILE1.PAS:L402-425` **`fBaseList`** (3 hits) — `filebase.mid`; `filebase.top`
- `imp71:IMPULSE__imp71src/FILE5.PAS:L21-175` **`uploadfiles`** (2 hits) — `|U2Enter Description:`; `FILES.BBS`

### `OVL06` (overlay, 6,784 B) → suggested `MAIL1`
- `imp71:IMPULSE__imp71src/MAIL1.PAS:L1030-1274` **`readytogo`** (9 hits) — `Not enough disk space to save a mess`; `Enter name, or <CR> for your own.`
- `imp71:IMPULSE__imp71src/MAIL1.PAS:L687-843` **`readytogo`** (6 hits) — `Enter name, or <CR> for your own.`; `you want on this base.`
- `tg25:MAIL1.PAS:L647-801` **`readytogo`** (6 hits) — `Enter name, or <CR> for your own.`; `you want on this base.`
- `imp71:IMPULSE__imp71src/MAIL1.PAS:L437-590` **`inputthemessage`** (2 hits) — `Not enough disk space to save a mess`; `temp2.msg`
- `imp71:IMPULSE__imp71src/MAIL1.PAS:L608-686` **`getaddr`** (3 hits) — `* Origin:`; `temp2.msg`
- `imp71:IMPULSE__imp71src/MAIL1.PAS:L966-1029` **`getaddr`** (3 hits) — `* Origin:`; `temp2.msg`

### `OVL07` (overlay, 8,065 B) → suggested `ANSIEDIT`
- `imp71:IMPULSE__imp71src/ANSIEDIT.PAS:L493-600` **`openquotefile`** (3 hits) — `|07Too many lines in quote`; `Quoting`
- `imp71:IMPULSE__imp71src/MAIL1.PAS:L311-417` **`openquotefile`** (2 hits) — `|07Too many lines in quote`; `msgtmp`

### `OVL08` (overlay, 9,954 B) → suggested `FILE11`
- `imp71:IMPULSE__imp71src/FILE11.PAS:L115-416` **`searchb`** (17 hits) — `|NL|U0Download Which File |U9[|U2CR=`; `|NL|U0Info on which file |U9[|U2CR=`
- `imp71:IMPULSE__imp71src/FILE11.PAS:L563-594` **`searchd`** (2 hits) — `Search all directories?`; `Searching for "`
- `rgy2k:RENEGADE__rgy2ksrc/file11.pas:L457-503` **`searchd`** (2 hits) — `Search all directories?`; `Searching for "`
- `tg25:FILE11.PAS:L326-352` **`searchd`** (2 hits) — `Search all directories?`; `Searching for "`
- `imp71:IMPULSE__imp71src/FILE11.PAS:L417-468` **`search2`** (2 hits) — `|U0Searching |U9[|U3`; `|U9]|U0`
- `imp71:IMPULSE__imp71src/FILE11.PAS:L507-562` **`searchbd`** (2 hits) — `|U0Searching |U9[|U3`; `|U9]|U0`

### `OVL09` (overlay, 2,954 B) → suggested `NUV`
- `imp71:IMPULSE__imp71src/NUV.PAS:L104-236` **`chkforcmnt`** (12 hits) — `Would you like to add a comment?`; `Enter your comment on this user`
- `imp71:IMPULSE__imp71src/NEWUSERS.PAS:L55-171` **`p2`** (2 hits) — `newuser`; `nuv.dat`

### `OVL10` (overlay, 28,914 B) → suggested `SYSOP3`
- `imp71:IMPULSE__imp71src/SYSOP3.PAS:L921-1281` **`lcmds3`** (82 hits) — `Each time the user logs on from now `; `Access denied - This user is protect`
- `tg25:SYSOP3.PAS:L788-1129` **`lcmds3`** (79 hits) — `Each time the user logs on from now `; `Access denied - This user is protect`
- `rgy2k:RENEGADE__rgy2ksrc/sysop3.pas:L792-1243` **`chrecords`** (30 hits) — `Each time the user logs on from now `; `Access denied - This user is protect`
- `imp71:IMPULSE__imp71src/SYSOP3.PAS:L593-748` **`get_f_ac`** (24 hits) — `Which AR flag? <CR>=Quit :`; `Seperate SysOp logging`
- `imp71:IMPULSE__imp71src/SYSOP3.PAS:L850-915` **`chrecords`** (17 hits) — `Select: (0-4) [M]ail [F]ile [Q]uit :`; `Select: (0-3) [C]all [M]ail [Q]uit :`
- `tg25:SYSOP3.PAS:L720-782` **`chrecords`** (17 hits) — `Select: (0-4) [M]ail [F]ile [Q]uit :`; `Select: (0-3) [C]all [M]ail [Q]uit :`

### `OVL11` (overlay, 16,730 B) → suggested `SCRIPT`
- `imp71:IMPULSE__imp71src/SCRIPT.PAS:L579-950` **`Run`** (47 hits) — `|12Script execution error in`; `|12Please notify Sysop`
- `imp71:IMPULSE__imp71src/SCRIPT.PAS:L188-222` **`SetVar`** (2 hits) — `Variable name missing`; `Out of variable space`
- `imp71:IMPULSE__imp71src/SCRIPT.PAS:L405-434` **`Search`** (2 hits) — `Label not found:`; `Label missing`

### `OVL12` (overlay, 4,646 B) → suggested `MAIL4`
- `imp71:IMPULSE__imp71src/MAIL4.PAS:L84-367` **`getout`** (11 hits) — `Extract filename? (default="EXT.TXT"`; `JanFebMarAprMayJunJulAugSepOctNovDec`
- `tg25:MAIL4.PAS:L97-470` **`getout`** (10 hits) — `Extract filename? (default="EXT.TXT"`; `JanFebMarAprMayJunJulAugSepOctNovDec`
- `imp71:IMPULSE__imp71src/MAIL5.PAS:L222-544` **`scaninput`** (3 hits) — `Extract filename? (default="EXT.TXT"`; `Strip color codes from output?`
- `tg25:MAIL5.PAS:L317-642` **`scaninput`** (3 hits) — `Extract filename? (default="EXT.TXT"`; `Strip color codes from output?`
- `rgy2k:RENEGADE__rgy2ksrc/email.pas:L514-852` **`rescan`** (3 hits) — `Forward letter to which user?`; `Forwarded letter to`
- `rgy2k:RENEGADE__rgy2ksrc/mail0.pas:L315-382` **`extract`** (2 hits) — `Strip color codes from output?`; `Are you sure?`

### `OVL13` (overlay, 7,864 B) → suggested `MAIL5`
- `imp71:IMPULSE__imp71src/MAIL5.PAS:L222-544` **`scaninput`** (26 hits) — `Highest-read pointer for this base s`; `Extract filename? (default="EXT.TXT"`
- `tg25:MAIL5.PAS:L317-642` **`scaninput`** (24 hits) — `Highest-read pointer for this base s`; `Extract filename? (default="EXT.TXT"`
- `rgy2k:RENEGADE__rgy2ksrc/mail5.pas:L183-565` **`CantBeSeen`** (5 hits) — `Highest-read pointer for this base s`; `Already at the first message.`
- `imp71:IMPULSE__imp71src/MAIL5.PAS:L34-94` **`nope`** (3 hits) — `Your access does not allow you to po`; `Your access privledges do not includ`
- `tg25:MAIL5.PAS:L31-95` **`nope`** (3 hits) — `Your access does not allow you to po`; `Your access privledges do not includ`
- `imp71:IMPULSE__imp71src/MAIL4.PAS:L84-367` **`getout`** (3 hits) — `Extract filename? (default="EXT.TXT"`; `Strip color codes from output?`

### `OVL14` (overlay, 9,073 B) → suggested `LOGON1`
- `imp71:IMPULSE__imp71src/LOGON1.PAS:L378-605` **`getuser`** (29 hits) — `Idiot tried to gain illegal system i`; `Idiot tried to crash system with neg`
- `tg25:LOGON1.PAS:L312-578` **`getuser`** (21 hits) — `Idiot tried to gain illegal system i`; `Idiot tried to crash system with neg`
- `rgy2k:RENEGADE__rgy2ksrc/logon.pas:L634-997` **`getuser`** (16 hits) — `This time window allows certain othe`; `Please call back later, after it has`
- `imp71:IMPULSE__imp71src/LOGON1.PAS:L118-269` **`doshuttle`** (12 hits) — `Why do you want to log on as new aga`; `You have not been validated yet.`
- `imp71:IMPULSE__imp71src/LOGON1.PAS:L279-377` **`dobackspace`** (8 hits) — `This time window allows certain othe`; `Only certain users allowed online at`
- `tg25:LOGON1.PAS:L216-311` **`dobackspace`** (8 hits) — `This time window allows certain othe`; `Only certain users allowed online at`

### `OVL15` (overlay, 2,820 B) → suggested `NEWUSERS`
- `imp71:IMPULSE__imp71src/NEWUSERS.PAS:L36-54` **`p1`** (3 hits) — `New user applied for access :`; `newuser`
- `imp71:IMPULSE__imp71src/NEWUSERS.PAS:L172-220` **`newuser`** (3 hits) — `Validation E-mail`; `newuinfo`
- `imp71:IMPULSE__imp71src/NEWUSERS.PAS:L55-171` **`p2`** (4 hits) — `newuser.inf`; `nuvalert`
- `imp71:IMPULSE__imp71src/NEWUSERS.PAS:L221-240` **`newuserinit`** (3 hits) — `nonewusr`; `NEW USER`
- `tg25:NEWUSERS.PAS:L242-268` **`newuserinit`** (3 hits) — `nonewusr`; `NEW USER`
- `tg25:NEWUSERS.PAS:L39-59` **`showstuff`** (3 hits) — `nonewusr`; `newuser`

### `OVL16` (overlay, 3,057 B) → suggested `LOGON2`
- `imp71:IMPULSE__imp71src/LOGON2.PAS:L237-300` **`logoff`** (4 hits) — `logoff.bat @F @L @B @G @T @R`; `/ Time on:`
- `tg25:LOGON2.PAS:L378-435` **`logoff`** (4 hits) — `logoff.bat @F @L @B @G @T @R`; `/ Time on:`
- `rgy2k:RENEGADE__rgy2ksrc/maint.pas:L322-453` **`LogoffMaint`** (2 hits) — `laston.dat`; `NO CARRIER`
- `imp71:IMPULSE__imp71src/LOGON2.PAS:L31-236` **`onlinetime`** (2 hits) — `laston.dat`; `nuv.dat`

### `OVL17` (overlay, 7,049 B) → suggested `IMPDOS`
- `imp71:IMPULSE__imp71src/IMPDOS.PAS:L56-341` **`restr1`** (18 hits) — `Invalid path, not directory,|NLor di`; `Wildcards not allowed in destination`
- `tg25:FILE5.PAS:L62-492` **`restr1`** (15 hits) — `Wildcards not allowed in destination`; `Syntax is:   "IFL filename"`
- `inq26:INIQUITY__inq26src/src/go/MICRODOS.PAS:L128-554` **`mdMicroCommand`** (13 hits) — `Wildcards not allowed in destination`; `Syntax is:   "IFL filename"`
- `rgy2k:RENEGADE__rgy2ksrc/file5.pas:L59-451` **`docmd`** (11 hits) — `Wildcards not allowed in destination`; `Unable to create directory.`
- `imp71:IMPULSE__imp71src/IMPDOS.PAS:L42-46` **`versionInfo`** (2 hits) — `|NLCopyrighted by Tumyeto Software|N`; `|NLImpDOS(R) Version`

### `OVL18` (overlay, 1,723 B) → suggested `ISLU`
- `imp71:IMPULSE__imp71src/ISLU.PAS:L16-27` **`error`** (5 hits) — `Syntax is ISLC <filename.ext>`; `ex:  ISLC TEST.ISL`
- `imp71:IMPULSE__imp71src/ISLU.PAS:L69-103` **`decomp_line`** (3 hits) — `Impulse Scriptinging Language DeComp`; `Revision 0.02 compiled on 02-26-98`
- `imp71:IMPULSE__imp71src/ISLU.PAS:L31-65` **`comp_line`** (3 hits) — `Impulse Scripting Language Compiler.`; `Revision 0.02 Compiled on 02-26-98`
- `imp71:IMPULSE__imp71src/ISLC.PAS:L21-33` **`error`** (3 hits) — `does not exist!`; `Unable to open`
- `imp71:IMPULSE__imp71src/ISLD.PAS:L20-32` **`error`** (3 hits) — `does not exist!`; `Unable to open`

### `OVL20` (overlay, 9,451 B) → suggested `MAIL7`
- `imp71:IMPULSE__imp71src/MAIL7.PAS:L127-362` **`sendqwk`** (22 hits) — `Preparing .QWK packet...`; `CONTROLTYPE = DROP`
- `imp71:IMPULSE__imp71src/MAIL7.PAS:L363-516` **`recieverep`** (10 hits) — `You sent the WRONG REP packet bub.`; `Unrecognized command - "`
- `inq26:INIQUITY__inq26src/src/go/QWKMAIL.PAS:L180-483` **`qdUpdatePtrs`** (4 hits) — `CONTROLTYPE = DROP`; `CONTROLTYPE = ADD`

### `OVL21` (overlay, 4,601 B) → suggested `MISC4`
- `imp71:IMPULSE__imp71src/MISC4.PAS:L153-225` **`usernmatch`** (6 hits) — `InfoForm answer file not found: "`; `Questionairre answers not found.`
- `tg25:MISC4.PAS:L237-306` **`usernmatch`** (5 hits) — `InfoForm answer file not found: "`; `Questionairre answers not found.`
- `imp71:IMPULSE__imp71src/MISC4.PAS:L226-260` **`readasw1`** (4 hits) — `InfoForm answer file not found: "`; `List entire answer file?`
- `tg25:MISC4.PAS:L307-341` **`readasw1`** (4 hits) — `InfoForm answer file not found: "`; `List entire answer file?`
- `rgy2k:RENEGADE__rgy2ksrc/script.pas:L363-398` **`readasw1`** (3 hits) — `InfoForm answer file not found: "`; `List entire answer file?`

### `OVL22` (overlay, 1,821 B) → suggested `MISC2`
- `imp71:IMPULSE__imp71src/MISC2.PAS:L59-90` **`bbsListView`** (5 hits) — `|U7No bbs list is empty!|NL`; `BBSLIST.DAT`
- `imp71:IMPULSE__imp71src/MISC2.PAS:L92-121` **`InputInf`** (2 hits) — `|U1Save this?`; `BBSLIST.DAT`
- `rgy2k:RENEGADE__rgy2ksrc/bulletin.pas:L24-56` **`bulletins`** (2 hits) — `bulletin;bullet`; `bulletin;`
- `tg25:MISC2.PAS:L60-91` **`bulletins`** (2 hits) — `bulletin;bullet`; `bulletin;`

### `OVL23` (overlay, 4,782 B) → suggested `FILE13`
- `imp71:IMPULSE__imp71src/FILE13.PAS:L244-313` **`sort`** (8 hits) — `Order: (^3A^4)scending (^3D^4)escend`; `Sorting method? (?=help) [N] :`
- `tg25:FILE13.PAS:L244-313` **`sort`** (8 hits) — `Order: (^3A^4)scending (^3D^4)escend`; `Sorting method? (?=help) [N] :`

### `OVL24` (overlay, 10,164 B) → suggested `FILE10`
- `imp71:IMPULSE__imp71src/FILE10.PAS:L185-436` **`editfiles`** (40 hits) — `(-1 makes inactive for this file wit`; `Use which: [B]ytes [K]Bytes [X]modem`
- `tg25:FILE10.PAS:L185-422` **`editfiles`** (35 hits) — `(-1 makes inactive for this file wit`; `Use which: [B]ytes [K]Bytes [X]modem`
- `rgy2k:RENEGADE__rgy2ksrc/file10.pas:L55-474` **`editfile`** (24 hits) — `(-1 makes inactive for this file wit`; `Move file (Q=Quit,?=List,#=Move-to b`
- `imp71:IMPULSE__imp71src/FILE10.PAS:L20-153` **`move`** (12 hits) — `Move file (Q=Quit,?=List,#=Move-to b`; `File does not actually exist.`
- `tg25:FILE10.PAS:L21-149` **`move`** (12 hits) — `Move file (Q=Quit,?=List,#=Move-to b`; `File does not actually exist.`
- `imp71:IMPULSE__imp71src/FILE10.PAS:L442-559` **`valfiles`** (5 hits) — `Prompt for validation? (Y)es, (N)o, `; `Validate? (Y/N,V=View,Q=Quit) :`

### `OVL25` (overlay, 2,359 B) → suggested `FILE5`
- `imp71:IMPULSE__imp71src/FILE5.PAS:L21-175` **`uploadfiles`** (13 hits) — `|U1All files being marked NON-Privat`; `|U3Add File? |U1[A/Y/N/D/J/?/Q] |U2`
- `imp71:IMPULSE__imp71src/FILE1.PAS:L220-310` **`dodescrs`** (2 hits) — `|U2Enter Description:`; `FILES.BBS`

### `OVL26` (overlay, 2,808 B) → suggested `SYSOP11`
- `imp71:IMPULSE__imp71src/SYSOP11.PAS:L100-132` **`showlogs`** (8 hits) — `Date (MM/DD/YY) or # days ago (0-`; `SysOp Logs available for up to`
- `tg25:SYSOP11.PAS:L106-129` **`showlogs`** (5 hits) — `Date (MM/DD/YY) or # days ago (0-`; `SysOp Logs available for up to`
- `rgy2k:RENEGADE__rgy2ksrc/sysop11.pas:L96-123` **`showlogs`** (3 hits) — `SysOp Logs available for up to`; `SysOp Log not found.`
- `imp71:IMPULSE__imp71src/SYSOP11.PAS:L53-99` **`mrnn`** (2 hits) — `ZLOG.DAT not found.`; `zlog.dat`
- `tg25:CONV17A.PAS:L569-797` **`make_paths`** (2 hits) — `ZLOG.DAT not found.`; `zlog.dat`
- `tg25:SYSOP11.PAS:L60-105` **`mrnn`** (2 hits) — `ZLOG.DAT not found.`; `zlog.dat`

### `OVL27` (overlay, 2,373 B) → suggested `SYSOP2`
- `imp71:IMPULSE__imp71src/SYSOP2.PAS:L28-132` **`DrawFirst`** (23 hits) — `UL/DL # files ratio (# files can DL `; `UL/DL K-bytes ratio (#k can DL per 1`

### `OVL28` (overlay, 855 B) → suggested `SYSOP21`
- `imp71:IMPULSE__imp71src/SYSOP21.PAS:L21-75` **`showsecrange`** (3 hits) — `Value to set (0-32767):`; `From (0-255):`
- `rgy2k:RENEGADE__rgy2ksrc/sysop21.pas:L22-73` **`showsecrange`** (3 hits) — `Value to set (0-32767):`; `From (0-255):`
- `tg25:SYSOP21.PAS:L29-83` **`showsecrange`** (3 hits) — `Value to set (0-32767):`; `From (0-255):`

### `OVL29` (overlay, 663 B) → suggested `SYSOP2Z`
- `imp71:IMPULSE__imp71src/SYSOP2Z.PAS:L16-49` **`pocolors`** (3 hits) — `Edit Multiple colors`; `Default color editor`

### `OVL30` (overlay, 1,360 B) → suggested `SYSOP2I`
- `imp71:IMPULSE__imp71src/SYSOP2I.PAS:L23-80` **`pofido`** (14 hits) — `Origin line             : "`; `Add tear/origin lines   :`
- `tg25:SYSOP2I.PAS:L35-105` **`pofido`** (6 hits) — `Enter your point number :`; `Enter your zone number  :`

### `OVL31` (overlay, 2,172 B) → suggested `SYSOP2H`
- `imp71:IMPULSE__imp71src/SYSOP2H.PAS:L81-121` **`pomisc`** (9 hits) — `*BROKEN*                     :`; `Default bulletin prefix file :`
- `imp71:IMPULSE__imp71src/SYSOP2H.PAS:L23-80` **`promptedit`** (4 hits) — `1234QN - [V]iew [?]MCI Help`; `Prompt Editor`
- `imp71:IMPULSE__imp71src/SYSOP2H.PAS:L15-22` **`instring`** (2 hits) — `Enter new "`; `" string:`
- `imp71:IMPULSE__imp71src/SYSOP2S.PAS:L35-42` **`instring`** (2 hits) — `Enter new "`; `" string:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2j.pas:L15-21` **`instring`** (2 hits) — `Enter new "`; `" string:`
- `tg25:SYSOP2S.PAS:L25-31` **`instring`** (2 hits) — `Enter new "`; `" string:`

### `OVL32` (overlay, 4,048 B) → suggested `SYSOP2G`
- `imp71:IMPULSE__imp71src/SYSOP2G.PAS:L103-186` **`ponewauto`** (9 hits) — `New user configuration              `; `Toggle AR Flag? (A-Z) <CR>=Quit [`
- `tg25:SYSOP2G.PAS:L113-194` **`ponewauto`** (9 hits) — `New user configuration              `; `Toggle AR Flag? (A-Z) <CR>=Quit [`
- `imp71:IMPULSE__imp71src/SYSOP3.PAS:L593-748` **`get_f_ac`** (3 hits) — `] [?]Help [Q]uit :`; `Restrictions [`
- `tg25:SYSOP3.PAS:L432-586` **`get_f_ac`** (3 hits) — `] [?]Help [Q]uit :`; `Restrictions [`
- `imp71:IMPULSE__imp71src/SYSOP3.PAS:L791-815` **`chhflags`** (2 hits) — `] [?]Help [Q]uit :`; `Restrictions [`
- `rgy2k:RENEGADE__rgy2ksrc/sysop3.pas:L475-646` **`get_f_ac`** (2 hits) — `] [?]Help [Q]uit :`; `Restrictions [`

### `OVL33` (overlay, 3,114 B) → suggested `SYSOP2F`
- `imp71:IMPULSE__imp71src/SYSOP2F.PAS:L15-116` **`pofilesconfig`** (27 hits) — `This should be "GATE1" (or "GATE2", `; `OTHERWISE, it should be "COM1" (or "`
- `tg25:SYSOP2F.PAS:L22-91` **`pofilesconfig`** (8 hits) — `This should be "GATE1" (or "GATE2", `; `New min resume k-bytes:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2f.pas:L15-88` **`pofilesconfig`** (5 hits) — `New min resume k-bytes:`; `)  (255 to disable)`
- `imp71:IMPULSE__imp71src/SYSOP2B.PAS:L70-222` **`pofile`** (2 hits) — `In-active`; `Active`
- `tg25:SYSOP2B.PAS:L74-241` **`pofile`** (2 hits) — `In-active`; `Active`

### `OVL34` (overlay, 3,686 B) → suggested `SYSOP2E`
- `imp71:IMPULSE__imp71src/SYSOP2E.PAS:L15-135` **`poflagfunc`** (30 hits) — `|NLEnter value for this function:`; `[E]nable [D]isable this function:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2e.pas:L24-152` **`poflagfunc`** (5 hits) — `[E]nable [D]isable this function:`; `De-compressing bases...`
- `tg25:SYSOP2E.PAS:L30-168` **`poflagfunc`** (5 hits) — `[E]nable [D]isable this function:`; `De-compressing bases...`

### `OVL35` (overlay, 3,208 B) → suggested `SYSOP2D`
- `imp71:IMPULSE__imp71src/SYSOP2D.PAS:L15-97` **`pogenvar`** (25 hits) — `Back SysOp Log keep days   [`; `Number of logon attempts   [`
- `tg25:SYSOP2D.PAS:L22-105` **`pogenvar`** (4 hits) — `System variables`; `(0-32767)`

### `OVL36` (overlay, 2,599 B) → suggested `SYSOP2C`
- `imp71:IMPULSE__imp71src/SYSOP2C.PAS:L23-78` **`poslsettings`** (20 hits) — `Full Co-SysOp       [`; `See unval. files    [`
- `tg25:SYSOP2C.PAS:L30-87` **`poslsettings`** (2 hits) — `QABCDEFGHIJKLMNOPRS`; `System ACS settings`

### `OVL37` (overlay, 6,519 B) → suggested `SYSOP2B`
- `imp71:IMPULSE__imp71src/SYSOP2B.PAS:L70-222` **`pofile`** (51 hits) — `will be printed each time a caller u`; `New BBS phone number, entered in the`
- `tg25:SYSOP2B.PAS:L74-241` **`pofile`** (19 hits) — `New BBS phone number, entered in the`; `and the user will be hung up.`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2a.pas:L60-203` **`pofile`** (12 hits) — `New pre-event warning time [`; `A. SysOp password        :`
- `imp71:IMPULSE__imp71src/SYSOP2B.PAS:L36-69` **`gettimerange`** (8 hits) — `|NL|NLAll entries in 24 hour time.  `; `change time range`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2a.pas:L34-59` **`gettimerange`** (6 hits) — `Starting time:`; `Ending time:`
- `tg25:SYSOP2B.PAS:L45-73` **`gettimerange`** (6 hits) — `Starting time:`; `Ending time:`

### `OVL38` (overlay, 462 B) → suggested `SYSOP2J`
- `imp71:IMPULSE__imp71src/SYSOP2J.PAS:L15-49` **`ponode`** (5 hits) — `Enter ACS required to log in to this`; `Enter new node description:`

### `OVL39` (overlay, 3,398 B) → suggested `SYSOP2A`
- `imp71:IMPULSE__imp71src/SYSOP2A.PAS:L72-189` **`pomodem`** (19 hits) — `A:300 B:1200 C:2400 D:4800 E:9600 F:`; `No call modem re-initialization:`
- `tg25:SYSOP2A.PAS:L95-256` **`pomodem`** (3 hits) — `No call modem re-initialization:`; `The current rate is:`
- `imp71:IMPULSE__imp71src/SYSOP2A.PAS:L47-71` **`newmodemstring`** (5 hits) — `Enter NEW modem`; `Current modem`
- `tg25:SYSOP2A.PAS:L54-81` **`newmodemstring`** (4 hits) — `Enter NEW modem`; `Current modem`
- `imp71:IMPULSE__imp71src/SYSOP2A.PAS:L35-40` **`usefoss`** (2 hits) — `FOSSIL v7`; `Internal`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2b.pas:L30-48` **`newmodemstring`** (2 hits) — `string: "`; `string:`

### `OVL41` (overlay, 11,795 B) → suggested `CUSER`
- `imp71:IMPULSE__imp71src/CUSER.PAS:L470-630` **`removecheck`** (14 hits) — `|U0File Listing |U1-|U0 Choose Your `; `|U05. Extended Description`
- `imp71:IMPULSE__imp71src/CUSER.PAS:L216-255` **`forwardmail`** (6 hits) — `addressed to you will go to that per`; `hit <CR> to deactivate mail forwardi`
- `imp71:IMPULSE__imp71src/CUSER.PAS:L256-279` **`mailbox`** (6 hits) — `|NLDo you want your mail forwarded?`; `Do you want to close your mailbox?`
- `imp71:IMPULSE__imp71src/CUSER.PAS:L676-751` **`liststf`** (10 hits) — `Colors: (0-9) (L)ist (Q)uit :`; `Set multiple colors.`
- `tg25:CUSER.PAS:L500-536` **`forwardmail`** (5 hits) — `addressed to you will go to that per`; `If you forward your mail, all mail`
- `tg25:CUSER.PAS:L705-753` **`liststf`** (9 hits) — `Colors: (0-9) (L)ist (Q)uit :`; `Set multiple colors.`

### `OVL42` (overlay, 19,282 B) → suggested `SYSOP2S`
- `imp71:IMPULSE__imp71src/SYSOP2S.PAS:L91-303` **`showstrings`** (114 hits) — `Message posted on Msgbase`; `# Total msgs on Msgbase`
- `imp71:IMPULSE__imp71src/SYSOP2S.PAS:L304-527` **`dostringstuff`** (6 hits) — `Enter new auto message border charac`; `|U1Invalid String Number!`
- `tg25:SYSOP2S.PAS:L118-215` **`dostringstuff`** (3 hits) — `Enter new auto message border charac`; `Enter new echo character:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop2j.pas:L125-236` **`dostringstuff`** (2 hits) — `Enter new echo character:`; `string.dat`
- `imp71:IMPULSE__imp71src/SYSOP2H.PAS:L15-22` **`instring`** (2 hits) — `Enter new "`; `" string:`
- `imp71:IMPULSE__imp71src/SYSOP2S.PAS:L35-42` **`instring`** (2 hits) — `Enter new "`; `" string:`

### `OVL44` (overlay, 11,539 B) → suggested `SYSOP9`
- `imp71:IMPULSE__imp71src/SYSOP9.PAS:L191-407` **`dlbem`** (51 hits) — `Enter new upload path: ("D"=Same as `; `|07Begin editing at which? |08[|151|`
- `tg25:SYSOP9.PAS:L197-435` **`dlbem`** (36 hits) — `Enter new upload path: ("D"=Same as `; `Rename old filename to new filename?`
- `imp71:IMPULSE__imp71src/SYSOP8.PAS:L277-601` **`bem`** (24 hits) — `|07Begin editing at which? |08[|151|`; `|U9[|U04|U9]|U2 ACS req.    : "`
- `rgy2k:RENEGADE__rgy2ksrc/sysop9.pas:L152-375` **`dlbem`** (26 hits) — `Move old DIR file to new directory?`; `- Insuffient space on drive`
- `imp71:IMPULSE__imp71src/SYSOP9.PAS:L423-545` **`rnr`** (17 hits) — `|07File base editor |08[|15?|07-|15H`; `|07File base to insert before |08[|1`
- `tg25:SYSOP8.PAS:L285-598` **`bem`** (16 hits) — `Errors creating directory.`; `First entry in list`

### `OVL45` (overlay, 16,743 B) → suggested `SYSOP8`
- `imp71:IMPULSE__imp71src/SYSOP8.PAS:L277-601` **`bem`** (80 hits) — `Make SURE that this path is the one `; `to use, or messages may be inadverta`
- `tg25:SYSOP8.PAS:L285-598` **`bem`** (56 hits) — `Make SURE that this path is the one `; `to use, or messages may be inadverta`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas:L348-677` **`bem`** (38 hits) — `Rename old filenames to new filename`; `#:Modify item   <CR>Redisplay screen`
- `rgy2k:RENEGADE__rgy2ksrc/sysop8.pas:L188-505` **`bem`** (38 hits) — `Rename old filenames to new filename`; `#:Modify item   <CR>Redisplay screen`
- `imp71:IMPULSE__imp71src/SYSOP9.PAS:L191-407` **`dlbem`** (25 hits) — `|07Begin editing at which? |08[|151|`; `|U9[|U04|U9]|U2 ACS req.    : "`
- `imp71:IMPULSE__imp71src/SYSOP8.PAS:L617-751` **`anont`** (22 hits) — `|07Board number to delete? |08[|151|`; `You must have at least one message b`

### `OVL46` (overlay, 3,557 B) → suggested `CONF`
- `imp71:IMPULSE__imp71src/CONF.PAS:L106-151` **`ChangeConf`** (4 hits) — `You do not have ACS for that Confere`; `|U00 - All Conferences`
- `imp71:IMPULSE__imp71src/CONF.PAS:L152-230` **`EditConf`** (6 hits) — `File Conf Edit`; `Delete Which:`

### `OVL47` (overlay, 5,985 B) → suggested `MAIL6`
- `imp71:IMPULSE__imp71src/MAIL6.PAS:L86-153` **`mailr`** (15 hits) — `Continuous message listing off.`; `Continuous message listing on.`
- `tg25:MAIL6.PAS:L86-153` **`mailr`** (15 hits) — `Continuous message listing off.`; `Continuous message listing on.`
- `rgy2k:RENEGADE__rgy2ksrc/email.pas:L853-941` **`mailr`** (11 hits) — `Continuous message listing off.`; `Continuous message listing on.`
- `imp71:IMPULSE__imp71src/MAIL6.PAS:L255-300` **`purgepriv`** (9 hits) — `Delete mail (?=help) :`; `Ignore (next message)`
- `tg25:MAIL6.PAS:L255-300` **`purgepriv`** (9 hits) — `Delete mail (?=help) :`; `Ignore (next message)`
- `imp71:IMPULSE__imp71src/MAIL6.PAS:L158-217` **`purgeit`** (6 hits) — `This is a permanent message.`; `Purge posts (?=help) :`

### `OVL49` (overlay, 3,754 B) → suggested `MAIL9`
- `imp71:IMPULSE__imp71src/MAIL9.PAS:L146-191` **`writeAutoMsg`** (5 hits) — `You are restricted from writing auto`; `Changed Auto-message`
- `imp71:IMPULSE__imp71src/MAIL9.PAS:L115-145` **`readAutoMsg`** (5 hits) — `No AutoMessage available.`; `AUTOREAD.BOT`
- `tg25:MAIL9.PAS:L163-205` **`readamsg`** (4 hits) — `No AutoMessage available.`; `(Posted Anonymously)`
- `tg25:MAIL9.PAS:L206-275` **`wamsg`** (3 hits) — `You are restricted from writing auto`; `Auto-message saved.`
- `imp71:IMPULSE__imp71src/MAIL9.PAS:L192-210` **`replyAutoMsg`** (3 hits) — `Nothing to reply to.`; `Your auto-message`
- `tg25:MAIL9.PAS:L276-294` **`replyamsg`** (3 hits) — `Nothing to reply to.`; `Your auto-message`

### `OVL50` (overlay, 1,992 B) → suggested `MAIL3`
- `imp71:IMPULSE__imp71src/MAIL3.PAS:L49-269` **`getout`** (8 hits) — `Not Validated`; `Private Mail`
- `imp71:IMPULSE__imp71src/MAIL3.PAS:L17-35` **`what00`** (3 hits) — `"Problemed Person"`; `Anonymous`
- `tg25:MAIL3.PAS:L50-226` **`tnn`** (3 hits) — `Not Validated`; `Permanent`
- `tg25:MAIL3.PAS:L15-33` **`what00`** (2 hits) — `"Problemed Person"`; `"Abby"`
- `rgy2k:RENEGADE__rgy2ksrc/mail5.pas:L183-565` **`CantBeSeen`** (2 hits) — `Anonymous`; `Permanent`
- `imp71:IMPULSE__imp71src/MAIL1.PAS:L1030-1274` **`readytogo`** (2 hits) — `Private Mail`; `msgtmp`

### `OVL51` (overlay, 7,057 B) → suggested `MAIL2`
- `imp71:IMPULSE__imp71src/MAIL2.PAS:L134-259` **`doit`** (16 hits) — `Enter user number, user name, or par`; `Your access privledges do not includ`
- `tg25:MAIL2.PAS:L125-226` **`doit`** (16 hits) — `Enter user number, user name, or par`; `Your access privledges do not includ`
- `rgy2k:RENEGADE__rgy2ksrc/email.pas:L120-284` **`doit`** (10 hits) — `Your access privledges do not includ`; `Sending mass-mail to ALL USERS.`
- `imp71:IMPULSE__imp71src/MAIL2.PAS:L275-354` **`nope`** (6 hits) — `Your access privledges do not includ`; `Why do you want to send mail to your`
- `tg25:MAIL2.PAS:L240-319` **`nope`** (6 hits) — `Your access privledges do not includ`; `Why do you want to send mail to your`
- `rgy2k:RENEGADE__rgy2ksrc/email.pas:L296-426` **`nope`** (5 hits) — `Your access privledges do not includ`; `That user is forwarding his mail to`

### `OVL52` (overlay, 7,369 B) → suggested `MISC5`
- `imp71:IMPULSE__imp71src/MISC5.PAS:L176-337` **`logon1st`** (22 hits) — `daystart.bat @F @L @B @G @T @R`; `Updating SysOp Log files ...`
- `tg25:MISCX.PAS:L163-320` **`logon1st`** (17 hits) — `daystart.bat @F @L @B @G @T @R`; `Updating SysOp Log files ...`
- `imp71:IMPULSE__imp71src/MISC5.PAS:L99-140` **`dsr`** (2 hits) — `* Deleted user:`; `black.lst`
- `imp71:IMPULSE__imp71src/INITP.PAS:L143-551` **`findbadpaths`** (2 hits) — `nodes.dat`; `sysop.`
- `imp71:IMPULSE__imp71src/SYSOP11.PAS:L100-132` **`showlogs`** (2 hits) — `nodes.dat`; `sysop.`

### `OVL53` (overlay, 1,288 B) → suggested `MISC1`
- `imp71:IMPULSE__imp71src/MISC1.PAS:L35-64` **`reqchat`** (4 hits) — `Tried chatting (more than`; `Tried chatting more than`
- `tg25:MISC1.PAS:L27-111` **`reqchat`** (4 hits) — `Tried chatting (more than`; `Tried chatting more than`
- `imp71:IMPULSE__imp71src/MISC1.PAS:L65-100` **`userlist`** (4 hits) — `userlist.mid`; `userlist.TOP`
- `imp71:IMPULSE__imp71src/MISC1.PAS:L101-126` **`lastcaller`** (4 hits) — `lastcall.BOT`; `lastcall.mid`
- `rgy2k:RENEGADE__rgy2ksrc/syschat.pas:L20-113` **`reqchat`** (3 hits) — `Tried chatting (more than`; `times!)`

### `OVL54` (overlay, 8,965 B) → suggested `DOORS`
- `imp71:IMPULSE__imp71src/DOORS.PAS:L63-98` **`imp_drop_file`** (23 hits) — `COMDRIVER:    INTERNAL`; `EMULATION:    AVATAR`
- `imp71:IMPULSE__imp71src/DOORS.PAS:L251-321` **`dodoorfunc`** (8 hits) — `(A CString of "" will shell to DOS L`; `Running An Impulse Utiltiy/External `
- `rgy2k:RENEGADE__rgy2ksrc/doors.pas:L393-471` **`dodoorfunc`** (3 hits) — `Outputting DORINFO1.DEF ...`; `Outputting CHAIN.TXT ...`
- `tg25:DOORS.PAS:L318-390` **`dodoorfunc`** (2 hits) — `This command is inoperative!`; `Now running "`
- `imp71:IMPULSE__imp71src/DOORS.PAS:L99-148` **`write_dorinfo1_def`** (2 hits) — `dorinfo1.def`; `BAUD,N,8,1`
- `rgy2k:RENEGADE__rgy2ksrc/doors.pas:L93-139` **`write_dorinfo1_def`** (2 hits) — `dorinfo1.def`; `BAUD,N,8,1`

### `OVL55` (overlay, 807 B) → suggested `OVL55`
- `imp71:IMPULSE__imp71src/MISC3.PAS:L15-75` **`finduserws`** (2 hits) — `User not found.`; `Unknown User.`
- `rgy2k:RENEGADE__rgy2ksrc/user.pas:L91-142` **`finduserws`** (2 hits) — `User not found.`; `Unknown User.`
- `tg25:MISC3.PAS:L143-197` **`finduserws`** (2 hits) — `User not found.`; `Unknown User.`

### `OVL56` (overlay, 7,425 B) → suggested `SYSOP7`
- `imp71:IMPULSE__imp71src/SYSOP7.PAS:L214-474` **`sfl`** (36 hits) — `You already have 50 commands, delete`; `|NLNew tutorial file? [default ext="`
- `tg25:SYSOP7.PAS:L262-522` **`sfl`** (21 hits) — `New forced menu help-level (1-3,0=No`; `Insert how many commands? (1-`
- `rgy2k:RENEGADE__rgy2ksrc/sysop7.pas:L203-518` **`sfl`** (19 hits) — `New forced menu help-level (1-3,0=No`; `Insert how many commands? (1-`
- `imp71:IMPULSE__imp71src/SYSOP7.PAS:L122-139` **`med`** (4 hits) — `* Deleted menu file: "`; `Delete menu file:`
- `imp71:IMPULSE__imp71src/SYSOP7.PAS:L194-213` **`memp`** (2 hits) — `Move before which command? (1-`; `Move which command? (1-`
- `rgy2k:RENEGADE__rgy2ksrc/sysop7.pas:L186-202` **`memp`** (2 hits) — `Move before which command? (1-`; `Move which command? (1-`

### `OVL57` (overlay, 3,131 B) → suggested `SYSOP7M`
- `imp71:IMPULSE__imp71src/SYSOP7M.PAS:L25-163` **`memm`** (31 hits) — `(P)ulldown - (H)idden command  -  (U`; `|NL|U0Menu Editing |U5[|U1?/Help|U5]`
- `tg25:SYSOP7M.PAS:L24-123` **`memm`** (9 hits) — `Begin editing at which? (1-`; `New short description:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop7m.pas:L17-112` **`memm`** (8 hits) — `Begin editing at which? (1-`; `New short description:`
- `rgy2k:RENEGADE__rgy2ksrc/rg_mcfg.pas:L348-677` **`bem`** (3 hits) — `Begin editing at which? (1-`; `Jump to entry:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop5.pas:L228-519` **`gfepi`** (3 hits) — `Begin editing at which? (1-`; `Jump to entry:`
- `rgy2k:RENEGADE__rgy2ksrc/sysop8.pas:L188-505` **`bem`** (3 hits) — `Begin editing at which? (1-`; `Jump to entry:`

### `OVL58` (overlay, 1,729 B) → suggested `RUMORS`
- `imp71:IMPULSE__imp71src/RUMORS.PAS:L110-135` **`ListRumors`** (4 hits) — `rumors.dat`; `rumors.mid`
- `imp71:IMPULSE__imp71src/RUMORS.PAS:L136-155` **`deleteRumor`** (3 hits) — `Rumor to delete:`; `Deleted rumor:`
- `imp71:IMPULSE__imp71src/RUMORS.PAS:L43-71` **`RandomRumor`** (3 hits) — `No rumors exist!`; `rumors.dat`

### `OVL59` (overlay, 6,158 B) → suggested `FILE12`
- `imp71:IMPULSE__imp71src/FILE12.PAS:L137-373` **`plural`** (13 hits) — `Hanging up and taking phone off hook`; `No files detected!  Transfer aborted`
- `tg25:FILE12.PAS:L134-489` **`plural`** (13 hits) — `Hanging up and taking phone off hook`; `No files detected!  Transfer aborted`
- `rgy2k:RENEGADE__rgy2ksrc/file12.pas:L132-535` **`UpFile`** (6 hits) — `Hanging up and taking phone off hook`; `Ready to receive batch queue!`
- `imp71:IMPULSE__imp71src/FILE12.PAS:L70-90` **`removeubatchfiles`** (4 hits) — `Upload batch queue empty.`; `Upload queue now empty.`
- `rgy2k:RENEGADE__rgy2ksrc/file12.pas:L81-101` **`removeubatchfiles`** (4 hits) — `Upload batch queue empty.`; `Upload queue now empty.`
- `tg25:FILE12.PAS:L72-91` **`removeubatchfiles`** (4 hits) — `Upload batch queue empty.`; `Upload queue now empty.`

### `OVL61` (overlay, 8,231 B) → suggested `FILE6`
- `imp71:IMPULSE__imp71src/FILE6.PAS:L214-448` **`wasok`** (11 hits) — `You must remove some files from your`; `Insufficient time for download!!`
- `tg25:FILE6.PAS:L204-473` **`wasok`** (10 hits) — `You must remove some files from your`; `Insufficient time for download!!`
- `imp71:IMPULSE__imp71src/FILE6.PAS:L498-519` **`removebatchfiles`** (4 hits) — `File # to remove (1-`; `Batch queue empty.`
- `tg25:FILE6.PAS:L523-542` **`removebatchfiles`** (4 hits) — `File # to remove (1-`; `Batch queue empty.`
- `rgy2k:RENEGADE__rgy2ksrc/file6.pas:L639-661` **`removebatchfiles`** (3 hits) — `Batch queue empty.`; `Queue now empty.`
- `imp71:IMPULSE__imp71src/FILE6.PAS:L449-497` **`listbatchfiles`** (3 hits) — `Batch queue empty.`; `<No-Ratio>`

### `OVL62` (overlay, 3,900 B) → suggested `FILE8`
- `imp71:IMPULSE__imp71src/FILE8.PAS:L110-197` **`send1`** (7 hits) — `Transfer unsuccessful.`; `Transfer successful.`
- `imp71:IMPULSE__imp71src/FILE8.PAS:L198-274` **`receive1`** (7 hits) — `Transfer unsuccessful.`; `Receiving file(s)...`
- `tg25:FILE8.PAS:L135-264` **`send1`** (5 hits) — `Transfer unsuccessful.`; `Transfer successful.`
- `tg25:FILE8.PAS:L265-334` **`receive1`** (5 hits) — `Transfer unsuccessful.`; `Receiving file(s)...`
- `imp71:IMPULSE__imp71src/FILE8.PAS:L43-99` **`ymbadd`** (2 hits) — `Not enough time left in queue.`; `Batch queue full.`
- `tg25:FILE8.PAS:L68-124` **`ymbadd`** (2 hits) — `Not enough time left in queue.`; `Batch queue full.`

### `OVL63` (overlay, 5,213 B) → suggested `FILE9`
- `tg25:FILE9.PAS:L138-243` **`remove`** (14 hits) — `Uploader name does not match user na`; `Cannot remove credit from user.`
- `imp71:IMPULSE__imp71src/FILE9.PAS:L150-252` **`remove`** (12 hits) — `Uploader name does not match user na`; `Cannot remove credit from user.`
- `imp71:IMPULSE__imp71src/FILE9.PAS:L292-308` **`pointdate`** (5 hits) — `Enter limiting date for new files -`; `Date is currently set to`
- `tg25:FILE9.PAS:L276-288` **`pointdate`** (5 hits) — `Enter limiting date for new files -`; `Date is currently set to`
- `imp71:IMPULSE__imp71src/FILE9.PAS:L253-291` **`setdirs`** (3 hits) — `Set NewScan file bases (Q=Quit,?=Lis`; `will NOT be scanned.`
- `tg25:FILE9.PAS:L244-275` **`setdirs`** (3 hits) — `Set NewScan file bases (Q=Quit,?=Lis`; `will NOT be scanned.`

### `OVL65` (overlay, 1,366 B) → suggested `FILE4`
- `imp71:IMPULSE__imp71src/FILE4.PAS:L67-80` **`lfi`** (4 hits) — `Unsupported Archive Format`; `tmpview.txt`

### `OVL66` (overlay, 2,258 B) → suggested `LZHVIEW`
- `imp71:IMPULSE__imp71src/LZHVIEW.PAS:L85-149` **`DO_LZH`** (11 hits) — `lzhview.mid`; `lzhview.bot`

### `OVL67` (overlay, 2,421 B) → suggested `ZIPVIEWU`
- `imp71:IMPULSE__imp71src/ZIPVIEWU.PAS:L110-190` **`seekc`** (5 hits) — `Error - Corrupted or Not a ZIP File.`; `Error - File not found.`

### `OVL68` (overlay, 1,920 B) → suggested `FILE14`
- `imp71:IMPULSE__imp71src/FILE14.PAS:L62-112` **`addgifspecs`** (4 hits) — `Adding GifSpecs to files -`; `Added GifSpecs to`
- `tg25:FILE14.PAS:L62-114` **`addgifspecs`** (4 hits) — `Adding GifSpecs to files -`; `Added GifSpecs to`
- `rgy2k:RENEGADE__rgy2ksrc/file14.pas:L67-105` **`addgifspecs`** (3 hits) — `Adding GifSpecs to files -`; `Added GifSpecs to`
- `imp71:IMPULSE__imp71src/FILE14.PAS:L48-61` **`dogifspecs`** (2 hits) — `NOTFOUND`; `colors`
- `rgy2k:RENEGADE__rgy2ksrc/file14.pas:L53-66` **`dogifspecs`** (2 hits) — `NOTFOUND`; `colors`
- `tg25:FILE14.PAS:L48-61` **`dogifspecs`** (2 hits) — `NOTFOUND`; `colors`

### `OVL70` (overlay, 7,639 B) → suggested `MULTINOD`
- `imp71:IMPULSE__imp71src/MULTINOD.PAS:L94-124` **`whoson`** (10 hits) — `Entering a message`; `Waiting for Caller`
- `imp71:IMPULSE__imp71src/MULTINOD.PAS:L181-427` **`multichat`** (4 hits) — `joined the forum.`; `Send node message`
- `imp71:IMPULSE__imp71src/MULTINOD.PAS:L440-460` **`enternodemessage`** (3 hits) — `Send message to all nodes?`; `Enter message to send`
- `imp71:IMPULSE__imp71src/MULTINOD.PAS:L31-63` **`choosenode`** (2 hits) — `Enter a number from 1-`; `nodes.dat`
- `imp71:IMPULSE__imp71src/MULTINOD.PAS:L159-180` **`readnodemessages`** (2 hits) — `nodemess.dat`; `|U4"|U3`

### `OVL72` (overlay, 6,279 B) → suggested `FILE0`
- `imp71:IMPULSE__imp71src/FILE0.PAS:L165-206` **`fileinfo`** (7 hits) — `P. Private for:`; `File size  :`
- `tg25:FILE0.PAS:L174-214` **`fileinfo`** (6 hits) — `File size  :`; `Description:`
- `imp71:IMPULSE__imp71src/FILE0.PAS:L64-75` **`baddlpath`** (2 hits) — `Invalid DL path (file base #`; `: Unable to perform command.`
- `rgy2k:RENEGADE__rgy2ksrc/file0.pas:L48-59` **`baddlpath`** (2 hits) — `Invalid DL path (file base #`; `: Unable to perform command.`
- `tg25:FILE0.PAS:L62-75` **`baddlpath`** (2 hits) — `Invalid DL path (file base #`; `: Unable to perform command.`
- `rgy2k:RENEGADE__rgy2ksrc/file0.pas:L169-217` **`fileinfo`** (2 hits) — `Ask (Request File)`; `Resume later`
