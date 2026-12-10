-- 自然公園地域は都道府県単位の zip 46 ファイル（岡山県を除く）から作る。変換済み
-- parquet はスキップされるため、一部の県しか落ちていない状態でも行数が減るだけで
-- ビルドは通ってしまう。公園区域全体の層に 46 都道府県が揃っていることと、
-- 利用条件で除いた岡山県（33）が混ざっていないことを検査する。
SELECT count(DISTINCT prefecture_code) AS prefecture_count
FROM {{ ref('mart_region_natural_park_areas') }}
WHERE zone_code = 11
HAVING count(DISTINCT prefecture_code) <> 46
    OR count(DISTINCT prefecture_code) FILTER (WHERE prefecture_code = '33') > 0
