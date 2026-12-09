-- 原典の名称には Shift_JIS の 0x5C 文字（十・能・予など）の後ろに円記号が
-- 混ざる。ステージングで取り除いているので、公開テーブルに残っていないことを
-- 検査する。
SELECT specified_rural_area_code
FROM {{ ref('mart_region_specified_rural_areas') }}
WHERE concat_ws('|', subprefecture_name, district_name, city_and_county,
                source_city_and_county, former_city_and_county) LIKE '%¥%'
