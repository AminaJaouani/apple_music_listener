import json
from src.models import Artist

def extract_artists(path) :
    with open(path, "r") as file:
        songs = json.load(file)
    names = {song.get("Album Artist") for song in songs}
    names.discard(None)
    return [Artist(name = artist_name) for artist_name in names]

