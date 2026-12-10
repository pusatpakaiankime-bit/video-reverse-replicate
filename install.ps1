# One-Click Installer for video-reverse-replicate Skill (Windows PowerShell)
$ErrorActionPreference = "Stop"

$SourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$TargetDir = Join-Path $HOME ".gemini\config\skills\video-reverse-replicate"

Write-Host "Installing 'video-reverse-replicate' skill to: $TargetDir" -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path "$TargetDir\scripts", "$TargetDir\references", "$TargetDir\resources" | Out-Null

Copy-Item (Join-Path $SourceDir "SKILL.md") (Join-Path $TargetDir "SKILL.md") -Force
Copy-Item (Join-Path $SourceDir "scripts\*") (Join-Path $TargetDir "scripts\") -Recurse -Force
Copy-Item (Join-Path $SourceDir "references\*") (Join-Path $TargetDir "references\") -Recurse -Force
if (Test-Path (Join-Path $SourceDir "resources")) {
    Copy-Item (Join-Path $SourceDir "resources\*") (Join-Path $TargetDir "resources\") -Recurse -Force
}

if (Get-Command ffmpeg -ErrorAction SilentlyContinue) {
    Write-Host "[OK] ffmpeg detected on PATH." -ForegroundColor Green
} else {
    Write-Host "[WARN] ffmpeg not found on PATH. Install via: winget install Gyan.FFmpeg" -ForegroundColor Yellow
}

Write-Host "[SUCCESS] Skill 'video-reverse-replicate' installed! Open a new Antigravity chat and type /video-reverse-replicate" -ForegroundColor Green
