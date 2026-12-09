-- 区域の属性は原典では区域に属する全ポリゴンに同じ値が入っている。
-- 公開テーブルは区域ごとに 1 行へ集約して代表値を取るので、集約する前の
-- 値が区域の中でそろっていることを確かめる。
SELECT specified_rural_area_code
FROM {{ ref('stg_specified_rural_area') }}
GROUP BY specified_rural_area_code
HAVING count(DISTINCT city_code) > 1
    OR count(DISTINCT prefecture_code) > 1
    OR count(DISTINCT subprefecture_name) > 1
    OR count(DISTINCT district_name) > 1
    OR count(DISTINCT city_and_county) > 1
    OR count(DISTINCT source_city_and_county) > 1
    OR count(DISTINCT former_city_and_county) > 1
