-- 土砂災害警戒区域は都道府県ごとに使用許諾条件が異なる。パイプラインが取り込むと
-- 判定した都道府県（オープンデータ区分と、条件を確かめた条件付公開の県）以外が
-- 混ざっていないことを確かめる。
SELECT DISTINCT a.prefecture_code
FROM {{ ref('mart_hazard_landslide_hazard_areas') }} AS a
LEFT JOIN {{ ref('raw_landslide_license') }} AS l
    ON a.prefecture_code = l.prefecture_code
WHERE l.included IS DISTINCT FROM true
