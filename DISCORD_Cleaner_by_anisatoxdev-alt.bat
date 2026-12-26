@echo off
setlocal EnableExtensions EnableDelayedExpansion
title DISCORD CLEANER - CLEANUP ^| by anisatoxdev-alt
color 0B
mode con: cols=76 lines=28 >nul 2>&1

set "APPDATA_DISCORD=%APPDATA%\discord"
set "LOCAL_DISCORD=%LOCALAPPDATA%\Discord"

echo.
echo  ============================================================================
echo.
echo       DISCORD CLEANER  ^|  CLEANUP UTILITY
echo       by anisatoxdev-alt
echo.
echo       Repair reset for corrupted Discord desktop data
echo.
echo  ============================================================================
echo.
echo  [1/4] Closing Discord processes...
taskkill /F /IM Discord.exe >nul 2>&1
taskkill /F /IM DiscordPTB.exe >nul 2>&1
taskkill /F /IM DiscordCanary.exe >nul 2>&1
taskkill /F /IM Update.exe >nul 2>&1
timeout /t 3 /nobreak >nul

echo  [2/4] Clearing Discord user data...
if exist "%APPDATA_DISCORD%" (
    rmdir /S /Q "%APPDATA_DISCORD%" >nul 2>&1
    if exist "%APPDATA_DISCORD%" (
        echo       [!] Could not remove all Roaming data. Some files may be locked.
    ) else (
        echo       [+] Roaming data cleared.
    )
) else (
    echo       [-] Roaming data folder not found.
)

echo.
echo  [3/4] Clearing local cache and temporary data...
for %%D in (
    "Cache"
    "Code Cache"
    "GPUCache"
    "DawnCache"
    "DawnGraphiteCache"
    "GrShaderCache"
    "Local Storage"
    "Session Storage"
    "IndexedDB"
    "databases"
    "blob_storage"
    "Service Worker"
    "Crashpad"
    "logs"
    "temp"
) do (
    if exist "%LOCAL_DISCORD%\%%~D" (
        rmdir /S /Q "%LOCAL_DISCORD%\%%~D" >nul 2>&1
        if exist "%LOCAL_DISCORD%\%%~D" (
            echo       [!] Could not clear %%~D
        ) else (
            echo       [+] Cleared %%~D
        )
    )
)

echo.
echo  [4/4] Cleanup finished.
echo.
echo  ============================================================================
echo       RESULT
echo  ============================================================================
echo       Discord user data and local caches have been reset.
echo       Your Discord app installation was kept.
echo.
echo       Starting Discord...
echo  ============================================================================
echo.

if exist "%LOCAL_DISCORD%\Update.exe" (
    start "" "%LOCAL_DISCORD%\Update.exe" --processStart Discord.exe
) else (
    echo       [!] Discord launcher was not found. Open Discord manually.
    timeout /t 3 /nobreak >nul
)

endlocal
exit
