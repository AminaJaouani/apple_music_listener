-- This query shows each artist's name and number of listens, most listened first
select artists.name , count(listens.track_id) as number_of_listens  from artists 
left join tracks on tracks.artist_id =  artists.artist_id 
left join listens on listens.track_id = tracks.track_id 
group by artists.artist_id 
order by number_of_listens desc ;

-- most skipped (intentionaly) songs
select tracks.title , count(listens.track_id) as number_of_plays , SUM(CASE WHEN listens.end_reason = "skipped" THEN 1 ELSE 0 END) as skipped_number from tracks
left join listens on tracks.track_id = listens.track_id
group by tracks.track_id
order by skipped_number desc;

-- count the average of the skips
select tracks.title ,COUNT(listens.track_id) AS plays, round(avg(listens.end_reason = 'skipped')*100, 2) as skip_rate from tracks
left join listens on tracks.track_id = listens.track_id
group by tracks.track_id
Having COUNT(listens.track_id) > 0
order by skip_rate desc;

-- skip rate by hour of the day

