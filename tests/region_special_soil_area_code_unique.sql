-- 1 行 = 1 指定区域として公開する。原典は区域を島や飛び地ごとのポリゴンに
-- 分けて持つので、特殊土壌ID でまとめ切れていないと市町村別の集計で二重に
-- 数える。特殊土壌地帯コードが重複していないことを検査する。
SELECT special_soil_area_code
FROM {{ ref('mart_region_special_soil_areas') }}
GROUP BY special_soil_area_code
HAVING count(*) > 1
