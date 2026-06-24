WITH raw_bixi AS(
    SELECT * FROM {{ source('raw', 'raw_bixi') }}
)

SELECT 
    STARTSTATIONNAME as start_station_name,
    STARTSTATIONARRONDISSEMENT as start_station_arrondissement,
    STARTSTATIONLATITUDE as start_station_latitude,
    STARTSTATIONLONGITUDE as start_station_longitude,
    ENDSTATIONNAME as end_station_name,
    ENDSTATIONARRONDISSEMENT as end_station_arrondissement,
    ENDSTATIONLATITUDE as end_station_latitude,
    ENDSTATIONLONGITUDE as end_station_longitude,
    TO_TIMESTAMP(
        STARTTIMEMS / 1000
        ) as start_time,
    TO_TIMESTAMP(
        ENDTIMEMS / 1000
        ) as end_time,
    DATEDIFF(
        'minute', 
        TO_TIMESTAMP(STARTTIMEMS / 1000), 
        TO_TIMESTAMP(ENDTIMEMS / 1000)) as trip_duration_min
FROM
    raw_bixi
WHERE 
    STARTSTATIONNAME IS NOT NULL 
AND 
    ENDSTATIONNAME IS NOT NULL