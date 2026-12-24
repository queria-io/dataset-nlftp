{{ config(materialized='table', tags=['national_forest']) }}

-- 1 行 = 1 小班。原典は離れた部分ごとに行を分け、小班全体の面積と材積を各行に繰り返す。
-- そのままでは合計が重複するので、同じ小班のポリゴンを 1 つにまとめる。
-- 属性は同じ小班の行ですべて一致する（tests で、属性のある行の subcompartment_id の一意を確かめる）
SELECT
    subcompartment_id,
    prefecture_code,
    {{ prefecture_name_from_code('prefecture_code') }} AS prefecture,
    city_and_county,
    regional_office_code,
    regional_office,
    district_office_code,
    district_office,
    planning_area,
    national_forest_name,
    compartment_number,
    compartment_branch_number,
    subcompartment_name,
    subcompartment_branch_number,
    area_ha,
    timber_volume_m3,
    stand_type,
    function_type,
    species_1,
    planned_stand_age_1,
    stand_age_1,
    species_2,
    planned_stand_age_2,
    stand_age_2,
    species_3,
    planned_stand_age_3,
    stand_age_3,
    protection_forest_1,
    protection_forest_2,
    protection_forest_3,
    protection_forest_4,
    is_protected_forest,
    green_corridor,
    ST_Union_Agg(geometry) AS geometry,
    sf.sha256 AS source_sha256
FROM {{ ref('stg_national_forest') }} AS t
LEFT JOIN {{ ref('stg_landuse_source_file') }} AS sf ON list_contains(sf.paths, t.source_path)
GROUP BY ALL
