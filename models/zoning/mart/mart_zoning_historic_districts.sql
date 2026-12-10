{{ config(tags=['historic_district']) }}

-- 伝統的建造物群保存地区（市町村が決定した保存地区の範囲）のポリゴン
SELECT
    left(municipality_code, 2) AS prefecture_code,
    {{ prefecture_name_from_code('left(municipality_code, 2)') }} AS prefecture,
    municipality_code AS city_code,
    municipality_name AS city_and_county,
    district_name,
    designation_code,
    {{ historic_district_designation_name('designation_code') }} AS designation,
    district_type,
    address,
    selected_date,
    area_ha,
    heritage_url,
    geometry
FROM {{ ref('stg_historic_district') }}
