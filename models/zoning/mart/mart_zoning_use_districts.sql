-- 用途地域のポリゴン（オープンデータ公開可の市区町村のみ）
SELECT
    city_code,
    prefecture_code,
    prefecture,
    city_and_county,
    zoning_code,
    zoning_name,
    building_coverage_ratio,
    floor_area_ratio,
    geometry
FROM {{ ref('stg_zoning') }}
