-- 公開するのは面だけで、ジオメトリが欠けたり面以外が混ざったりしていないことを検査する。
SELECT prefecture_code, zone_code, ST_GeometryType(geometry) AS geometry_type
FROM {{ ref('mart_landuse_agricultural_areas') }}
WHERE geometry IS NULL
    OR ST_IsEmpty(geometry)
    OR ST_GeometryType(geometry) NOT IN ('POLYGON', 'MULTIPOLYGON')
    OR NOT ST_IsValid(geometry)
