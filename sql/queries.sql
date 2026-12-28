-- This query shows each artist's name and number of listens, most listened first
select 
    artists.name , 
    count(listens.track_id) as number_of_listens  
    from artists 
    left join tracks on tracks.artist_id =  artists.artist_id 
    left join listens on listens.track_id = tracks.track_id 
    group by artists.artist_id 
    order by number_of_listens desc ;

-- most skipped (intentionaly) songs
select 
    tracks.title , 
    count(listens.track_id) as number_of_plays , 
    SUM(CASE WHEN listens.end_reason = "skipped" THEN 1 ELSE 0 END) as skipped_number 
    from tracks
    left join listens on tracks.track_id = listens.track_id
    group by tracks.track_id
    order by skipped_number desc;

-- count the average of the skips
select 
    tracks.title ,
    COUNT(listens.track_id) AS plays, 
    round(avg(listens.end_reason = 'skipped')*100, 2) as skip_rate 
    from tracks
    left join listens on tracks.track_id = listens.track_id
    group by tracks.track_id
    Having COUNT(listens.track_id) > 0
    order by skip_rate desc;

-- skip rate by hour of the day
select 
    STRFTIME('%H', listens.played_at) as hour, 
    COUNT(listens.track_id) as total_plays, 
    SUM(CASE WHEN listens.end_reason = 'skipped' THEN 1 ELSE 0 END) as skipped_number , 
    round(avg(listens.end_reason = 'skipped')*100, 2) as skip_rate
    from listens
    group by hour
    ORDER BY hour;

-- Skip rate by day of week
select 
    STRFTIME('%w', listens.played_at) as day_of_week, 
    COUNT(listens.track_id) as total_plays, 
    SUM(CASE WHEN listens.end_reason = 'skipped' THEN 1 ELSE 0 END) as skipped_number , 
    round(avg(listens.end_reason = 'skipped')*100, 2) as skip_rate
    from listens
    group by day_of_week
    ORDER BY day_of_week;

-- Skip rate by mood band
select 
    CASE 
        when tracks.mood_score is null then 'unlabelled' 
        when tracks.mood_score <=3 then 'calm' 
        when tracks.mood_score <=6 then 'medium' 
        when tracks.mood_score <=10 then 'energetic' 
    END as band, 
    SUM(CASE WHEN listens.end_reason = 'skipped' THEN 1 ELSE 0 END) as skipped_number , 
    COUNT(listens.track_id) as total_plays,
    round(avg(listens.end_reason = 'skipped')*100, 2) as skip_rate
    from tracks
    left join listens on listens.track_id = tracks.track_id
    group by band;

-- Skip rate by mood band × time of day
select 
    CASE 
        when tracks.mood_score is null then 'unlabelled' 
        when tracks.mood_score <=3 then 'calm' 
        when tracks.mood_score <=6 then 'medium' 
        when tracks.mood_score <=10 then 'energetic' 
    END as band,
    CASE 
        when CAST(strftime('%H', listens.played_at) AS INTEGER) <= 5 then 'night'
        when CAST(strftime('%H', listens.played_at) AS INTEGER) <= 11 then 'morning'
        when CAST(strftime('%H', listens.played_at) AS INTEGER) <= 17 then 'afternoon'
        when CAST(strftime('%H', listens.played_at) AS INTEGER) <= 23 then 'evening'
    END as time_of_day,
    SUM(CASE WHEN listens.end_reason = 'skipped' THEN 1 ELSE 0 END) as skipped_number , 
    COUNT(listens.track_id) as total_plays,
    round(avg(listens.end_reason = 'skipped')*100, 2) as skip_rate
    from tracks
    left join listens on listens.track_id = tracks.track_id
    group by band, time_of_day;

-- Where in each song you skip on average  
select 
    tracks.title, 
    round(avg(listens.end_position_ms)/1000.0,2) as average_end_time, 
    count(tracks.track_id)as skipped_number
    from listens 
    left join tracks on tracks.track_id = listens.track_id
    where listens.end_reason = 'skipped'
    group by tracks.track_id
    ORDER BY average_end_time asc;

-- Most paused songs
select 
    tracks.title , 
    count(listens.track_id) as number_of_plays , 
    SUM(CASE WHEN listens.end_reason = 'paused' THEN 1 ELSE 0 END) as paused_number 
    from tracks
    left join listens on tracks.track_id = listens.track_id
    group by tracks.track_id
    order by paused_number desc;

-- Minutes listened per day 
select 
    date(listens.played_at) as day, 
    round(sum(listens.ms_played)/60000.0, 1) as minutes_listened 
    from listens 
    group by day 
    ORDER BY day;

-- Songs never played 
select 
    tracks.title 
    from tracks 
    left join listens on listens.track_id=tracks.track_id 
    WHERE listens.listen_id IS NULL;

-- skip rate by play context
select 
    listens.play_context as context,
    round(avg(listens.end_reason = 'skipped')*100, 2) as skip_rate
    from listens
    group by context
    ORDER BY skip_rate;

-- plays by genre 
select 
    genres.name, 
    count(listens.track_id) 
    from genres 
    left join track_genres on track_genres.genre_id =genres.genre_id 
    left join listens on listens.track_id = track_genres.track_id
    group by genres.name;