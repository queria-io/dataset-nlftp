-- source_path は source_file の paths と突き合わせる
SELECT *, 'data/port/S10a-16_BetweenPort.geojson' AS source_path FROM ST_Read('data/port/S10a-16_BetweenPort.geojson')
