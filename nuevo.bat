@echo off
if "%~1"=="" (
    echo Uso: .\nuevo nombre-del-ejercicio
    echo Ejemplo: .\nuevo 002-promedio-notas
    exit /b 1
)
powershell.exe -ExecutionPolicy Bypass -File "%~dp0scripts\nuevo-ejercicio.ps1" %*
