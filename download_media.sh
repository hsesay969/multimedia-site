#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
ASSETS="assets"
mkdir -p "$ASSETS"
echo "Downloading media into $ASSETS ..."

curl -L --fail -o "$ASSETS/rowboat1.ogg" "https://upload.wikimedia.org/wikipedia/commons/6/61/Row%2C_Row%2C_Row_Your_Boat.ogg"
curl -L --fail -o "$ASSETS/rowboat1.mp3" "https://upload.wikimedia.org/wikipedia/commons/transcoded/6/61/Row%2C_Row%2C_Row_Your_Boat.ogg/Row%2C_Row%2C_Row_Your_Boat.ogg.mp3?download="
# duplicate for the second audio (same content, different filenames)
cp "$ASSETS/rowboat1.ogg" "$ASSETS/rowboat2.ogg"
cp "$ASSETS/rowboat1.mp3" "$ASSETS/rowboat2.mp3"

# Rowing video (WebM, CC BY-SA 4.0)
curl -L --fail -o "$ASSETS/rowing.webm" "https://upload.wikimedia.org/wikipedia/commons/transcoded/e/e2/Video_of_man_rowing_in_a_professional_sport_rowing_boat_at_Regattastrecke_Oberschlei%C3%9Fheim%2C_Germany.webm/Video_of_man_rowing_in_a_professional_sport_rowing_boat_at_Regattastrecke_Oberschlei%C3%9Fheim%2C_Germany.webm.720p.vp9.webm?download="

echo "NOTE: 'rowing.mp4' not provided by Wikimedia; if you need MP4, convert 'rowing.webm' to MP4 with a tool like HandBrake or ffmpeg."
echo "Done."
