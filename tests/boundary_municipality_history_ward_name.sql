-- 年によって政令指定都市の区の名前に市の名前が付く版がある（札幌市中央区）。
-- 区の名前だけ（中央区）にそろっていることを検査する。
SELECT year, lg_code, city_name, ward_name
FROM {{ ref('municipality_history') }}
WHERE ward_name IS NOT NULL
  AND starts_with(ward_name, city_name)
