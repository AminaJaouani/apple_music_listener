from src.db import connect, insert_artists, clear_all
from src.sources.apple_library import extract_artists

PATH_DB = "/Users/amina/Docs/apple_music_listener/music.db"
PATH_JSON_TRACKS_LIBRARY = "/Users/amina/Docs/apple_music_listener/data/Apple Music Library Tracks.json"

conn = connect(path=PATH_DB)
conn = clear_all(conn)
artists = extract_artists(path=PATH_JSON_TRACKS_LIBRARY)
insert_artists(conn=conn, artists=artists)



