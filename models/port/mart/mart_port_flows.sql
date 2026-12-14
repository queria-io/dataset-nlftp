{{ config(materialized='table') }}

SELECT
    flow_id,
    origin_prefecture,
    origin_port,
    origin_is_overseas,
    destination_prefecture,
    destination_port,
    destination_is_overseas,
    weekly_passenger_cargo_ship_services,
    weekly_ferry_services,
    weekly_cargo_ship_services,
    weekly_roro_ship_services,
    passenger_capacity,
    capacity_trucks,
    capacity_chassis,
    capacity_trailers,
    capacity_medium_vehicles,
    capacity_passenger_cars,
    capacity_containers,
    capacity_other_tons,
    chemicals_transportable,
    tons_agriculture_fishery,
    tons_forestry,
    tons_minerals,
    tons_metal_machinery,
    tons_chemicals,
    tons_light_industry,
    tons_miscellaneous_industry,
    tons_special,
    tons_unclassified,
    geometry,
    sf.sha256 AS source_sha256
FROM {{ ref('stg_port_flow') }} AS t
LEFT JOIN {{ ref('stg_port_source_file') }} AS sf ON list_contains(sf.paths, t.source_path)
ORDER BY flow_id
