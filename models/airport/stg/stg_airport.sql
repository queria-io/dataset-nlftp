-- 原典は空港区域の面を部品に分け、同じ空港の部品が C28_000 の枝番（_1, _2 ...）違いで並ぶ。
-- 標点は空港に 1 点なので、標点の ID（C28_101 から「#」を除いたもの）を空港の ID とし、
-- 部品の面を 1 つにまとめる。ターミナルビルも C28_102 の「#」を除いた ID で引く
SELECT
    ltrim(a.C28_101, '#') AS airport_id,
    a.C28_001 AS municipality_code,
    a.C28_003 AS airport_class_code,
    {{ airport_class_name('a.C28_003') }} AS airport_class,
    a.C28_004 AS service_status,
    a.C28_005 AS airport_name,
    a.C28_006 AS owner_code,
    {{ airport_admin_name('a.C28_006') }} AS owner,
    a.C28_007 AS manager_code,
    {{ airport_admin_name('a.C28_007') }} AS manager,
    a.C28_008 AS designation_status,
    a.C28_009 AS operating_start,
    a.C28_010 AS operating_end,
    a.C28_011 AS regular_flight_code,
    {{ airport_regular_flight_name('a.C28_011') }} AS regular_flight,
    CAST(string_split(a.C28_012, ',') AS INTEGER[]) AS runway_lengths_m,
    CAST(string_split(a.C28_013, ',') AS INTEGER[]) AS runway_widths_m,
    ST_Union_Agg(ST_MakeValid(a.geom)) AS geometry,
    any_value(ST_MakeValid(rp.geom)) AS reference_point,
    any_value(ST_MakeValid(tb.geom)) AS terminal_building_point,
    a.source_path
FROM {{ ref('raw_airport') }} AS a
LEFT JOIN {{ ref('raw_airport_reference_point') }} AS rp ON rp.C28_000 = ltrim(a.C28_101, '#')
LEFT JOIN {{ ref('raw_airport_terminal_building') }} AS tb ON tb.C28_000 = ltrim(a.C28_102, '#')
WHERE a.geom IS NOT NULL
GROUP BY ALL
