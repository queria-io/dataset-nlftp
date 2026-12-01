{{ config(materialized='table') }}

-- source_path は source_file の paths と突き合わせる
SELECT *, 'data/medical/P04-20.geojson' AS source_path FROM ST_Read('data/medical/P04-20.geojson')
