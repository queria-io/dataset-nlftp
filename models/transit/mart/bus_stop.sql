{{ config(materialized='table') }}

-- バス停留所の位置（ポイント）
-- row_key で located と結び直すので、番号を 1 回だけ振るよう MATERIALIZED にする
WITH stops AS MATERIALIZED (
    SELECT row_number() OVER () AS row_key, *
    FROM {{ ref('stg_bus_stop') }}
),

located AS (
    {{ locate_lg_code('stops') }}
)

SELECT
    {{ row_id('l.lg_code', ['t.stop_name']) }} AS bus_stop_id,
    l.lg_code,
    t.prefecture_code,
    t.stop_name,
    t.operator,
    t.bus_class_codes,
    t.bus_classes,
    t.route_count,
    t.routes,
    t.remarks,
    t.geometry,
    sf.sha256 AS source_sha256
FROM stops AS t
LEFT JOIN located AS l ON t.row_key = l.row_key
LEFT JOIN {{ ref('stg_transit_source_file') }} AS sf ON list_contains(sf.paths, t.source_path)
