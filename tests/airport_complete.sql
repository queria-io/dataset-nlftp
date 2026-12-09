-- 空港は全国版の zip 1 つから作り、2021 年版から更新されていない。
-- 標点・ターミナルビルの結び付きや調査内容の展開が崩れても行が欠けるだけで
-- ビルドは通ってしまうので、原典から作った件数（空港 97・空港と年の組 3,945）を検査する。
-- 原典の空港の面は 108 部品で、標点ごとにまとめて 97 空港になる。
SELECT 'airport' AS target, count(*) AS n FROM {{ ref('mart_airport_airports') }} HAVING count(*) <> 97
UNION ALL
SELECT 'airport_traffic', count(*) FROM {{ ref('mart_airport_traffic_by_airport_annual') }} HAVING count(*) <> 3945
