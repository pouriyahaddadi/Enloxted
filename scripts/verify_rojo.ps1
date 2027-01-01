$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$expectedRojoVersion = "7.7.1"
$repoRoot = Split-Path -Parent $PSScriptRoot
$projectFile = Join-Path $repoRoot "default.project.json"

if (-not (Test-Path $projectFile)) {
    throw "default.project.json was not found. Run this script from a repository checkout."
}

if (-not (Get-Command rokit -ErrorAction SilentlyContinue)) {
    throw "Rokit is not installed or not on PATH. Install Rokit first, then reopen PowerShell."
}

Push-Location $repoRoot
try {
    Write-Host "Installing the repository-pinned tools..."
    & rokit install
    if ($LASTEXITCODE -ne 0) {
        throw "rokit install failed with exit code $LASTEXITCODE."
    }

    $versionOutput = (& rojo --version | Out-String).Trim()
    if ($LASTEXITCODE -ne 0) {
        throw "Could not run Rojo. Check the Rokit installation."
    }
    Write-Host "Detected Rojo: $versionOutput"

    if ($versionOutput -notmatch [regex]::Escape($expectedRojoVersion)) {
        throw "Expected Rojo $expectedRojoVersion. Detected: $versionOutput"
    }

    $outputFile = Join-Path ([System.IO.Path]::GetTempPath()) ("Enloxted-verify-" + [guid]::NewGuid().ToString("N") + ".rbxlx")
    try {
        Write-Host "Building the Rojo project..."
        & rojo build default.project.json -o $outputFile
        if ($LASTEXITCODE -ne 0) {
            throw "Rojo build failed with exit code $LASTEXITCODE."
        }
        if (-not (Test-Path $outputFile) -or (Get-Item $outputFile).Length -le 0) {
            throw "Rojo did not produce a non-empty place file."
        }
        Write-Host "PASS: Rojo build succeeded. Temporary output: $outputFile"
    }
    finally {
        if (Test-Path $outputFile) {
            Remove-Item $outputFile -Force
            Write-Host "Temporary build output removed."
        }
    }
}
finally {
    Pop-Location
}
