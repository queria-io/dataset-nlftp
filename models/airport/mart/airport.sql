{{ config(materialized='table') }}

SELECT
    airport_id,
    airport_name,
    municipality_code,
    airport_class_code,
    airport_class,
    service_status,
    owner_code,
    owner,
    manager_code,
    manager,
    designation_status,
    operating_start,
    operating_end,
    regular_flight_code,
    regular_flight,
    runway_lengths_m,
    runway_widths_m,
    geometry,
    reference_point,
    terminal_building_point,
    sf.sha256 AS source_sha256
FROM {{ ref('stg_airport') }} AS t
LEFT JOIN {{ ref('stg_airport_source_file') }} AS sf ON list_contains(sf.paths, t.source_path)
ORDER BY airport_id
