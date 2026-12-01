{{ config(materialized='table') }}

-- source_path は source_file の paths と突き合わせる
SELECT *, 'data/school/P29-21.geojson' AS source_path FROM ST_Read('data/school/P29-21.geojson')
