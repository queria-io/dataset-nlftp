{{ config(materialized='table') }}

-- 政令指定都市の区を市レベルに統合し、非政令市とあわせて出力
-- ABR 市区町村マスタで区コード→市コードを解決し、city_code で GROUP BY
-- 東京23区（特別区）は独立した地方公共団体のため統合しない
WITH city_codes AS (
    SELECT LEFT(lg_code, 5) AS city_code, pref, city
    FROM {{ ref('stg_mt_city') }}
    WHERE ward IS NULL AND city IS NOT NULL
),
ward_to_city AS (
    SELECT LEFT(w.lg_code, 5) AS ward_city_code, c.city_code AS designated_city_code
    FROM {{ ref('stg_mt_city') }} w
    JOIN city_codes c ON w.pref = c.pref AND w.city = c.city
    WHERE w.ward IS NOT NULL
),
designated AS (
    SELECT
        wc.designated_city_code AS city_code,
        m.prefecture_code,
        m.prefecture,
        m.county,
        m.city_and_county,
        ST_Union_Agg(m.geometry) AS geometry
    FROM {{ ref('mart_boundary_municipalities') }} m
    JOIN ward_to_city wc ON m.city_code = wc.ward_city_code
    GROUP BY wc.designated_city_code, m.prefecture_code, m.prefecture,
             m.county, m.city_and_county
),
non_designated AS (
    SELECT
        city_code,
        prefecture_code,
        prefecture,
        county,
        city_and_county,
        geometry
    FROM {{ ref('mart_boundary_municipalities') }}
    WHERE ward IS NULL
)
SELECT * FROM designated
UNION ALL
SELECT * FROM non_designated
