{{ config(materialized='table') }}

-- source_path は source_file の paths と突き合わせる
SELECT *, 'data/railway/N02-24_Station.shp' AS source_path FROM ST_Read('data/railway/N02-24_Station.shp')
