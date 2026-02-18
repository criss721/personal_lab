@echo off
setlocal enabledelayedexpansion

:: ============================================
:: RAR Password Tester - Uses UnRAR CLI
:: ============================================

set "RAR_FILE=%~dp0target_file.rar"
set "PASS_LIST=%~dp0passwordlist.txt"

:: UnRAR.exe is the silent CLI tool - no GUI popups
set "UNRAR=C:\Program Files\WinRAR\UnRAR.exe"

echo.
echo =============================================
echo  RAR Password Tester (Silent Mode)
echo =============================================
echo  RAR File  : %RAR_FILE%
echo  Pass List : %PASS_LIST%
echo =============================================
echo.

if not exist "%RAR_FILE%" (
    echo [ERROR] RAR file not found: %RAR_FILE%
    pause & exit /b
)

if not exist "%PASS_LIST%" (
    echo [ERROR] Password list not found: %PASS_LIST%
    pause & exit /b
)

if not exist "%UNRAR%" (
    echo [ERROR] UnRAR.exe not found at: %UNRAR%
    echo Try: C:\Program Files ^(x86^)\WinRAR\UnRAR.exe
    pause & exit /b
)

set "FOUND=0"
set "COUNT=0"

for /f "usebackq delims=" %%P in ("%PASS_LIST%") do (
    set /a COUNT+=1
    echo [!COUNT!] Trying: %%P

    :: t = test, -p = password, -idp = disable percentage, -y = yes to all
    "%UNRAR%" t -p"%%P" -idp -y "%RAR_FILE%" >nul 2>&1

    if !errorlevel! == 0 (
        echo.
        echo =============================================
        echo  [SUCCESS] Password FOUND: %%P
        echo =============================================
        set "FOUND=1"
        goto :done
    )
)

:done
if "!FOUND!" == "0" (
    echo.
    echo [FAILED] No matching password found in the list.
)

echo  Total passwords tried: !COUNT!
echo.
pause
