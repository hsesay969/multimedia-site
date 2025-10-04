Multimedia Site – Final (with media fetchers)

How to fetch the licensed media
-------------------------------
Run ONE of these from the project root:
- macOS/Linux:  bash download_media.sh
- Windows:      PowerShell -ExecutionPolicy Bypass -File download_media.ps1
- Any OS:       python3 download_media.py

This downloads:
- Audio (CC BY-SA 3.0): "Row, Row, Row Your Boat" OGG + MP3 from Wikimedia Commons.
- Video (CC BY-SA 4.0): Rowing clip (720p WebM) from Wikimedia Commons.

Files saved into /assets with required names:
  rowboat1.mp3, rowboat1.ogg, rowboat2.ogg, rowboat2.mp3, rowing.webm

Notes about MP4
---------------
Commons provides WebM (VP9/Opus). If you need MP4 for older Safari/legacy browsers,
convert 'assets/rowing.webm' to 'assets/rowing.mp4' using a local tool (HandBrake, ffmpeg).
Example ffmpeg:
  ffmpeg -i assets/rowing.webm -c:v libx264 -c:a aac assets/rowing.mp4

Licenses & attribution (include in your submission)
---------------------------------------------------
Audio:
  Title: Row, Row, Row Your Boat.ogg
  Author: CambridgeBayWeather (Wikimedia Commons)
  License: CC BY-SA 3.0
  Source OGG: https://upload.wikimedia.org/wikipedia/commons/6/61/Row%2C_Row%2C_Row_Your_Boat.ogg
  Source MP3 transcode: https://upload.wikimedia.org/wikipedia/commons/transcoded/6/61/Row%2C_Row%2C_Row_Your_Boat.ogg/Row%2C_Row%2C_Row_Your_Boat.ogg.mp3?download=

Video:
  Title: Video of man rowing in a professional sport rowing boat at Regattastrecke Oberschleißheim, Germany
  Author: Pittigrilli (Wikimedia Commons)
  License: CC BY-SA 4.0
  Source WebM (720p): https://upload.wikimedia.org/wikipedia/commons/transcoded/e/e2/Video_of_man_rowing_in_a_professional_sport_rowing_boat_at_Regattastrecke_Oberschlei%C3%9Fheim%2C_Germany.webm/Video_of_man_rowing_in_a_professional_sport_rowing_boat_at_Regattastrecke_Oberschlei%C3%9Fheim%2C_Germany.webm.720p.vp9.webm?download=

Background & favicon:
  Original SVGs created for this project (submit freely).

Testing checklist (Chrome, Firefox, Edge, Safari)
-------------------------------------------------
[ ] Open index.html locally (or via a local server) – page loads, background covers viewport
[ ] Audio #1 plays; timeline + default controls work
[ ] Audio #2 loops when reaching the end
[ ] Video loads poster and metadata (duration visible)
[ ] Play/Pause toggles and updates icon
[ ] Seek bar scrubs; time display updates
[ ] Volume slider + mute button work
[ ] Speed select changes playback rate
[ ] Fullscreen button toggles fullscreen
[ ] (If converted) MP4 source plays in all browsers

