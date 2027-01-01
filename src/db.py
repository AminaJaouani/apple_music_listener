import sqlite3
from dataclasses import astuple

def connect(path) : 
    connection = sqlite3.connect(path)
    connection.execute("PRAGMA foreign_keys = ON")
    return connection

def insert_artists(conn, artists ) :
    conn.executemany("INSERT INTO artists (name, artist_type, country, begin_date) VALUES(?,?,?,?)", (astuple(artist) for artist in artists))
    conn.commit()
    conn.close()

def clear_all(conn) :
    conn.execute("DELETE FROM listens")
    conn.execute("DELETE FROM track_genres")
    conn.execute("DELETE FROM tracks")
    conn.execute("DELETE FROM genres")
    conn.execute("DELETE FROM artists")
    conn.commit()
    return conn
