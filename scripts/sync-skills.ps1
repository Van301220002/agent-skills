param(
    [string]$Source = "skills",
    [string]$Target = ".agents/skills"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if (-not (Test-Path $Source)) {
    throw "Source path not found: $Source"
}

if (-not (Test-Path $Target)) {
    New-Item -ItemType Directory -Path $Target | Out-Null
}

# Remove old mirrored skill folders then copy fresh snapshot.
Get-ChildItem -Path $Target -Directory -ErrorAction SilentlyContinue | ForEach-Object {
    Remove-Item -Path $_.FullName -Recurse -Force
}

Get-ChildItem -Path $Source -Directory | ForEach-Object {
    $dest = Join-Path $Target $_.Name
    Copy-Item -Path $_.FullName -Destination $dest -Recurse -Force
}

Write-Host "Synced skills from '$Source' to '$Target'."
