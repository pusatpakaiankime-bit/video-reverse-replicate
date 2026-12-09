param(
    [Parameter(Mandatory=$true)]
    [string]$VideoPath,

    [Parameter(Mandatory=$true)]
    [string]$OutDir,

    [double]$SceneThreshold = 0.12,

    [int]$Fps = 4
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $VideoPath)) {
    Write-Error "Video file not found: $VideoPath"
    exit 1
}

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

Write-Output "=== 1. FFPROBE METADATA ==="
$probeJson = ffprobe -v quiet -print_format json -show_format -show_streams $VideoPath
$probeJson | Set-Content -Path (Join-Path $OutDir "metadata.json") -Encoding UTF8
Write-Output $probeJson

Write-Output ""
Write-Output "=== 2. SCENE HARD-CUT TIMESTAMPS (threshold=$SceneThreshold) ==="
$ErrorActionPreference = "Continue"
$rawFfmpegOut = & ffmpeg -hide_banner -i $VideoPath -vf "select='gt(scene,$SceneThreshold)',showinfo" -f null - 2>&1
$ErrorActionPreference = "Stop"
$sceneLines = $rawFfmpegOut | Out-String -Stream | Select-String "pts_time"
$cuts = @()
foreach ($line in $sceneLines) {
    if ($line.Line -match "pts_time:([0-9\.]+)") {
        $cuts += [double]$Matches[1]
    }
}
$cutsText = ($cuts | ForEach-Object { "{0:F3}s" -f $_ }) -join ", "
if ($cuts.Count -gt 0) {
    Write-Output "Detected cuts ($($cuts.Count)): 0.000s (start), $cutsText"
} else {
    Write-Output "Detected cuts (0): 0.000s (start, single continuous shot)"
}
$cuts | Set-Content -Path (Join-Path $OutDir "cuts.txt") -Encoding UTF8

Write-Output ""
Write-Output "=== 3. EXTRACTING ${Fps}FPS CONTACT SHEETS (6x7 tiles = 42 frames/sheet) ==="
$sheetPattern = Join-Path $OutDir "sheet_%02d.jpg"
$ErrorActionPreference = "Continue"
& ffmpeg -hide_banner -y -loglevel error -i $VideoPath -vf "fps=$Fps,scale=240:426:force_original_aspect_ratio=decrease,pad=240:426:(ow-iw)/2:(oh-ih)/2,tile=6x7" $sheetPattern
$ErrorActionPreference = "Stop"

$sheets = Get-ChildItem -Path $OutDir -Filter "sheet_*.jpg" | Sort-Object Name
foreach ($s in $sheets) {
    Write-Output "Generated contact sheet: $($s.FullName)"
}
