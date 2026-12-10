@echo off
chcp 65001 >nul
title Fix error 0xc0e90002 - Smart App Control

:: Pedir permisos de Administrador automaticamente
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Solicitando permisos de Administrador...
    powershell -NoProfile -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo Desactivando Control inteligente de aplicaciones (Smart App Control)...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\CI\Policy" /v VerifiedAndReputablePolicyState /t REG_DWORD /d 0 /f >nul 2>&1

if %errorlevel% equ 0 (
    echo.
    echo [OK] Smart App Control desactivado correctamente.
    echo Es necesario reiniciar la PC para aplicar el cambio.
    echo.
    choice /c SN /m "Queres reiniciar la PC ahora?"
    if errorlevel 2 goto :fin
    if errorlevel 1 shutdown /r /t 3
) else (
    echo.
    echo [AVISO] No se pudo cambiar por registro. Abriendo configuracion de Windows...
    echo Cambialo manualmente a "Desactivado" y reinicia la PC.
    start "" "windowsdefender://appbrowser"
)

:fin
pause