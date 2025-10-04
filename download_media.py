import json, os, sys, urllib.request, shutil
here = os.path.dirname(__file__)
assets = os.path.join(here, "assets")
os.makedirs(assets, exist_ok=True)
urls = {
  "rowboat1.ogg": "https://upload.wikimedia.org/wikipedia/commons/6/61/Row%2C_Row%2C_Row_Your_Boat.ogg",
  "rowboat1.mp3": "https://upload.wikimedia.org/wikipedia/commons/transcoded/6/61/Row%2C_Row%2C_Row_Your_Boat.ogg/Row%2C_Row%2C_Row_Your_Boat.ogg.mp3?download=",
  "rowboat2.ogg": "https://upload.wikimedia.org/wikipedia/commons/6/61/Row%2C_Row%2C_Row_Your_Boat.ogg",
  "rowboat2.mp3": "https://upload.wikimedia.org/wikipedia/commons/transcoded/6/61/Row%2C_Row%2C_Row_Your_Boat.ogg/Row%2C_Row%2C_Row_Your_Boat.ogg.mp3?download=",
  "rowing.webm": "https://upload.wikimedia.org/wikipedia/commons/transcoded/e/e2/Video_of_man_rowing_in_a_professional_sport_rowing_boat_at_Regattastrecke_Oberschlei%C3%9Fheim%2C_Germany.webm/Video_of_man_rowing_in_a_professional_sport_rowing_boat_at_Regattastrecke_Oberschlei%C3%9Fheim%2C_Germany.webm.720p.vp9.webm?download="
}
def fetch(name, url):
    out = os.path.join(assets, name)
    print(f"Downloading {name} ...")
    with urllib.request.urlopen(url) as r, open(out, "wb") as f:
        shutil.copyfileobj(r, f)
for name in ["rowboat1.ogg","rowboat1.mp3","rowing.webm"]:
    fetch(name, urls[name])
# duplicate for second audio
shutil.copy(os.path.join(assets,"rowboat1.ogg"), os.path.join(assets,"rowboat2.ogg"))
shutil.copy(os.path.join(assets,"rowboat1.mp3"), os.path.join(assets,"rowboat2.mp3"))
print("NOTE: 'rowing.mp4' not provided; convert 'rowing.webm' to MP4 if your instructor requires an MP4.")
print("Done.")
