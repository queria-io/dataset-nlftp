-- 用途地域は市区町村ごとに公開条件が異なる。オープンデータ公開可と
-- された市区町村以外が混ざっていないことを確かめる。
SELECT DISTINCT u.city_code
FROM {{ ref('mart_zoning_use_districts') }} AS u
LEFT JOIN {{ ref('raw_zoning_license') }} AS l
    ON u.city_code = l.admin_code
WHERE l.disclosure_category IS DISTINCT FROM 1
