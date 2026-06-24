{{ 
config(
        materialized='table'
) 
}}

SELECT 
        COUNT(*) AS trips_count,
        AVG(trips.trip_duration_min) AS avg_duration_min,
        stations.station_arrondissement
FROM
        {{ ref ('fct_trips')}} AS trips
LEFT OUTER JOIN 
        {{ ref('dim_stations') }} AS stations
ON 
        trips.start_station_name = stations.station_name
GROUP BY 
        stations.station_arrondissement