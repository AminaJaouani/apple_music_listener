# AppleMusicListener

> 🚧 Work in progress — built in public, one layer at a time.

Most music apps react to *what* you listen to, not *how you feel*. When I'm in a bad mood, shuffle keeps throwing cheerful songs at me, when what I need is calm music first and a slow climb back to a good mood.

**AppleMusicListener** analyses my listening history to understand my habits (what I skip, pause and replay), and builds playlists that follow my mood: starting calm, then gradually lifting the energy.

## Features

| Feature | What it does | Status |
|---|---|---|
| Listening behaviour analysis | Skips, pauses, replays, listening by hour and day, artists I dropped | Planned |
| Mood ramp | Playlist that starts at my current mood and moves up step by step, from calm to energetic | Planned |
| Song mood scores | Calm-to-energetic score per song, from my own labels and open audio data | Planned |
| Recommendations from my behaviour | Learns from what I skip to narrow down what I like | Planned |
| Ask my music | An LLM answers questions like *"Which artist did I drop this year?"* through tools on my data | Planned |
| Daily pipeline | New listens are loaded automatically every day, without duplicates | Planned |

## How it works

```
Listening data ──► Loader ──► Database ──► Analysis & models ──► MCP server ──► LLM
(Apple Music export,           (listens,     (SQL, ML, DL)
 or generated test data)        tracks,
                                artists)
        └──────────── scheduled daily by Airflow ────────────┘
```

Every source goes through its own loader into the same tables, so the analysis, models and LLM never depend on where the data came from.

## Tech stack

- **Data:** Python, SQL (SQLite → PostgreSQL)
- **Pipeline:** Apache Airflow, Docker Compose
- **ML / DL:** scikit-learn, PyTorch
- **LLM:** MCP server exposing tools over the database and models
- **Quality:** pytest, GitHub Actions

## Roadmap

- [ ] Data model and test data generator
- [ ] SQL analysis of listening behaviour
- [ ] Docker setup
- [ ] Airflow daily pipeline
- [ ] MCP server and LLM questions
- [ ] ML: next-song and skip prediction
- [ ] DL: song embeddings and mood ramp
- [ ] Apple Music export loader
- [ ] Tests, CI and demo

## Data and privacy

My real listening history is never committed. The repository only contains generated sample data with the same structure, so anyone can run the project.

## How to run

Coming soon.