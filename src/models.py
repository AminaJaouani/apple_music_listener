from dataclasses import dataclass
import datetime

@dataclass
class Artist :
    name : str
    artist_type : str | None = None
    country : str | None= None
    begin_date : datetime.datetime | None = None

@dataclass
class Track :
    title : str
    artist_name : str 
    album : str | None = None
    apple_track_id : int | None = None
    duration_ms : int | None = None
    release_date : datetime.datetime | None = None
    date_added : datetime.datetime | None = None
    genre : str | None = None
    track_type : str | None = None
    in_library : bool | None = None
    is_favorite : bool | None = None
