-- 3 次メッシュコードは 1 行に 1 つ。1 次メッシュの zip が重複して入ると同じコードが 2 行になる
SELECT mesh_id, count(*) AS n
FROM {{ ref('elevation_slope_mesh') }}
GROUP BY mesh_id
HAVING count(*) > 1
