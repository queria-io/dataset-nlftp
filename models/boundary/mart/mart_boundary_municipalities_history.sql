{{ config(materialized='table') }}

-- 市区町村境界（municipalities）の各年版。
-- まとめる・小島を除く・全市区町村を一括で簡略化する手順は、年ごとに
-- pipelines/administrative_boundary_history.py が行い、ここでは名称をそろえて並べる
SELECT
    year,
    MAKE_DATE(year, 1, 1) AS reference_date,
    city_code,
    prefecture_code,
    prefecture,
    county,
    city_and_county,
    ward,
    geometry,
    source_url,
    source_sha256
FROM {{ ref('stg_administrative_boundary_history') }}
ORDER BY year, city_code, city_and_county, ward
