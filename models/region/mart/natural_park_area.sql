{{ config(materialized='table') }}

-- 1 行 = 1 ポリゴン。国立公園・国定公園・都道府県立自然公園の区別と公園名は
-- 原典に無い。座標は (経度, 緯度) の順で読む (profiles.yml の geometry_always_xy)
SELECT
    prefecture_code,
    {{ prefecture_name_from_code('prefecture_code') }} AS prefecture_name,
    layer_number AS zone_code,
    {{ natural_park_zone_name('layer_number') }} AS zone,
    data_year,
    ST_Area_Spheroid(geometry) / 1e6 AS area_km2,
    geometry
FROM {{ ref('stg_natural_park_area') }}
