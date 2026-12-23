@echo off
title Revert GTA VI Crash Fix 0x887A0006 - Zycode Corp
color 0E
echo ========================================================================
echo   Revert GTA VI Crash Fix (Restore default Windows TDR timeout)
echo   Created by Zycode Corp
echo ========================================================================
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo [!] Please right-click and choose "Run as administrator".
    pause
    exit /b 1
)

reg delete "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v TdrDelay /f >nul 2>&1
reg delete "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v TdrDdiDelay /f >nul 2>&1

echo [OK] TdrDelay and TdrDdiDelay removed (restored Windows default 2s timeout).
echo Please RESTART YOUR PC once to apply the change.
pause
