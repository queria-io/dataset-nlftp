-- 年によって政令指定都市の区の名前に市の名前が付く版がある（札幌市中央区）。
-- 区の名前だけ（中央区）にそろっていることを検査する。
SELECT year, city_code, city_and_county, ward
FROM {{ ref('mart_boundary_municipalities_history') }}
WHERE ward IS NOT NULL
  AND starts_with(ward, city_and_county)
