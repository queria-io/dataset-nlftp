{{ config(materialized='table') }}

-- source_path は source_file の paths と突き合わせる
SELECT *, 'data/administrative_boundary/N03-20250101.shp' AS source_path
FROM ST_Read('data/administrative_boundary/N03-20250101.shp')
