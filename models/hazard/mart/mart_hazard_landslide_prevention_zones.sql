{{ config(tags=['landslide_prevention']) }}

-- 地すべり防止区域のポリゴン（商用利用・再配信の条件を確認した都道府県 × 所管省庁）
SELECT
    prefecture_code,
    {{ prefecture_name_from_code('prefecture_code') }} AS prefecture,
    city_code,
    city_and_county,
    zone_name,
    address,
    notice_date,
    notice_number,
    designated_area_ha,
    {{ landslide_prevention_agency_name('competent_agency_code') }}
        AS competent_agency,
    geometry
FROM {{ ref('stg_landslide_prevention_zone') }}
