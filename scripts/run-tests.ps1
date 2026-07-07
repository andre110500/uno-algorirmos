param(
    [string]$Exercise = ""
)

$ErrorActionPreference = "Stop"

$root = Resolve-Path (Join-Path $PSScriptRoot "..")
$exerciseRoot = Join-Path $root "ejercicios"
$buildRoot = Join-Path $root "build"
$gcc = "C:\msys64\ucrt64\bin\gcc.exe"

New-Item -ItemType Directory -Force -Path $buildRoot | Out-Null

function Normalize-Text([string]$text) {
    return ($text -replace "`r`n", "`n").TrimEnd()
}

$folders = Get-ChildItem -LiteralPath $exerciseRoot -Directory |
    Where-Object { $_.Name -ne "_plantilla" }

if ($Exercise -ne "") {
    $folders = $folders | Where-Object { $_.Name -eq $Exercise }
}

if (-not $folders) {
    Write-Host "No encontre ejercicios para probar."
    exit 1
}

$failed = 0

foreach ($folder in $folders) {
    $main = Join-Path $folder.FullName "main.c"
    $input = Join-Path $folder.FullName "entrada.test"
    $expected = Join-Path $folder.FullName "salida-esperada.txt"
    $exe = Join-Path $buildRoot ($folder.Name + ".exe")

    Write-Host ""
    Write-Host "== $($folder.Name) =="

    if (-not (Test-Path -LiteralPath $main)) {
        Write-Host "FALTA main.c"
        $failed++
        continue
    }

    if (-not (Test-Path -LiteralPath $input)) {
        Write-Host "FALTA entrada.test"
        $failed++
        continue
    }

    if (-not (Test-Path -LiteralPath $expected)) {
        Write-Host "FALTA salida-esperada.txt"
        $failed++
        continue
    }

    $env:PATH = "C:\msys64\ucrt64\bin;C:\msys64\usr\bin;$env:PATH"
    $compileOutput = & $gcc -g -Wall -Wextra $main -o $exe 2>&1

    if ($LASTEXITCODE -ne 0) {
        Write-Host "NO COMPILA"
        $compileOutput | ForEach-Object { Write-Host $_ }
        $failed++
        continue
    }

    $testInput = Get-Content -LiteralPath $input -Raw
    $actualLines = $testInput | & $exe 2>&1
    $actual = Normalize-Text ($actualLines -join [Environment]::NewLine)
    $expectedText = Normalize-Text (Get-Content -LiteralPath $expected -Raw)

    if ($LASTEXITCODE -ne 0) {
        Write-Host "EL PROGRAMA TERMINO CON ERROR"
        Write-Host $actual
        $failed++
        continue
    }

    if ($actual -eq $expectedText) {
        Write-Host "OK"
    } else {
        Write-Host "FALLO: la salida no coincide"
        Write-Host ""
        Write-Host "Salida obtenida:"
        Write-Host $actual
        Write-Host ""
        Write-Host "Salida esperada:"
        Write-Host $expectedText
        $failed++
    }
}

Write-Host ""

if ($failed -eq 0) {
    Write-Host "Todas las pruebas pasaron."
    exit 0
}

Write-Host "Pruebas con error: $failed"
exit 1
