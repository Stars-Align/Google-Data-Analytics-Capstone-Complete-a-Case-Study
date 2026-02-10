-- SELECT
--   subquery.start_station_id,
--   subquery.avg_duration

-- FROM
--   (
--   SELECT 
--     start_station_id,
--     AVG(tripduration) AS avg_duration   
--   FROM 
--     `bigquery-public-data.new_york_citibike.citibike_trips` 
--   GROUP BY 
--     start_station_id
--   ) AS subquery

--   ORDER BY 
--     avg_duration DESC;

--Row-level analysis against aggregate & 关联子查询

-- SELECT
--   starttime,
--   start_station_id,
--   tripduration,
--   (
--     SELECT ROUND(AVG(tripduration), 2)
--     FROM bigquery-public-data.new_york_citibike.citibike_trips
--     WHERE start_station_id = outer_trips.start_station_id
--   ) AS avg_duration_for_station,
--   ROUND(tripduration - 
--         (
--         SELECT AVG(tripduration)
--         FROM bigquery-public-data.new_york_citibike.citibike_trips
--         WHERE start_station_id = outer_trips.start_station_id
--         ), 2) AS difference_from_average
-- FROM 
--   bigquery-public-data.new_york_citibike.citibike_trips AS outer_trips

--advanced:window function

-- SELECT
--   starttime,
--   start_station_id,
--   tripduration,
--   ROUND(AVG(tripduration) OVER (PARTITION BY start_station_id), 2) AS avg_duration_for_station,
--   ROUND(tripduration - AVG(tripduration) OVER (PARTITION BY start_station_id),2) AS difference_from_average
-- FROM 
--   bigquery-public-data.new_york_citibike.citibike_trips






-- SELECT
--     tripduration,
--     start_station_id
-- FROM bigquery-public-data.new_york_citibike.citibike_trips
-- WHERE start_station_id IN
--     (
--         SELECT
--             start_station_id
--         FROM
--         (
--             SELECT
--                 start_station_id,
--                 AVG(tripduration) AS avg_duration
--             FROM bigquery-public-data.new_york_citibike.citibike_trips
--             GROUP BY start_station_id
--         ) AS top_five
--         ORDER BY avg_duration DESC
--         LIMIT 5
--     );
