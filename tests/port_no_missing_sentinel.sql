-- 原典は欠測を -9999・9999・-1 で表す。NULL にし損ねると距離や旅客数の集計がずれる。
-- 公開した値に欠測の値が残っていないことを確かめる。
SELECT 'port_flows' AS target, flow_id AS id FROM {{ ref('mart_port_flows') }}
WHERE passenger_capacity < 0
UNION ALL
SELECT 'port_sea_routes', route_id FROM {{ ref('mart_port_sea_routes') }}
WHERE distance_km = 9999 OR passenger_capacity < 0 OR weekly_services < 0
