{{ config(materialized='table') }}

SELECT
    prefecture_code,
    prefecture,
    ST_Union_Agg(geometry) AS geometry
FROM {{ ref('mart_boundary_municipalities') }}
GROUP BY prefecture_code, prefecture
