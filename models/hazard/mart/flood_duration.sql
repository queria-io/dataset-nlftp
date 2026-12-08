{{ config(tags=['flood']) }}

-- 洪水浸水想定区域（河川単位・想定最大規模の降雨）の浸水継続時間ポリゴン
SELECT
    region_code,
    river_code,
    river_name,
    admin_name,
    duration_rank,
    {{ flood_duration_label('duration_rank') }} AS duration_label,
    xmin,
    ymin,
    xmax,
    ymax,
    geometry
FROM {{ ref('stg_flood_duration') }}
