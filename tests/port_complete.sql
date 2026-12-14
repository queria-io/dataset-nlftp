-- 港湾間流通量・海上経路は全国版の zip 1 つから作り、2016 年度版から更新されていない。
-- 展開が崩れても行が欠けるだけでビルドは通ってしまうので、原典から作った件数
-- （港湾間 11,085・海上経路 496・品種別の行 46,143）を検査する。
-- 品種別の流通量の合計が大分類の合計と一致することも確かめる（原典は全行で一致）。
SELECT 'port_flows' AS target, count(*) AS n FROM {{ ref('mart_port_flows') }} HAVING count(*) <> 11085
UNION ALL
SELECT 'port_sea_routes', count(*) FROM {{ ref('mart_port_sea_routes') }} HAVING count(*) <> 496
UNION ALL
SELECT 'port_flows_by_category', count(*) FROM {{ ref('mart_port_flows_by_category') }} HAVING count(*) <> 46143
UNION ALL
SELECT 'port_category_total', (SELECT sum(tons) FROM {{ ref('mart_port_flows_by_category') }})
FROM {{ ref('mart_port_flows') }}
HAVING (SELECT sum(tons) FROM {{ ref('mart_port_flows_by_category') }})
    <> sum(tons_agriculture_fishery + tons_forestry + tons_minerals + tons_metal_machinery + tons_chemicals
        + tons_light_industry + tons_miscellaneous_industry + tons_special + tons_unclassified)
