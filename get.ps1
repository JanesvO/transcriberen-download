# Downloadt de nieuwste versie van Transcriberen en start de installer.
# Gebruik:  irm https://raw.githubusercontent.com/JanesvO/transcriberen-download/main/get.ps1 | iex
# Met opties voor de installer (bijv. -WithOllama):
#   & ([scriptblock]::Create((irm https://raw.githubusercontent.com/JanesvO/transcriberen-download/main/get.ps1))) -WithOllama
param([Parameter(ValueFromRemainingArguments = $true)][string[]]$InstallerArguments)

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$zipUrl = "https://github.com/JanesvO/transcriberen-download/releases/latest/download/Transcriberen.zip"
$workDir = Join-Path $env:TEMP ("transcriberen-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
$zipPath = Join-Path $workDir "Transcriberen.zip"

New-Item -ItemType Directory -Force -Path $workDir | Out-Null
try {
    Write-Host "Transcriberen downloaden..."
    $ProgressPreference = "SilentlyContinue"  # maakt Invoke-WebRequest in Windows PowerShell veel sneller
    Invoke-WebRequest -Uri $zipUrl -OutFile $zipPath -UseBasicParsing
    Expand-Archive -LiteralPath $zipPath -DestinationPath $workDir -Force
    $installer = Get-ChildItem -LiteralPath $workDir -Directory |
        ForEach-Object { Join-Path $_.FullName "scripts\install.ps1" } |
        Where-Object { Test-Path -LiteralPath $_ } |
        Select-Object -First 1
    if (-not $installer) { throw "install.ps1 niet gevonden in de download." }

    & powershell.exe -ExecutionPolicy Bypass -NoProfile -File $installer @InstallerArguments
    if ($LASTEXITCODE -ne 0) { throw "De installatie is mislukt (exitcode $LASTEXITCODE)." }
} finally {
    Remove-Item -LiteralPath $workDir -Recurse -Force -ErrorAction SilentlyContinue
}
