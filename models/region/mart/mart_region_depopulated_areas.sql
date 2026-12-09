{{ config(materialized='table') }}

-- 1 行 = 1 指定区域。原典は区域を島や飛び地ごとのポリゴンに分けて持つので、
-- 過疎IDでまとめて 1 つのマルチポリゴンにする。区域の属性はどのポリゴンにも
-- 同じ値が入っているため any_value で取り出す
SELECT
    depopulated_area_code,
    any_value(city_code) AS city_code,
    prefecture_code,
    {{ prefecture_name_from_code('prefecture_code') }} AS prefecture,
    any_value(subprefecture_name) AS subprefecture_name,
    any_value(district_name) AS district_name,
    any_value(city_and_county) AS city_and_county,
    any_value(former_city_and_county) AS former_city_and_county,
    any_value(category_code) AS category_code,
    {{ depopulated_category_name('any_value(category_code)') }} AS category,
    ST_Union_Agg(geometry) AS geometry
FROM {{ ref('stg_depopulated_area') }}
GROUP BY depopulated_area_code, prefecture_code
