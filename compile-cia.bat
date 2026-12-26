@echo off
rem Builds the 3DS CIA on Windows with a double click.
rem   compile-cia.bat        the players' build:  SonicMania-online.cia
rem   compile-cia.bat dev    with the dev tools (FTP, debug\log.txt):  SonicMania-online-DEV.cia
rem Both consoles of a match need the very same file: build once, copy it to both.
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%~dp0"
title Sonic Mania 3DS Online

set "OUT=SonicMania-online.cia"
set "DEV_TOOLS=0"
if /i "%~1"=="dev" set "OUT=SonicMania-online-DEV.cia"
if /i "%~1"=="dev" set "DEV_TOOLS=1"

rem make cannot work in a folder with spaces in its path
set "HERE=%CD%"
if not "%HERE%"=="%HERE: =%" (
    echo The folder's path has a space in it, which the compiler does not take:
    echo   "%HERE%"
    echo Move the project to a folder such as C:\sonic-mania-3ds-online and try again.
    goto failed
)

rem ---- devkitPro
set "DKP="
for %%D in (C D E F) do if not defined DKP if exist "%%D:\devkitPro\msys2\usr\bin\bash.exe" set "DKP=%%D:\devkitPro"
if not defined DKP (
    echo devkitPro, the 3DS compiler, is not installed.
    echo Its download page opens now: take devkitProUpdater-....exe, tick "3DS Development",
    echo keep the folder it proposes, then run this file again.
    start "" "https://github.com/devkitPro/installer/releases/latest"
    goto failed
)
set "BASH=%DKP%\msys2\usr\bin\bash.exe"
set "MSYSTEM=MSYS"
set "CHERE_INVOKING=1"
echo devkitPro: %DKP%

rem ---- the game's code and two libraries are other repositories (submodules)
if exist "dependencies\Sonic-Mania-Decompilation\SonicMania\Game.c" if exist "dependencies\all\stb_vorbis\stb_vorbis.c" if exist "dependencies\all\tinyxml2\tinyxml2.cpp" goto sources
where git >nul 2>nul
if errorlevel 1 (
    echo Part of the source code is missing, and Git is needed to fetch it: https://git-scm.com/download/win
    echo Install it, then run this file again. ^(A ZIP from GitHub does not have those parts: use "git clone".^)
    goto failed
)
echo Fetching the rest of the source code...
git submodule update --init --recursive
if errorlevel 1 goto failed
:sources

rem ---- the 3DS libraries; nothing to download once they are there
echo Checking the 3DS libraries...
"%BASH%" -lc "pacman -T 3ds-libtheora 3ds-libogg 3ds-curl 3ds-mbedtls 3ds-jansson 3ds-zlib citro2d citro3d libctru devkitARM 3dstools > /dev/null 2>&1"
if not errorlevel 1 goto build
"%BASH%" -lc "pacman -Sy --needed --noconfirm 3ds-dev 3ds-libtheora 3ds-libogg 3ds-curl 3ds-mbedtls 3ds-jansson 3ds-zlib"
if errorlevel 1 (
    echo The libraries could not be installed. Close other devkitPro windows, or run this file as administrator once.
    goto failed
)

:build
echo.
echo Building, a few minutes the first time...
if not defined MANIA3DS_VERSION set "MANIA3DS_VERSION=0.5.17-dev.local"
if exist "3ds\out\SonicMania.cia" del "3ds\out\SonicMania.cia"
"%BASH%" -lc "./build_3ds.sh --cia" > compile-cia.log 2>&1
if errorlevel 1 goto log
if not exist "3ds\out\SonicMania.cia" goto log
copy /y "3ds\out\SonicMania.cia" "%OUT%" >nul
if errorlevel 1 goto failed
echo.
echo DONE: %CD%\%OUT%
echo Copy it to the SD cards of both consoles and install it with FBI.
if not defined CI pause
exit /b 0

:log
echo.
echo The build failed. The errors, from compile-cia.log:
findstr /i /c:"error" /c:"undefined reference" /c:"No such file" /c:"not found" compile-cia.log

:failed
echo.
echo Nothing was built.
if not defined CI pause
exit /b 1
