-- 原典に無い層コードが現れると、層の名称が NULL のまま公開されてしまう。
-- コードが全て名称に変換できていることを検査する。
SELECT zone_code, count(*) AS polygon_count
FROM {{ ref('mart_landuse_agricultural_areas') }}
WHERE zone IS NULL
GROUP BY zone_code
