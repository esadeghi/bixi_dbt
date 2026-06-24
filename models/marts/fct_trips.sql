{{
    config(
        materialized = 'incremental',
        unique_key = 'trip_id',
        cluster_by=['TO_DATE(start_time)']
    )
}}
WITH stg_bixi AS(
    SELECT * FROM {{ ref('stg_bixi') }}
)

SELECT
    {{ 
        dbt_utils.generate_surrogate_key(
            ['start_station_name',
             'start_time',
             'end_time',
             'end_station_name']) 
    }} AS trip_id,
    start_station_name, 
    end_station_name,
    start_time,
    end_time,
    trip_duration_min
FROM
    stg_bixi
WHERE
    trip_duration_min between 1 and 1440
{% if is_incremental() %}
    AND start_time > (SELECT MAX(start_time) FROM {{ this }})
{% endif %}