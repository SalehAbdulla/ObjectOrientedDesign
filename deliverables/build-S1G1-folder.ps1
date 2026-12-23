# Assembles deliverables\S1G1 from the repository.
#
# The copies inside S1G1 are build output, so they are git-ignored; this script (and the
# report, the EA projects, the C# solution, the screenshots and the evidence, which are all
# tracked where they live) is the single source. Run it after changing any of them, and
# again after adding the demo video, then run make-S1G1-zip.ps1.
#
#   powershell -ExecutionPolicy Bypass -File .\build-S1G1-folder.ps1

$ErrorActionPreference = 'Stop'

$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$repo = Split-Path -Parent $here
$out  = Join-Path $here 'S1G1'

function Copy-Fresh([string]$source, [string]$destination) {
    if (-not (Test-Path -LiteralPath $source)) { throw "Missing source: $source" }
    if (Test-Path -LiteralPath $destination) { Remove-Item -LiteralPath $destination -Recurse -Force }
    Copy-Item -LiteralPath $source -Destination $destination -Recurse -Force
}

# 01 Project Report -----------------------------------------------------------
$r1 = Join-Path $out '01 Project Report'
New-Item -ItemType Directory -Force -Path $r1 | Out-Null
Copy-Item -LiteralPath (Join-Path $repo 'docs\report\word\SCAIS project report (IT7006 OOD).docx') `
          -Destination (Join-Path $r1 'SCAIS Project Report.docx') -Force
$shots = Join-Path $r1 'Screenshots'
New-Item -ItemType Directory -Force -Path $shots | Out-Null
Copy-Item -Path (Join-Path $repo 'docs\video\screenshots\*.png') -Destination $shots -Force
if (-not (Test-Path (Join-Path $r1 'Test Evidence.md'))) { throw 'Test Evidence.md is missing from 01 Project Report' }

# 02 EA Project File ----------------------------------------------------------
$r2 = Join-Path $out '02 EA Project File'
New-Item -ItemType Directory -Force -Path $r2 | Out-Null
Copy-Item -LiteralPath (Join-Path $repo 'ea\SCAIS.EAP'), (Join-Path $repo 'ea\useCase.EAP'), `
          (Join-Path $repo 'ea\sequenceDiagrams.EAP') -Destination $r2 -Force
$imp = Join-Path $r2 'EA import'
New-Item -ItemType Directory -Force -Path $imp | Out-Null
Copy-Item -Path (Join-Path $repo 'ea\import\*.xml') -Destination $imp -Force
$png = Join-Path $r2 'Diagrams (PNG)'
New-Item -ItemType Directory -Force -Path $png | Out-Null
Copy-Item -Path (Join-Path $repo 'ea\diagrams\*.png') -Destination $png -Force

# 03 C# Project ---------------------------------------------------------------
$r3 = Join-Path $out '03 C# Project\SCAIS'
Copy-Fresh (Join-Path $repo 'src\SCAIS') $r3
foreach ($junk in 'SCAIS\bin', 'SCAIS\obj', 'SCAIS\.vs') {
    Remove-Item -LiteralPath (Join-Path $r3 $junk) -Recurse -Force -ErrorAction SilentlyContinue
}

# 04 Demo Video ---------------------------------------------------------------
# The slides and the script travel with the video, so whoever records can open them from
# this folder. The deck is the docs/video deck with the diagram paths made local; the
# screenshots and the four diagrams it shows are copied next to it.
$r4 = Join-Path $out '04 Demo Video'
New-Item -ItemType Directory -Force -Path $r4 | Out-Null
Copy-Item -LiteralPath (Join-Path $repo 'docs\video\Script.md')   -Destination (Join-Path $r4 'Script.md')   -Force
Copy-Item -LiteralPath (Join-Path $repo 'docs\video\Script.html') -Destination (Join-Path $r4 'Script.html') -Force
$slidesHtml = Get-Content -LiteralPath (Join-Path $repo 'docs\video\slides.html') -Raw -Encoding UTF8
$slidesHtml = $slidesHtml.Replace('src="../../ea/diagrams/', 'src="diagrams/')
[System.IO.File]::WriteAllText((Join-Path $r4 'slides.html'), $slidesHtml, (New-Object System.Text.UTF8Encoding($false)))
$vShots = Join-Path $r4 'screenshots'
New-Item -ItemType Directory -Force -Path $vShots | Out-Null
Copy-Item -Path (Join-Path $repo 'docs\video\screenshots\*.png') -Destination $vShots -Force
$vDiag = Join-Path $r4 'diagrams'
New-Item -ItemType Directory -Force -Path $vDiag | Out-Null
foreach ($d in '01 Use Case Diagram.png', '03 Class Diagram - Domain Model.png',
               '04 Class Diagram - Services Interfaces Data Layer.png', '06 ERD - SCAIS Database.png') {
    Copy-Item -LiteralPath (Join-Path $repo ('ea\diagrams\' + $d)) -Destination $vDiag -Force
}

# Work distribution plan ------------------------------------------------------
Copy-Item -LiteralPath (Join-Path $repo 'docs\05-work-distribution.md') `
          -Destination (Join-Path $out 'Work Distribution Plan.md') -Force

Write-Host 'S1G1 assembled:'
Write-Host ('  report + screenshots : ' + (Get-ChildItem $shots -Filter *.png).Count + ' screenshots')
Write-Host ('  EA project files     : ' + (Get-ChildItem $r2 -File).Count + ' projects, ' + (Get-ChildItem $imp).Count + ' import files, ' + (Get-ChildItem $png).Count + ' diagrams')
Write-Host ('  C# project           : ' + (Get-ChildItem -Recurse -File $r3 | Measure-Object).Count + ' files')
Write-Host ('  mdf inside project   : ' + (Test-Path (Join-Path $r3 'SCAIS\Database\SCAIS.mdf')))
Write-Host ('  video folder         : slides.html, Script.md, Script.html, ' + (Get-ChildItem $vShots -Filter *.png).Count + ' screenshots, ' + (Get-ChildItem $vDiag -Filter *.png).Count + ' diagrams')
$video = Get-ChildItem -Path $r4 -File | Where-Object { $_.Extension -in '.mp4', '.mov', '.mkv', '.webm', '.avi' }
Write-Host ('  demo video           : ' + $(if ($video) { $video[0].Name } else { 'not recorded yet' }))