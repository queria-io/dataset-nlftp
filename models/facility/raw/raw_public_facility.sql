{{ config(materialized='table') }}

-- source_path は source_file の paths と突き合わせる
SELECT *, 'data/public_facility/P05-22.geojson' AS source_path FROM ST_Read('data/public_facility/P05-22.geojson')
