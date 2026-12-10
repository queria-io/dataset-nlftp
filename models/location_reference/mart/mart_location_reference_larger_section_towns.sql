{{ config(materialized='table', tags=['isj']) }}

-- 原典の市区町村コードは 5 桁なので、ABR の市区町村マスタで 6 桁の local_government_code にする
WITH cities AS (
    SELECT lg_code, LEFT(lg_code, 5) AS city_code
    FROM {{ ref('stg_mt_city') }}
    WHERE ablt_date IS NULL
)
SELECT
    c.lg_code AS local_government_code,
    o.prefecture_code,
    o.prefecture,
    o.city_and_county,
    o.larger_section_town_and_chome_code,
    o.larger_section_town_and_chome,
    o.larger_section_town_and_chome_class_code,
    o.source_material_code,
    o.latitude,
    o.longitude,
    ST_Point(o.longitude, o.latitude) AS geometry
FROM {{ ref('stg_oaza') }} o
LEFT JOIN cities c ON c.city_code = o.city_code
ORDER BY c.lg_code, o.larger_section_town_and_chome_code
