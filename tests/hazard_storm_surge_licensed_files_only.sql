-- 収録した都道府県・整備年度ごとに商用利用と再配信の条件を検証する。
SELECT DISTINCT areas.prefecture_code, areas.data_year
FROM {{ ref('mart_hazard_storm_surge_inundation_areas') }} AS areas
LEFT JOIN {{ ref('raw_storm_surge_license') }} AS license
    ON areas.prefecture_code = license.prefecture_code
    AND areas.data_year = license.data_year
WHERE license.disclosure_category IS DISTINCT FROM 1
    AND NOT coalesce(license.disclosure_category = 2 AND license.conditions_url IS NOT NULL, false)
