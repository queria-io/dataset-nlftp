{{ config(tags=['terrain']) }}

-- 整備データの無いメッシュ（海上など）は属性が "unknown" なので TRY_CAST で NULL にする
SELECT
    TRIM(mesh_id) AS mesh_code,
    TRY_CAST(mean_elevation_m AS DOUBLE) AS mean_elevation_m,
    TRY_CAST(max_elevation_m AS DOUBLE) AS max_elevation_m,
    TRY_CAST(min_elevation_m AS DOUBLE) AS min_elevation_m,
    TRY_CAST(max_slope_deg AS DOUBLE) AS max_slope_deg,
    CASE WHEN max_slope_direction_code <> 'unknown' THEN TRIM(max_slope_direction_code) END
        AS max_slope_direction_code,
    TRY_CAST(min_slope_deg AS DOUBLE) AS min_slope_deg,
    CASE WHEN min_slope_direction_code <> 'unknown' THEN TRIM(min_slope_direction_code) END
        AS min_slope_direction_code,
    TRY_CAST(mean_slope_deg AS DOUBLE) AS mean_slope_deg,
    ST_GeomFromWKB(geom) AS geometry,
    source_path
FROM {{ ref('raw_elevation_slope_mesh') }}
WHERE geom IS NOT NULL
