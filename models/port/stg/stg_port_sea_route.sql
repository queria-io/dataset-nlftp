-- 1 行が定期便の航路 1 本。原典の欠測値は距離 9999・旅客数 -9999・就航数 -1 で、NULL にする。
-- 寄港地は無い航路が多く、その場合は NULL
SELECT
    OGC_FID AS route_id,
    S10a_108 AS origin_prefecture,
    S10a_109 AS origin_port,
    S10a_110 AS port_of_call_prefecture,
    S10a_111 AS port_of_call,
    S10a_112 AS destination_prefecture,
    S10a_113 AS destination_port,
    S10a_114 AS ship_type,
    NULLIF(S10a_115, 9999) AS distance_km,
    S10a_116 AS gross_tonnage,
    S10a_117 AS capacity_trucks,
    S10a_118 AS capacity_chassis,
    S10a_119 AS capacity_trailers,
    S10a_120 AS capacity_medium_vehicles,
    S10a_121 AS capacity_passenger_cars,
    S10a_122 AS capacity_containers,
    S10a_123 AS capacity_other_tons,
    CASE S10a_124 WHEN '○' THEN TRUE WHEN '×' THEN FALSE END AS chemicals_transportable,
    NULLIF(S10a_125, -9999) AS passenger_capacity,
    NULLIF(S10a_126, -1) AS weekly_services,
    ST_MakeValid(geom) AS geometry,
    source_path
FROM {{ ref('raw_port_sea_route') }}
