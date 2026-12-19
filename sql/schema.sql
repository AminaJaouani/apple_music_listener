PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS artists (
    artist_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    artist_type TEXT,
    country TEXT,
    begin_date DATE 
);

CREATE TABLE IF NOT EXISTS genres (
    genre_id INTEGER PRIMARY KEY,
    name TEXT UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE IF NOT EXISTS tracks (
    track_id INTEGER PRIMARY KEY,
    artist_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    release_date DATE,
    duration_ms INTEGER,
    mood_score DECIMAL CHECK (mood_score >= 1 and mood_score <= 10),
    mood_source TEXT,
    track_type TEXT,
    notes TEXT,
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

CREATE TABLE IF NOT EXISTS track_genres (
    track_genres_id INTEGER PRIMARY KEY,
    track_id INTEGER NOT NULL,
    genre_id INTEGER NOT NULL,
    
    FOREIGN KEY (track_id) REFERENCES tracks(track_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id),

    CONSTRAINT UC_Track_Genres UNIQUE (track_id,genre_id)
);

CREATE TABLE IF NOT EXISTS listens (
    listen_id INTEGER  PRIMARY KEY,
    track_id INTEGER NOT NULL,
    played_at TIMESTAMP NOT NULL,
    ms_played INTEGER,
    start_position_ms INTEGER,
    end_position_ms INTEGER,
    end_reason TEXT,
    play_context TEXT,
    source TEXT NOT NULL,

    FOREIGN KEY (track_id) REFERENCES tracks(track_id),
    CONSTRAINT UC_Listens UNIQUE (track_id,played_at)
);