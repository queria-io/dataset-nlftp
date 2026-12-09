-- 3 次メッシュコードは 1 行に 1 つ。1 次メッシュの zip が重複して入ると同じコードが 2 行になる
SELECT mesh_code, count(*) AS n
FROM {{ ref('mart_terrain_elevation_slope_by_mesh_1km') }}
GROUP BY mesh_code
HAVING count(*) > 1
