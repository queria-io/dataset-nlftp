{{ config(tags=['flood']) }}

-- 家屋倒壊等氾濫想定区域（氾濫流・河岸侵食）のポリゴン
SELECT
    region_code,
    river_code,
    river_name,
    admin_name,
    hazard_class,
    {{ flood_hazard_class_label('hazard_class') }} AS hazard_label,
    xmin,
    ymin,
    xmax,
    ymax,
    geometry
FROM {{ ref('stg_flood_collapse_area') }}
