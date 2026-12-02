{{ config(materialized='table') }}

-- source_path は source_file の paths と突き合わせる
SELECT *, 'data/airport/C28-21_Airport.shp' AS source_path FROM ST_Read('data/airport/C28-21_Airport.shp')
