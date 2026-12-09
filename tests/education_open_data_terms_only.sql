-- 通学区域は市区町村ごとに利用条件が異なる。利用条件がオープンデータ公開と
-- された市区町村以外が混ざっていないことを、小学校区・中学校区それぞれで確かめる。
SELECT 'elementary' AS district, d.city_code
FROM {{ ref('mart_education_elementary_school_districts') }} AS d
LEFT JOIN {{ ref('raw_school_district_terms') }} AS t
    ON d.city_code = t.admin_code
WHERE t.elementary_terms IS DISTINCT FROM 'オープンデータ公開'

UNION ALL

SELECT 'junior_high' AS district, d.city_code
FROM {{ ref('mart_education_junior_high_school_districts') }} AS d
LEFT JOIN {{ ref('raw_school_district_terms') }} AS t
    ON d.city_code = t.admin_code
WHERE t.junior_high_terms IS DISTINCT FROM 'オープンデータ公開'
