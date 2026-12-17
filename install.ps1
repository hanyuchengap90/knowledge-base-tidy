# Install the skill only; never runs a knowledge-base cleanup.
$ErrorActionPreference = "Stop"
$src = Join-Path $PSScriptRoot "knowledge-base-tidy"
if (!(Test-Path (Join-Path $src "SKILL.md") -PathType Leaf)) {
    throw "Missing SKILL.md"
}
if ([string]::IsNullOrWhiteSpace($env:USERPROFILE)) { throw "USERPROFILE must be set" }
$root = Join-Path $env:USERPROFILE ".agents\skills"
$backupRoot = Join-Path $env:USERPROFILE ".agents\skill-backups"
$dst = Join-Path $root "knowledge-base-tidy"
$id = [guid]::NewGuid().ToString("N")
$staging = Join-Path $root ".knowledge-base-tidy-install-$id"
$backup = $null
New-Item -ItemType Directory -Force -Path $root | Out-Null
try {
    Copy-Item -LiteralPath $src -Destination $staging -Recurse
    if (Test-Path -LiteralPath $dst) {
        New-Item -ItemType Directory -Force -Path $backupRoot | Out-Null
        $backup = Join-Path $backupRoot ("knowledge-base-tidy-" + (Get-Date -Format "yyyyMMdd-HHmmss") + "-$id")
        Move-Item -LiteralPath $dst -Destination $backup
    }
    try {
        Move-Item -LiteralPath $staging -Destination $dst
    } catch {
        if ($backup -and !(Test-Path -LiteralPath $dst)) {
            Move-Item -LiteralPath $backup -Destination $dst
        }
        throw
    }
} finally {
    if (Test-Path -LiteralPath $staging) { Remove-Item -LiteralPath $staging -Recurse -Force }
}
Write-Host "Installed to $dst"
if ($backup) { Write-Host "Previous version backed up to $backup" }
Write-Host 'Use $knowledge-base-tidy in Codex. Restart Codex if it does not appear.'
