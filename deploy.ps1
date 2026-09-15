# Deploy www.vinitjhala.com
# Usage:  .\deploy.ps1 "What changed"
# Commits everything in this folder, pushes to GitHub main, and Vercel deploys
# automatically. Then waits until the live site serves the new index.html.

param([string]$Message = "Update site")

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

git add -A
$staged = git diff --cached --name-only
if (-not $staged) { Write-Host "Nothing to deploy - working tree is clean."; exit 0 }

git commit -m $Message
git push origin main

Write-Host "Pushed. Waiting for Vercel to publish..."
$localHash = (Get-FileHash -Algorithm MD5 -InputStream ([IO.MemoryStream]::new([IO.File]::ReadAllBytes("index.html")))).Hash
for ($i = 0; $i -lt 30; $i++) {
    Start-Sleep -Seconds 10
    try {
        $live = Invoke-WebRequest -Uri "https://www.vinitjhala.com/?nocache=$(Get-Random)" -UseBasicParsing -Headers @{ "Cache-Control" = "no-cache" }
        $bytes = [Text.Encoding]::UTF8.GetBytes($live.Content)
        $liveHash = (Get-FileHash -Algorithm MD5 -InputStream ([IO.MemoryStream]::new($bytes))).Hash
        if ($liveHash -eq $localHash) { Write-Host "Live: https://www.vinitjhala.com now serves this version."; exit 0 }
    } catch { }
    Write-Host "  not live yet ($(($i+1)*10)s)"
}
Write-Host "Pushed, but the live copy still differs after 5 minutes. Check https://vercel.com/vinit-jhala-s-projects/vinitjhala"
exit 1
