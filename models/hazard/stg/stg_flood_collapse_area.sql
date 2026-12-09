{{ config(tags=['flood']) }}

WITH fixed AS (
    SELECT
        region_code,
        river_code,
        river_name,
        admin_code,
        admin_name,
        hazard_class,
        ST_MakeValid(ST_GeomFromWKB(geom)) AS geometry
    FROM {{ ref('raw_flood_collapse_area') }}
    WHERE geom IS NOT NULL
)

SELECT
    * EXCLUDE (geometry),
    ST_XMin(geometry) AS xmin,
    ST_YMin(geometry) AS ymin,
    ST_XMax(geometry) AS xmax,
    ST_YMax(geometry) AS ymax,
    geometry
FROM fixed
