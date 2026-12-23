@echo off
title GTA VI Crash Fix 0x887A0006 - Zycode Corp
color 0B
echo ========================================================================
echo   GTA VI - Crash Fix (0x887A0006 / DXGI_ERROR_DEVICE_HUNG)
echo   Created by Zycode Corp  ^|  Compatible with AURA, VODKA ^& any launcher
echo ========================================================================
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo [!] Administrator privileges required.
    echo     Right-click this file and choose "Run as administrator".
    echo.
    echo [!] Se requieren permisos de administrador.
    echo     Haz clic derecho en este archivo y elige "Ejecutar como administrador".
    echo.
    pause
    exit /b 1
)

echo [1/2] Increasing Windows GPU TDR timeout (TdrDelay / TdrDdiDelay = 10s)...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v TdrDelay /t REG_DWORD /d 10 /f
if errorlevel 1 (
    echo [ERROR] Failed to write TdrDelay.
    pause
    exit /b 1
)
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v TdrDdiDelay /t REG_DWORD /d 10 /f
if errorlevel 1 (
    echo [ERROR] Failed to write TdrDdiDelay.
    pause
    exit /b 1
)
echo [OK] TdrDelay and TdrDdiDelay set to 10 seconds (universal for AURA, VODKA, etc.).
echo.

echo [2/2] Checking for AURA engine (optional NVIDIA 1024 MiB shader heap fix)...
if exist "%~dp0engine\aura.exe" (
    echo     AURA detected! Applying aura.exe nvprofile...
    "%~dp0engine\aura.exe" nvprofile 2>nul
    if errorlevel 3 (
        echo     [INFO] Non-NVIDIA GPU detected - skipped shader heap step.
    ) else if errorlevel 1 (
        echo     [WARN] Could not apply aura.exe nvprofile automatically.
    ) else (
        echo     [OK] NVIDIA shader heap set to 1024 MiB via aura.exe.
    )
) else (
    echo     [INFO] Not placed inside an AURA folder - skipping optional aura.exe step.
    echo            The universal Windows TDR fix (step 1) is already applied!
)

echo.
echo ========================================================================
echo   DONE! / LISTO!
echo   Please RESTART YOUR PC once so Windows applies TdrDelay = 10s.
echo   Reinicia tu PC una vez para que Windows aplique el cambio.
echo ========================================================================
pause
