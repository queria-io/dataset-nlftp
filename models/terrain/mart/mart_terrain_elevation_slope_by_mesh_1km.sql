{{ config(materialized='table', tags=['terrain']) }}

-- 1 行 = 1 つの 3 次メッシュ（約 1km 四方）。海上など整備データの無いメッシュは
-- 標高と傾斜の列が NULL
SELECT
    mesh_code,
    mean_elevation_m,
    max_elevation_m,
    min_elevation_m,
    max_slope_deg,
    max_slope_direction_code,
    {{ terrain_slope_direction_name('max_slope_direction_code') }} AS max_slope_direction,
    min_slope_deg,
    min_slope_direction_code,
    {{ terrain_slope_direction_name('min_slope_direction_code') }} AS min_slope_direction,
    mean_slope_deg,
    geometry,
    sf.sha256 AS source_sha256
FROM {{ ref('stg_elevation_slope_mesh') }} AS t
LEFT JOIN {{ ref('stg_terrain_source_file') }} AS sf ON list_contains(sf.paths, t.source_path)
