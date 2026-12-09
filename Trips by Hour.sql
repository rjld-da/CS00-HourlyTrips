SELECT 
  EXTRACT (hour FROM trip_start_timestamp) As hour, 
  COUNT(*) as trips
FROM `bigquery-public-data.chicago_taxi_trips.taxi_trips`
WHERE trip_start_timestamp >= '2023-01-01'
  AND trip_start_timestamp <  '2023-02-01'
GROUP BY hour
ORDER BY hour