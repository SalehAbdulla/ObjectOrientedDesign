# Builds deliverables\S1G1.zip from the deliverables\S1G1 folder.
#
# Run it after the demo video has been saved to S1G1\04 Demo Video\S1G1-demo-video.mp4.
# The zip contains the four items the brief asks for: the Project Report, the EA project
# file, the C# project, and the demo video.
#
#   powershell -ExecutionPolicy Bypass -File .\make-S1G1-zip.ps1

$ErrorActionPreference = 'Stop'

$here   = Split-Path -Parent $MyInvocation.MyCommand.Path
$folder = Join-Path $here 'S1G1'
$zip    = Join-Path $here 'S1G1.zip'

if (-not (Test-Path -LiteralPath $folder)) {
    throw "The folder $folder does not exist."
}

# 1. The four required items, checked before zipping so a missing piece is caught here.
$required = @(
    '01 Project Report',
    '02 EA Project File',
    '03 C# Project',
    '04 Demo Video'
)

foreach ($item in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $folder $item))) {
        throw "Missing the required item: $item"
    }
}

$video = Get-ChildItem -LiteralPath (Join-Path $folder '04 Demo Video') -File -ErrorAction SilentlyContinue |
         Where-Object { $_.Extension -in '.mp4', '.mov', '.mkv', '.avi', '.webm' }

if (-not $video) {
    Write-Host ''
    Write-Host 'WARNING: no video file is in "04 Demo Video" yet.'
    Write-Host '         Record the video, save it as S1G1-demo-video.mp4 in that folder,'
    Write-Host '         then run this script again so the zip contains it.'
    Write-Host ''
}

# 2. Zip the contents of S1G1 so the archive has S1G1\... at its root.
if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip -Force }

Add-Type -AssemblyName System.IO.Compression.FileSystem

[System.IO.Compression.ZipFile]::CreateFromDirectory(
    $folder,
    $zip,
    [System.IO.Compression.CompressionLevel]::Optimal,
    $true)

$size = [math]::Round((Get-Item -LiteralPath $zip).Length / 1MB, 1)
Write-Host "Created $zip ($size MB)."

if (-not $video) {
    Write-Host 'Remember: the zip above does NOT contain the video yet.'
}