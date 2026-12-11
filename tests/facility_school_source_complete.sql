-- 全国版 ZIP が部分データに差し替わった場合や、出典の結合が外れた場合は公開を止める。
SELECT
    count(DISTINCT left(city_code, 2)) AS prefecture_count,
    count(*) FILTER (WHERE source_sha256 IS NULL) AS unattributed_count
FROM {{ ref('mart_facility_schools') }}
HAVING prefecture_count <> 47 OR unattributed_count <> 0
