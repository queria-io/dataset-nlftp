-- 1 行 = 1 人口集中地区として公開する。原典は 1 地区を 1 行のマルチポリゴンで
-- 持つが、行が分かれると市区町村別の集計で二重に数えるため、人口集中地区
-- コードが重複していないことを検査する。
SELECT did_code
FROM {{ ref('mart_boundary_densely_inhabited_districts') }}
GROUP BY did_code
HAVING count(*) > 1
