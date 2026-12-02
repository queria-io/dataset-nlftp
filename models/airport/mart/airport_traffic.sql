{{ config(materialized='table') }}

SELECT
    s.airport_id,
    a.airport_name,
    s.year,
    s.landings_per_day,
    s.passengers_per_day
FROM {{ ref('stg_airport_survey') }} AS s
INNER JOIN {{ ref('stg_airport') }} AS a USING (airport_id)
ORDER BY s.airport_id, s.year
