-- 公開するのは面だけで、ジオメトリが欠けたり面以外が混ざったりしていないことを検査する。
SELECT subcompartment_id
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
WHERE geometry IS NULL
    OR ST_IsEmpty(geometry)
    OR ST_GeometryType(geometry) NOT IN ('POLYGON', 'MULTIPOLYGON')
    OR NOT ST_IsValid(geometry)
