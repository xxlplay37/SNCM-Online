@echo off
rem The dedicated server for Sonic Mania 3DS netplay, on this PC. Close the window to stop it.
setlocal
cd /d "%~dp0"
title Sonic Mania 3DS - dedicated server
set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY where python >nul 2>nul && set "PY=python"
if not defined PY (
    echo Python 3 is needed: https://www.python.org/downloads/  ^(tick "Add python.exe to PATH"^)
    pause
    exit /b 1
)
echo On both consoles: ONLINE, PLAY ONLINE, DEDICATED SERVER, and this PC's address:
ipconfig | findstr /i "IPv4"
echo That one is for consoles in this home. From elsewhere, players need this PC's public address and its router must send
echo UDP port 35018 here; a small rented server needs neither.
echo.
%PY% server.py %*
pause
