{{ config(materialized='table') }}

-- 市町村役場等及び公的集会施設の位置（ポイント）
WITH municipality AS (
    -- 原典に市区町村名の属性が無いので行政区域から補う。政令市は区まで分かれる
    SELECT DISTINCT
        city_code,
        city_and_county,
        ward
    FROM {{ ref('stg_administrative_boundary') }}
)

SELECT
    f.city_code,
    f.prefecture_code,
    f.prefecture,
    m.city_and_county,
    m.ward,
    f.facility_class_code,
    f.facility_class,
    f.facility_name,
    f.address,
    f.geometry,
    sf.sha256 AS source_sha256
FROM {{ ref('stg_public_facility') }} AS f
LEFT JOIN municipality AS m ON f.city_code = m.city_code
LEFT JOIN {{ ref('stg_facility_source_file') }} AS sf ON list_contains(sf.paths, f.source_path)
