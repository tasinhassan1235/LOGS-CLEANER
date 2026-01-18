@echo off
title PROFESSIONAL LOGS CLEANER v1.0
color 0B
mode con: cols=80 lines=27

:START
cls
echo ======================================================================
echo                SYSTEM LOGS AND TRACE CLEANER (STEALTH MODE)
echo ======================================================================
echo.
echo    [1] Quick Clean (Temp, Prefetch, Recent)
echo    [2] Deep Clean (Event Logs, DNS Cache, Thumbnail Cache)
echo    [3] Full System Wipe (Recommended)
echo    [4] Exit
echo.
echo ======================================================================
echo                          Developed by T4S1N
echo ======================================================================
echo.
set /p choice="Enter your choice (1-4): "

if %choice%==1 goto QUICK
if %choice%==2 goto DEEP
if %choice%==3 goto FULL
if %choice%==4 exit

:QUICK
cls
echo [!] Cleaning Temp, Prefetch, and Recent files...
del /q /f /s "%temp%\*.*" >nul 2>&1
del /q /f /s "C:\Windows\Temp\*.*" >nul 2>&1
del /q /f /s "C:\Windows\Prefetch\*.*" >nul 2>&1
del /q /f /s "%AppData%\Microsoft\Windows\Recent\*.*" >nul 2>&1
echo [+] Done!
echo.
echo Developed by T4S1N
pause
goto START

:DEEP
cls
echo [!] Clearing Windows Event Logs (This may take a moment)...
for /F "tokens=*" %%G in ('wevtutil.exe el') do (wevtutil.exe cl "%%G")
echo [!] Flushing DNS Cache...
ipconfig /flushdns >nul
echo [!] Cleaning Thumbnail Cache...
del /f /s /q /a %LocalAppData%\Microsoft\Windows\Explorer\thumbcache_*.db >nul 2>&1
echo [+] Deep Clean Complete!
echo.
echo Developed by T4S1N
pause
goto START

:FULL
cls
echo ======================================================================
echo               RUNNING FULL SYSTEM STEALTH CLEANUP...
echo ======================================================================
echo.
echo [*] Cleaning All Temp Files...
del /q /f /s "%temp%\*.*" >nul 2>&1
del /q /f /s "C:\Windows\Temp\*.*" >nul 2>&1

echo [*] Cleaning Prefetch Data...
del /q /f /s "C:\Windows\Prefetch\*.*" >nul 2>&1

echo [*] Clearing User Recent History...
del /q /f /s "%AppData%\Microsoft\Windows\Recent\*.*" >nul 2>&1

echo [*] Clearing All Windows Event Logs...
for /F "tokens=*" %%G in ('wevtutil.exe el') do (wevtutil.exe cl "%%G")

echo [*] Cleaning Windows Update Cache...
net stop wuauserv >nul 2>&1
rd /s /q %systemroot%\SoftwareDistribution\Download >nul 2>&1
net start wuauserv >nul 2>&1

echo [*] Flushing DNS and Network Traces...
ipconfig /flushdns >nul

echo.
echo ======================================================================
echo          CLEANING COMPLETE! YOUR PC IS NOW CLEANER AND DISCREET.
echo                          Developed by T4S1N
echo ======================================================================
pause
goto START
