{{ config(materialized='table', tags=['lake']) }}

-- 1 行 = 1 湖沼。湖沼の範囲は複数の市区町村・都道府県にまたがることがあるので、
-- 行政区域コードと都道府県コードはリストで持つ
SELECT
    -- 湖沼がまたぐ市区町村のコードを並べ替えてつないだものと湖沼名から作る
    {{ row_id("nullif(array_to_string(list_sort(lg_codes), ','), '')", ['lake_name']) }} AS lake_id,
    record_number,
    lake_name,
    lg_codes,
    list_sort(list_distinct(list_transform(lg_codes, lambda x: x[1:2]))) AS prefecture_codes,
    max_depth_m,
    water_surface_elevation_m,
    -- 原典に面積の属性は無いので、ポリゴンから回転楕円体上の面積を計算する。
    -- 座標は (経度, 緯度) の順で読む (profiles.yml の geometry_always_xy)
    ST_Area_Spheroid(geometry) / 1e6 AS area_km2,
    geometry,
    sf.sha256 AS source_sha256
FROM {{ ref('stg_lake') }} AS t
LEFT JOIN {{ ref('stg_water_source_file') }} AS sf ON list_contains(sf.paths, t.source_path)
