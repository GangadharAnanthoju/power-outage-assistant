param(
    [string]$ZipFile = "power-platform/solution/OutageAssistant_1_0_0_0.zip",
    [string]$OutputFolder = "power-platform/unpacked",
    [string]$PackageType = "Unmanaged"
)

$ErrorActionPreference = "Stop"

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$zipPath = Join-Path $repoRoot $ZipFile
$outputPath = Join-Path $repoRoot $OutputFolder
$localPac = Join-Path $repoRoot ".tools/pac/tools/pac.exe"

if (-not (Test-Path -LiteralPath $zipPath)) {
    throw "Solution ZIP not found: $zipPath"
}

if (-not (Test-Path -LiteralPath $localPac)) {
    $extensionRoot = Join-Path $env:USERPROFILE ".vscode/extensions"
    $pacPackage = Get-ChildItem -Path $extensionRoot -Recurse -Filter "microsoft.powerapps.cli.*.nupkg" -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -notlike "*.tool.*" } |
        Sort-Object LastWriteTime -Descending |
        Select-Object -First 1

    if (-not $pacPackage) {
        throw "PAC package not found. Install the Power Platform Tools VS Code extension first."
    }

    $pacExtractFolder = Join-Path $repoRoot ".tools/pac"
    New-Item -ItemType Directory -Force -Path $pacExtractFolder | Out-Null
    Expand-Archive -LiteralPath $pacPackage.FullName -DestinationPath $pacExtractFolder -Force
}

New-Item -ItemType Directory -Force -Path $outputPath | Out-Null

& $localPac solution unpack `
    --zipfile $zipPath `
    --folder $outputPath `
    --packagetype $PackageType

