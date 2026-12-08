{{ config(materialized='table') }}

-- 市区町村境界（municipality）の各年版。
-- まとめる・小島を除く・全市区町村を一括で簡略化する手順は、年ごとに
-- pipelines/administrative_boundary_history.py が行い、ここでは名称をそろえて並べる
SELECT
    year,
    MAKE_DATE(year, 1, 1) AS reference_date,
    lg_code,
    prefecture_code,
    prefecture_name,
    county_name,
    city_name,
    ward_name,
    geometry,
    source_url,
    source_sha256
FROM {{ ref('stg_administrative_boundary_history') }}
ORDER BY year, lg_code, city_name, ward_name
