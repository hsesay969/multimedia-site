$ErrorActionPreference = "Stop"
$PSScriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$assets = Join-Path $PSScriptRoot "assets"
New-Item -ItemType Directory -Force -Path $assets | Out-Null

Invoke-WebRequest -Uri "https://upload.wikimedia.org/wikipedia/commons/6/61/Row%2C_Row%2C_Row_Your_Boat.ogg" -OutFile (Join-Path $assets "rowboat1.ogg")
Invoke-WebRequest -Uri "https://upload.wikimedia.org/wikipedia/commons/transcoded/6/61/Row%2C_Row%2C_Row_Your_Boat.ogg/Row%2C_Row%2C_Row_Your_Boat.ogg.mp3?download=" -OutFile (Join-Path $assets "rowboat1.mp3")
Copy-Item (Join-Path $assets "rowboat1.ogg") (Join-Path $assets "rowboat2.ogg") -Force
Copy-Item (Join-Path $assets "rowboat1.mp3") (Join-Path $assets "rowboat2.mp3") -Force

Invoke-WebRequest -Uri "https://upload.wikimedia.org/wikipedia/commons/transcoded/e/e2/Video_of_man_rowing_in_a_professional_sport_rowing_boat_at_Regattastrecke_Oberschlei%C3%9Fheim%2C_Germany.webm/Video_of_man_rowing_in_a_professional_sport_rowing_boat_at_Regattastrecke_Oberschlei%C3%9Fheim%2C_Germany.webm.720p.vp9.webm?download=" -OutFile (Join-Path $assets "rowing.webm")

Write-Host "NOTE: 'rowing.mp4' not provided by Wikimedia; convert 'rowing.webm' to MP4 if required."
