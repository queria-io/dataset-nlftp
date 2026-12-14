{{ config(materialized='table') }}

SELECT
    route_id,
    origin_prefecture,
    origin_port,
    port_of_call_prefecture,
    port_of_call,
    destination_prefecture,
    destination_port,
    ship_type,
    distance_km,
    gross_tonnage,
    capacity_trucks,
    capacity_chassis,
    capacity_trailers,
    capacity_medium_vehicles,
    capacity_passenger_cars,
    capacity_containers,
    capacity_other_tons,
    chemicals_transportable,
    passenger_capacity,
    weekly_services,
    geometry,
    sf.sha256 AS source_sha256
FROM {{ ref('stg_port_sea_route') }} AS t
LEFT JOIN {{ ref('stg_port_source_file') }} AS sf ON list_contains(sf.paths, t.source_path)
ORDER BY route_id
