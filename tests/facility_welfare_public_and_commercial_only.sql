-- 年度別の利用条件の対象外が混ざっていないことと、出典を確認する。
WITH welfare AS (
    SELECT w.city_code, substr(w.city_code, 1, 2) AS prefecture_code,
        regexp_extract(sf.url, '/P14-(21|23)/', 1) AS edition
    FROM {{ ref('mart_facility_welfare_facilities') }} AS w
    LEFT JOIN {{ ref('stg_facility_source_file') }} AS sf ON sf.sha256 = w.source_sha256
)
SELECT city_code, '対象外の自治体または未確認の出典' AS reason
FROM welfare
WHERE city_code IS NULL OR CASE edition
    WHEN '23' THEN prefecture_code IN (
        '01', '03', '04', '06', '09', '10', '14', '21', '22', '25', '27',
        '28', '30', '32', '33', '38', '39', '40', '41', '42', '47'
    ) OR city_code IN ('11203', '23202', '23211')
    WHEN '21' THEN NOT (
        (prefecture_code = '04' AND NOT starts_with(city_code, '041'))
        OR (prefecture_code = '21' AND city_code <> '21201')
        OR prefecture_code = '25'
        OR starts_with(city_code, '2210')
        OR starts_with(city_code, '281')
        OR city_code IN ('32201', '39201')
        OR (prefecture_code = '47' AND city_code <> '47201')
    )
    ELSE TRUE
END

UNION ALL

SELECT NULL, '年度別の対象都道府県が揃っていない'
FROM welfare
HAVING count(DISTINCT prefecture_code) FILTER (WHERE edition = '23') <> 26
    OR count(DISTINCT prefecture_code) FILTER (WHERE edition = '21') <> 8
