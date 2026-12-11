{{ config(tags=['storm_surge']) }}

SELECT
    areas.prefecture_code,
    areas.data_year,
    depth_label,
    ST_MakeValid(ST_GeomFromWKB(geom)) AS geometry
FROM {{ ref('raw_storm_surge_inundation') }} AS areas
SEMI JOIN {{ ref('raw_storm_surge_license') }} AS license
    ON areas.prefecture_code = license.prefecture_code
    AND areas.data_year = license.data_year
WHERE geom IS NOT NULL
