param(
    [switch]$Interactive
)

$ErrorActionPreference = "Stop"

$installerUrl = "https://aka.ms/powerapps-cli-1.0.msi"
$installerPath = Join-Path $env:TEMP "powerapps-cli-1.0.msi"

Write-Host "Downloading Microsoft Power Platform CLI MSI..."
Invoke-WebRequest -Uri $installerUrl -OutFile $installerPath

if ($Interactive) {
    Write-Host "Starting interactive installer..."
    Start-Process -FilePath "msiexec.exe" -ArgumentList "/i `"$installerPath`"" -Wait
}
else {
    Write-Host "Starting silent installer..."
    Start-Process -FilePath "msiexec.exe" -ArgumentList "/i `"$installerPath`" /quiet /norestart" -Wait
}

Write-Host "Refreshing PATH for this PowerShell session..."
$machinePath = [Environment]::GetEnvironmentVariable("Path", "Machine")
$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
$env:Path = "$machinePath;$userPath"

Write-Host "Checking pac CLI..."
$pacCommand = Get-Command pac -ErrorAction SilentlyContinue

if (-not $pacCommand) {
    Write-Host "pac was installed, but it is not available in this terminal yet."
    Write-Host "Close and reopen PowerShell or VS Code terminal, then run: pac --version"
    exit 0
}

pac --version

Write-Host "Updating Power Platform CLI to latest available version..."
pac install latest

Write-Host "Power Platform CLI installation complete."
