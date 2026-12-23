{{ config(tags=['national_forest']) }}

-- 国有林野のステージング。1 行 = 1 ポリゴンで、離れた部分を持つ小班は複数の行になる。
--
-- 区画だけがあり属性の無い小班は、局名称から保護林までが空で、数値の列には 0 が入る。
-- 0 のままだと面積や材積が 0 の小班と区別できないので、局名称の有無で見分けて NULL にする。
-- 林齢も、樹種が空のときの 0 を NULL にする。
SELECT
    A45_001 AS subcompartment_id,
    prefecture_code,
    A45_014 AS city_and_county,
    A45_002 AS regional_office_code,
    {{ national_forest_regional_office_name('A45_002') }} AS regional_office,
    A45_003 AS district_office_code,
    {{ national_forest_district_office_name('A45_002', 'A45_003') }} AS district_office,
    A45_024 AS planning_area,
    A45_013 AS national_forest_name,
    CAST(A45_004 AS INTEGER) AS compartment_number,
    CAST(A45_005 AS INTEGER) AS compartment_branch_number,
    NULLIF(trim(A45_010, '　'), '') AS subcompartment_name,
    CAST(A45_007 AS INTEGER) AS subcompartment_branch_number,
    CASE WHEN A45_008 IS NOT NULL THEN CAST(A45_027 AS DOUBLE) END AS area_ha,
    CASE WHEN A45_008 IS NOT NULL THEN CAST(A45_012 AS INTEGER) END AS timber_volume_m3,
    {{ national_forest_stand_type_name("NULLIF(trim(A45_025, '　'), '')") }} AS stand_type,
    {{ national_forest_function_type_name('A45_026') }} AS function_type,
    {% for n, species, planned, latest in [(1, '015', '016', '017'), (2, '018', '019', '020'), (3, '021', '022', '023')] -%}
    {{ national_forest_species_name('A45_' ~ species) }} AS species_{{ n }},
    CASE WHEN A45_{{ species }} IS NULL THEN NULLIF(CAST(A45_{{ planned }} AS INTEGER), 0) ELSE CAST(A45_{{ planned }} AS INTEGER) END AS planned_stand_age_{{ n }},
    CASE WHEN A45_{{ species }} IS NULL THEN NULLIF(CAST(A45_{{ latest }} AS INTEGER), 0) ELSE CAST(A45_{{ latest }} AS INTEGER) END AS stand_age_{{ n }},
    {% endfor -%}
    {% for n, col in [(1, '028'), (2, '029'), (3, '030'), (4, '031')] -%}
    {{ national_forest_protection_forest_name('A45_' ~ col) }} AS protection_forest_{{ n }},
    {% endfor -%}
    CASE WHEN A45_008 IS NOT NULL THEN A45_032 IS NOT NULL END AS is_protected_forest,
    {{ national_forest_green_corridor_name('A45_033') }} AS green_corridor,
    -- 面だけを取り出して型を揃える（ST_MakeValid が線分や点を含む
    -- GEOMETRYCOLLECTION を返すことがある）
    ST_CollectionExtract(ST_MakeValid(ST_GeomFromWKB(geom)), 3) AS geometry,
    source_path
FROM {{ ref('raw_national_forest') }}
WHERE geom IS NOT NULL
