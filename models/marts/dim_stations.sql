{{
    config(
        materialized = 'table',
        unique_key = 'station_id'
    )
}}
WITH stg_bixi AS(
    SELECT * FROM {{ ref('stg_bixi') }}
)

SELECT
    {{ 
        dbt_utils.generate_surrogate_key(
            ['start_station_name',
            'start_station_arrondissement',
            'start_station_latitude',
            'start_station_longitude']) 
    }} AS station_id,
    start_station_name AS station_name, 
    start_station_arrondissement AS station_arrondissement,
    start_station_latitude AS station_latitude,
    start_station_longitude AS station_longitude
FROM
    stg_bixi
WHERE 
    start_station_name IS NOT NULL
UNION
SELECT 
        {{ 
        dbt_utils.generate_surrogate_key(
            ['end_station_name',
            'end_station_arrondissement',
            'end_station_latitude',
            'end_station_longitude']) 
    }} AS station_id,
    end_station_name AS station_name, 
    end_station_arrondissement AS station_arrondissement,
    end_station_latitude AS station_latitude,
    end_station_longitude AS station_longitude
FROM
    stg_bixi
WHERE 
    end_station_name IS NOT NULL