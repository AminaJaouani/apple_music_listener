-- Fake test data for AppleMusicList (v2). All artists and songs are invented.
-- Matches the Apple-ready schema. Times are UTC; utc_offset_seconds = 3600 (Paris, winter).
-- end_reason uses Apple's real values (TRACK_SKIPPED_FORWARDS, NATURAL_END_OF_TRACK...).
PRAGMA foreign_keys = ON;

INSERT INTO artists (artist_id, name, artist_type, country, begin_date) VALUES
  (1, 'Luna Park', 'group', 'KR', '2018-03-12'),
  (2, 'Sora Hikari', 'solo', 'JP', '1997-07-04'),
  (3, 'Velvet Tide', 'group', 'GB', '2010-01-01'),
  (4, 'Nadia Rose', 'solo', 'FR', '1994-11-23'),
  (5, 'Kenji Mori', 'solo', 'JP', NULL),
  (6, 'Nova', 'solo', NULL, NULL),
  (7, 'Nova', 'group', 'US', '2015-05-01');

INSERT INTO genres (genre_id, name, description) VALUES
  (1, 'K-pop', 'Korean pop music'),
  (2, 'J-pop', 'Japanese pop music'),
  (3, 'Lo-fi', 'Calm, low-tempo beats'),
  (4, 'Indie', 'Independent rock and pop'),
  (5, 'Acoustic', NULL),
  (6, 'Dance', 'Upbeat electronic dance music');

INSERT INTO tracks (track_id, artist_id, title, track_type, release_date, duration_ms, mood_score, mood_source, notes, apple_track_id, album, date_added, in_library, is_favorite) VALUES
  (1, 1, 'Neon Heartbeat', 'song', '2023-04-10', 201000, 9, 'me', NULL, 900000001, 'Neon', '2024-11-27 05:29:32', 1, 1),
  (2, 1, 'Paper Stars', 'song', '2021-09-01', 215000, 6, 'me', NULL, 900000002, 'Paper Stars', '2025-02-08 23:41:59', 1, 0),
  (3, 1, 'Slow Rain', 'song', '2022-02-14', 238000, 3, 'me', 'My go-to on bad days', 900000003, 'Seasons', '2024-02-19 02:38:14', 1, 1),
  (4, 2, 'Morning Train', 'song', '2019-06-20', 224000, 5, 'me', NULL, 900000004, 'Platform 9', '2025-07-02 03:25:37', 1, 0),
  (5, 2, 'Fireworks Summer', 'song', '2020-08-05', 196000, 9, 'me', NULL, 900000005, 'Summer EP', NULL, 0, NULL),
  (6, 2, 'Quiet Room', 'song', '2024-01-15', 252000, 2, 'me', NULL, 900000006, 'Quiet Room', '2025-01-09 21:13:07', 1, 0),
  (7, 3, 'Low Tide', 'song', '2016-03-03', 263000, 4, 'me', NULL, 900000007, 'Harbour', '2024-02-29 18:28:30', 1, 0),
  (8, 3, 'Run Run Run', 'live', '2018-10-10', 187000, 8, 'me', 'Live version', 900000008, 'Live in Leeds', NULL, 0, NULL),
  (9, 4, 'Lettre a moi', 'song', '2021-05-21', 230000, 3, 'me', NULL, 900000009, 'Lettres', '2024-08-07 01:21:54', 1, 1),
  (10, 4, 'Soleil', 'song', '2022-07-01', 205000, 7, 'me', NULL, 900000010, 'Soleil', '2024-03-29 15:47:18', 1, 0),
  (11, 5, 'Study Beats 04', 'song', '2020-11-11', 180000, 1.5, 'acousticbrainz', NULL, 900000011, 'Study Beats', '2025-03-04 02:32:36', 1, 0),
  (12, 5, 'Study Beats 09', 'song', '2021-02-02', 176000, 2, 'acousticbrainz', NULL, 900000012, 'Study Beats', '2024-09-03 03:18:09', 1, 0),
  (13, 6, 'Glow', 'song', NULL, 199000, NULL, NULL, 'Mood not labelled yet', NULL, NULL, NULL, 0, NULL),
  (14, 7, 'Afterglow', 'music_video', '2023-12-01', 212000, 7.5, 'model', NULL, 900000014, 'Afterglow', NULL, 0, NULL),
  (15, 3, 'Harbour Lights', 'song', '2014-09-09', 241000, 4.5, 'me', NULL, 900000015, 'Harbour', '2025-07-18 15:27:22', 1, 0);

