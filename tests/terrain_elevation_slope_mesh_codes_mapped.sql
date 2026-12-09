-- 傾斜方向コードは 0〜8 のどれか。名称に変換できないコードが入ったら、原典のコード表が変わっている
SELECT mesh_code, max_slope_direction_code, min_slope_direction_code
FROM {{ ref('mart_terrain_elevation_slope_by_mesh_1km') }}
WHERE (max_slope_direction_code IS NOT NULL AND max_slope_direction IS NULL)
   OR (min_slope_direction_code IS NOT NULL AND min_slope_direction IS NULL)
