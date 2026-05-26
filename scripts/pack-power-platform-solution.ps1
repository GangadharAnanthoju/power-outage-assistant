param(
    [string]$SourceFolder = "power-platform/unpacked",
    [string]$ZipFile = "power-platform/solution/OutageAssistant_repacked_unmanaged.zip",
    [string]$PackageType = "Unmanaged"
)

$ErrorActionPreference = "Stop"

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$sourcePath = Join-Path $repoRoot $SourceFolder
$zipPath = Join-Path $repoRoot $ZipFile
$localPac = Join-Path $repoRoot ".tools/pac/tools/pac.exe"

if (-not (Test-Path -LiteralPath $sourcePath)) {
    throw "Solution source folder not found: $sourcePath"
}

if (-not (Test-Path -LiteralPath $localPac)) {
    throw "Local PAC executable not found: $localPac. Run scripts/unpack-power-platform-solution.ps1 first or install Power Platform Tools."
}

$zipFolder = Split-Path -Parent $zipPath
New-Item -ItemType Directory -Force -Path $zipFolder | Out-Null

& $localPac solution pack `
    --folder $sourcePath `
    --zipfile $zipPath `
    --packagetype $PackageType