INSERT INTO track_genres (track_id, genre_id) VALUES
  (1, 1),
  (1, 6),
  (2, 1),
  (3, 1),
  (3, 5),
  (4, 2),
  (5, 2),
  (5, 6),
  (6, 2),
  (6, 5),
  (7, 4),
  (8, 4),
  (9, 5),
  (10, 4),
  (11, 3),
  (12, 3),
  (13, 6),
  (14, 4),
  (14, 6),
  (15, 4),
  (15, 5);

INSERT INTO listens (listen_id, track_id, played_at, ms_played, start_position_ms, end_position_ms, end_reason, play_context, source, utc_offset_seconds, shuffle_play, auto_play, repeat_play) VALUES
  (1, 4, '2026-12-01 22:36:07', 224000, 0, 224000, 'NATURAL_END_OF_TRACK', 'album', 'generator', 3600, 1, 0, 'all'),
  (2, 3, '2026-12-01 07:35:54', 238000, 0, 238000, 'NATURAL_END_OF_TRACK', 'album', 'generator', 3600, 1, 1, 'off'),
  (3, 11, '2026-12-01 07:37:36', 113337, 0, 113337, 'PLAYBACK_MANUALLY_PAUSED', 'library', 'generator', 3600, 1, 1, 'all'),
  (4, 8, '2026-12-02 17:37:59', 187000, 0, 187000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 0, 'all'),
  (5, 6, '2026-12-02 20:31:56', 252000, 0, 252000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 0, 1, 'all'),
  (6, 7, '2026-12-02 08:59:31', 54106, 0, 54106, 'TRACK_SKIPPED_FORWARDS', 'radio', 'generator', 3600, 1, 0, 'off'),
  (7, 8, '2026-12-02 21:22:38', 59048, 0, 59048, 'TRACK_SKIPPED_FORWARDS', 'playlist', 'generator', 3600, 1, 1, 'all'),
  (8, 5, '2026-12-02 07:46:44', 146795, 49205, 196000, 'NATURAL_END_OF_TRACK', 'playlist', 'generator', 3600, 1, 0, 'all'),
  (9, 2, '2026-12-03 12:10:39', 215000, 0, 215000, 'NATURAL_END_OF_TRACK', 'library', 'generator', 3600, 1, 0, 'all'),
  (10, 7, '2026-12-03 07:10:28', 263000, 0, 263000, 'NATURAL_END_OF_TRACK', 'library', 'generator', 3600, 1, 0, 'all'),
  (11, 7, '2026-12-03 12:43:56', 263000, 0, 263000, 'NATURAL_END_OF_TRACK', 'library', 'generator', 3600, 1, 1, 'all'),
  (12, 5, '2026-12-03 22:37:11', 39034, 0, 39034, 'TRACK_SKIPPED_FORWARDS', 'playlist', 'generator', 3600, 1, 0, 'off'),
  (13, 13, '2026-12-03 17:57:55', 199000, 0, 199000, 'NATURAL_END_OF_TRACK', 'library', 'generator', 3600, 1, 0, 'all'),
  (14, 4, '2026-12-03 21:25:03', 14636, 0, 14636, 'TRACK_SKIPPED_FORWARDS', 'album', 'generator', 3600, 1, 0, 'all'),
  (15, 2, '2026-12-04 12:39:01', 215000, 0, 215000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 1, 'all'),
  (16, 14, '2026-12-04 17:07:07', 160517, 51483, 212000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 1, 'all'),
  (17, 14, '2026-12-04 21:16:30', 17448, 0, 17448, 'TRACK_SKIPPED_FORWARDS', 'playlist', 'generator', 3600, 0, 0, 'all'),
  (18, 12, '2026-12-05 21:55:05', 176000, 0, 176000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 0, 0, 'all'),
  (19, 13, '2026-12-05 21:14:39', 199000, 0, 199000, 'NATURAL_END_OF_TRACK', 'album', 'generator', 3600, 1, 1, 'all'),
  (20, 6, '2026-12-05 08:33:31', 213689, 38311, 252000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 1, 'all'),
  (21, 12, '2026-12-05 17:51:59', 132104, 43896, 176000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 1, 'all'),
  (22, 15, '2026-12-05 08:30:39', 241000, 0, 241000, 'NATURAL_END_OF_TRACK', 'playlist', 'generator', 3600, 0, 1, 'all'),
  (23, 4, '2026-12-06 22:45:48', 224000, 0, 224000, 'NATURAL_END_OF_TRACK', 'library', 'generator', 3600, 1, 1, 'off'),
  (24, 2, '2026-12-06 17:25:47', 215000, 0, 215000, 'NATURAL_END_OF_TRACK', 'album', 'generator', 3600, 1, 1, 'off'),
  (25, 8, '2026-12-06 20:52:38', 39956, 0, 39956, 'TRACK_SKIPPED_FORWARDS', 'playlist', 'generator', 3600, 1, 1, 'off'),
  (26, 3, '2026-12-06 20:47:59', 238000, 0, 238000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 1, 'all'),
  (27, 10, '2026-12-06 20:15:48', 58669, 0, 58669, 'TRACK_SKIPPED_FORWARDS', 'library', 'generator', 3600, 1, 0, 'all'),
  (28, 15, '2026-12-06 21:37:52', 241000, 0, 241000, 'NATURAL_END_OF_TRACK', 'playlist', 'generator', 3600, 0, 1, 'all'),
  (29, 1, '2026-12-07 22:11:38', 201000, 0, 201000, 'NATURAL_END_OF_TRACK', 'playlist', 'generator', 3600, 1, 0, 'all'),
  (30, 9, '2026-12-07 12:43:33', 230000, 0, 230000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 0, 'all'),
  (31, 9, '2026-12-07 07:49:06', 230000, 0, 230000, 'NATURAL_END_OF_TRACK', 'album', 'generator', 3600, 0, 1, 'all'),
  (32, 9, '2026-12-07 21:17:28', 230000, 0, 230000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 0, 0, 'off'),
  (33, 14, '2026-12-07 20:57:12', 29713, 0, 29713, 'TRACK_SKIPPED_FORWARDS', 'playlist', 'generator', 3600, 1, 1, 'all'),
  (34, 13, '2026-12-07 08:42:19', 50931, 0, 50931, 'MANUALLY_SELECTED_PLAYBACK_OF_A_DIFF_ITEM', 'album', 'generator', 3600, 1, 0, 'all'),
  (35, 7, '2026-12-08 08:47:06', 263000, 0, 263000, 'NATURAL_END_OF_TRACK', 'library', 'generator', 3600, 1, 1, 'all'),
  (36, 6, '2026-12-08 12:26:12', 252000, 0, 252000, 'NATURAL_END_OF_TRACK', 'playlist', 'generator', 3600, 1, 0, 'all'),
  (37, 10, '2026-12-08 17:21:33', 177605, 27395, 205000, 'NATURAL_END_OF_TRACK', 'playlist', 'generator', 3600, 0, 0, 'one'),
  (38, 1, '2026-12-08 07:16:17', 201000, 0, 201000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 0, 'off'),
  (39, 15, '2026-12-08 17:09:34', 241000, 0, 241000, 'NATURAL_END_OF_TRACK', 'album', 'generator', 3600, 1, 1, 'off'),
  (40, 5, '2026-12-08 17:57:04', 196000, 0, 196000, 'NATURAL_END_OF_TRACK', 'playlist', 'generator', 3600, 1, 1, 'off'),
  (41, 1, '2026-12-09 22:07:29', 21554, 0, 21554, 'TRACK_SKIPPED_FORWARDS', 'playlist', 'generator', 3600, 1, 1, 'all'),
  (42, 3, '2026-12-09 08:16:03', 59977, 0, 59977, 'TRACK_SKIPPED_BACKWARDS', 'album', 'generator', 3600, 1, 1, 'all'),
  (43, 1, '2026-12-09 12:22:51', 201000, 0, 201000, 'NATURAL_END_OF_TRACK', 'library', 'generator', 3600, 1, 0, 'one'),
  (44, 2, '2026-12-09 08:59:28', 215000, 0, 215000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 0, 'off'),
  (45, 6, '2026-12-09 21:13:14', 115531, 0, 115531, 'PLAYBACK_MANUALLY_PAUSED', 'playlist', 'generator', 3600, 1, 0, 'all'),
  (46, 12, '2026-12-10 07:04:40', 176000, 0, 176000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 0, 'all'),
  (47, 5, '2026-12-10 20:15:44', 21631, 0, 21631, 'TRACK_SKIPPED_FORWARDS', 'radio', 'generator', 3600, 1, 1, 'off'),
  (48, 5, '2026-12-10 08:02:56', 63952, 0, 63952, 'TRACK_SKIPPED_BACKWARDS', 'album', 'generator', 3600, 1, 0, 'all'),
  (49, 1, '2026-12-10 08:32:49', 13428, 0, 13428, 'TRACK_SKIPPED_FORWARDS', 'radio', 'generator', 3600, 1, 1, 'all'),
  (50, 14, '2026-12-11 07:37:33', 212000, 0, 212000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 0, 'all'),
  (51, 5, '2026-12-11 21:31:09', 196000, 0, 196000, 'NATURAL_END_OF_TRACK', 'library', 'generator', 3600, 1, 0, 'off'),
  (52, 9, '2026-12-11 21:44:51', 37054, 0, 37054, 'MANUALLY_SELECTED_PLAYBACK_OF_A_DIFF_ITEM', 'album', 'generator', 3600, 1, 0, 'all'),
  (53, 3, '2026-12-11 07:01:02', 193318, 44682, 238000, 'NATURAL_END_OF_TRACK', 'album', 'generator', 3600, 1, 0, 'all'),
  (54, 13, '2026-12-12 12:00:29', 10025, 55074, 65099, 'TRACK_SKIPPED_FORWARDS', 'radio', 'generator', 3600, 1, 1, 'all'),
  (55, 5, '2026-12-12 22:04:54', 19121, 0, 19121, 'TRACK_SKIPPED_FORWARDS', 'library', 'generator', 3600, 1, 0, 'all'),
  (56, 11, '2026-12-12 07:30:58', 180000, 0, 180000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 1, 'all'),
  (57, 12, '2026-12-12 12:41:47', 176000, 0, 176000, 'NATURAL_END_OF_TRACK', 'playlist', 'generator', 3600, 1, 1, 'all'),
  (58, 8, '2026-12-12 21:13:43', 34452, 0, 34452, 'TRACK_SKIPPED_FORWARDS', 'album', 'generator', 3600, 1, 0, 'one'),
  (59, 8, '2026-12-12 12:05:59', 57732, 0, 57732, 'TRACK_SKIPPED_FORWARDS', 'library', 'generator', 3600, 1, 0, 'one'),
  (60, 2, '2026-12-13 08:04:37', 67127, 0, 67127, 'PLAYBACK_MANUALLY_PAUSED', 'playlist', 'generator', 3600, 1, 0, 'all'),
  (61, 8, '2026-12-13 21:23:14', 187000, 0, 187000, 'NATURAL_END_OF_TRACK', 'library', 'generator', 3600, 1, 1, 'all'),
  (62, 3, '2026-12-13 17:19:46', 238000, 0, 238000, 'NATURAL_END_OF_TRACK', 'radio', 'generator', 3600, 1, 1, 'all'),
  (63, 15, '2026-12-13 22:25:07', 116981, 0, 116981, 'PLAYBACK_MANUALLY_PAUSED', 'playlist', 'generator', 3600, 1, 0, 'all'),
  (64, 14, '2026-12-14 17:48:17', 58701, 0, 58701, 'TRACK_SKIPPED_FORWARDS', 'radio', 'generator', 3600, 1, 0, 'all'),
  (65, 4, '2026-12-14 17:32:20', 224000, 0, 224000, 'NATURAL_END_OF_TRACK', 'library', 'generator', 3600, 1, 1, 'off'),
  (66, 12, '2026-12-14 20:35:13', 33547, 46927, 80474, 'TRACK_SKIPPED_FORWARDS', 'library', 'generator', 3600, 1, 1, 'off'),
  (67, 9, '2026-12-14 07:58:59', 26522, 0, 26522, 'MANUALLY_SELECTED_PLAYBACK_OF_A_DIFF_ITEM', 'radio', 'generator', 3600, 1, 1, 'all'),
  (68, 5, '2026-12-14 17:41:15', 196000, 0, 196000, 'NATURAL_END_OF_TRACK', 'library', 'generator', 3600, 1, 0, 'all');

-- Tests: each line below should FAIL. Uncomment one at a time.
-- INSERT INTO listens (track_id, played_at, source) VALUES (1, '2026-12-07 22:11:38', 'generator');           -- duplicate listen
-- INSERT INTO tracks (artist_id, title, mood_score) VALUES (1, 'Too Happy', 12);                    -- mood out of range
-- INSERT INTO listens (track_id, played_at, source) VALUES (99, '2026-12-20 10:00:00', 'generator'); -- track 99 doesn't exist
-- INSERT INTO track_genres (track_id, genre_id) VALUES (1, 1);                                      -- duplicate genre link
-- INSERT INTO tracks (artist_id, title, is_favorite) VALUES (1, 'Maybe', 2);                        -- is_favorite must be 0 or 1
-- INSERT INTO listens (track_id, played_at, source, repeat_play) VALUES (2, '2026-12-20 11:00:00', 'generator', 'twice'); -- bad repeat value
-- INSERT INTO tracks (artist_id, title, apple_track_id) VALUES (1, 'Copy', 900000001);              -- apple_track_id already used