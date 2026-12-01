{{ config(materialized='table') }}

-- バス停留所の位置（ポイント）
SELECT
    prefecture_code,
    stop_name,
    operator,
    bus_class_codes,
    bus_classes,
    route_count,
    routes,
    remarks,
    geometry,
    sf.sha256 AS source_sha256
FROM {{ ref('stg_bus_stop') }} AS t
LEFT JOIN {{ ref('stg_transit_source_file') }} AS sf ON list_contains(sf.paths, t.source_path)
