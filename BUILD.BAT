@echo off
rem Build Impulse BBS v7.1 (IMP.EXE + IMP.OVR)
rem Requires: Borland Turbo Pascal 7.0 retail (Oct 30, 1992) (TPC.EXE + TURBO.TPL on PATH, or set TPC=path\to\TPC.EXE)
set OUTDIR=%1
if .%OUTDIR%==. set OUTDIR=BUILD
set COMP=%TPC%
if .%COMP%==. set COMP=TPC
if not exist %OUTDIR%\NUL mkdir %OUTDIR%
%COMP% /B /L /GS /GP /$D- /$G+ /$N+ /$E+ /$O+ /E%OUTDIR% /U%OUTDIR%;SRC /ISRC /OSRC SRC\IMP.PAS
if errorlevel 1 goto fail
echo.
echo Build succeeded: %OUTDIR%\IMP.EXE and %OUTDIR%\IMP.OVR
goto done
:fail
echo.
echo Build FAILED. Ensure Borland Turbo Pascal 7.0 retail (Oct 30, 1992) TPC.EXE is on PATH or set TPC=path\to\TPC.EXE
:done
set OUTDIR=
set COMP=
