-- 公開するのは面だけで、ジオメトリが欠けたり面以外が混ざったりしていないことを
-- 検査する（ST_MakeValid の結果から面を取り出した後の形）。
SELECT prefecture_code, zone_code, ST_GeometryType(geometry) AS geometry_type
FROM {{ ref('mart_region_natural_park_areas') }}
WHERE geometry IS NULL
    OR ST_GeometryType(geometry) NOT IN ('POLYGON', 'MULTIPOLYGON')
    OR NOT ST_IsValid(geometry)
