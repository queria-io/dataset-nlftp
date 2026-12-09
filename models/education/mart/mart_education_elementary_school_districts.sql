{{ config(materialized='table') }}

-- 小学校の通学区域ポリゴン（利用条件がオープンデータ公開の市区町村のみ）
SELECT
    city_code,
    prefecture_code,
    prefecture,
    city_and_county,
    school_code,
    school_name,
    establisher,
    address,
    geometry
FROM {{ ref('stg_elementary_school_district') }}
