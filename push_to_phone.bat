@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

echo ============================================================
echo   STOMO OS - PUSH UNIFIED BUILD SCRIPT TO PHONE
echo ============================================================

set "ADB_CMD=adb"
where adb >nul 2>&1
if errorlevel 1 (
    for %%z in ("*plat*form-tools*.zip") do (
        if exist "%%~fz" (
            echo [*] Extracting adb.exe from %%~nxz...
            set "PT_TEMP=%TEMP%\stomo_adb_temp"
            if not exist "!PT_TEMP!" mkdir "!PT_TEMP!"
            powershell -NoProfile -ExecutionPolicy Bypass -Command "Add-Type -AssemblyName System.IO.Compression.FileSystem; $z=[System.IO.Compression.ZipFile]::OpenRead('%%~fz'); foreach($e in $z.Entries){ if($e.Name -in @('adb.exe','AdbWinApi.dll','AdbWinUsbApi.dll','libwinpthread-1.dll')){ [System.IO.Compression.ZipFileExtensions]::ExtractToFile($e, (Join-Path '!PT_TEMP!' $e.Name), $true) } }; $z.Dispose()"
            if exist "!PT_TEMP!\adb.exe" set "ADB_CMD=!PT_TEMP!\adb.exe"
        )
    )
)

"!ADB_CMD!" version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] adb not found in PATH and could not extract from *plat*form-tools*.zip.
    pause
    exit /b 1
)

echo [*] Pushing unified build_stomo.sh to /sdcard/Movies/build_stomo.sh...
"!ADB_CMD!" push "%~dp0build_stomo.sh" /sdcard/Movies/build_stomo.sh
if errorlevel 1 (
    echo [ERROR] Failed to push via adb. Make sure USB debugging is enabled and authorized.
    pause
    exit /b 1
)

echo [OK] Unified build_stomo.sh pushed successfully!
echo.
echo Make sure these files are also in /sdcard/Movies/ (or /sdcard/Documents/):
echo   - #STOMO_BASE_*.zip
echo   - #STOMO_DEVICES_*.zip
echo   - plataform-tools-latest-windows.zip
echo   - stock/ folder (with super.img_sparsechunk.* and vbmeta.img)
echo.
echo Now open Termux on your phone and run:
echo   su
echo   bash /sdcard/Movies/build_stomo.sh
echo.
pause
