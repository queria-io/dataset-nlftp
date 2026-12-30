{{ config(materialized='table', tags=['agricultural_area']) }}

-- 1 行 = 原典の 1 図形（離れた部分を持つマルチポリゴンがある）。座標は (経度, 緯度) の順で読む (profiles.yml の geometry_always_xy)
SELECT
    t.prefecture_code,
    {{ prefecture_name_from_code('t.prefecture_code') }} AS prefecture,
    t.layer_number AS zone_code,
    {{ agricultural_area_zone_name('t.layer_number') }} AS zone,
    t.fiscal_year,
    ST_Area_Spheroid(t.geometry) / 1e6 AS area_km2,
    t.geometry,
    sf.sha256 AS source_sha256
FROM {{ ref('stg_agricultural_area') }} AS t
LEFT JOIN {{ ref('stg_landuse_source_file') }} AS sf ON list_contains(sf.paths, t.source_path)
