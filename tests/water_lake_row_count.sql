-- 湖沼は全国版の zip 1 つから作り、2005 年版から更新されていない。
-- .dbf の自前デコードや幾何との突き合わせが崩れると行が欠けても
-- ビルドは通ってしまうので、原典の 556 湖沼が揃っていることを検査する。
SELECT count(*) AS lake_count
FROM {{ ref('mart_water_lakes') }}
HAVING count(*) <> 556
