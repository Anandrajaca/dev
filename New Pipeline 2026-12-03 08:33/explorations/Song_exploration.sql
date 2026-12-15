-- Databricks notebook source


-- COMMAND ----------

--select * from dbacademy.get_started_de.song_raw limit 5;
--select count(*) from  dbacademy.get_started_de.song_raw
--select * from dbacademy.get_started_de.song_prepare_silver limit 5;
select count(*) from dbacademy.get_started_de.song_prepare_silver

--select * from dbacademy.get_started_de.top_artists_by_year where year >=1990 order by total_number_of_songs desc, year desc;

-- COMMAND ----------

SELECT
  COUNT(*) AS total_rows,
  COUNT_IF(artist_name IS NULL) AS null_artist,
  COUNT_IF(title IS NULL) AS null_title,
  COUNT_IF(title = '') AS empty_title,
  COUNT_IF(duration IS NULL OR duration <= 0) AS bad_duration
FROM dbacademy.get_started_de.song_raw;

-- COMMAND ----------


select * from dbacademy.get_started_de.song_raw where title is null;

-- COMMAND ----------

select * from dbacademy.get_started_de.song_prepared where artist_id = 'ARLOVHG1187FB39692';

-- COMMAND ----------

drop table dbacademy.get_started_de.top_artists_by_year;

-- COMMAND ----------

