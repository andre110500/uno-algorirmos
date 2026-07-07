param(
    [Parameter(Mandatory = $true)]
    [string]$Nombre
)

$ErrorActionPreference = "Stop"

$root = Resolve-Path (Join-Path $PSScriptRoot "..")
$exerciseRoot = Join-Path $root "ejercicios"
$template = Join-Path $exerciseRoot "_plantilla"
$target = Join-Path $exerciseRoot $Nombre

if (Test-Path -LiteralPath $target) {
    Write-Host "Ya existe: ejercicios\$Nombre"
    exit 1
}

Copy-Item -LiteralPath $template -Destination $target -Recurse
Write-Host "Creado: ejercicios\$Nombre"
Write-Host "Edita consigna.txt, main.c, entrada.test y salida-esperada.txt."
