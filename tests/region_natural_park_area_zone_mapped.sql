-- 層は 11・12・13 の 3 種の固定コードで、原典に無いコードが現れると層の名称が
-- NULL のまま公開されてしまう。コードが全て名称に変換できていることを検査する。
SELECT zone_code, count(*) AS polygon_count
FROM {{ ref('mart_region_natural_park_areas') }}
WHERE zone IS NULL
GROUP BY zone_code
