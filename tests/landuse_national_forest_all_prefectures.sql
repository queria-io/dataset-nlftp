-- 国有林野は都道府県単位の zip 47 ファイルから作る。変換済み parquet はスキップされるため、
-- 一部の県しか落ちていない状態でも行数が減るだけでビルドは通ってしまう。
-- 47 都道府県が揃っていることと、すべての行に取得元のファイルが付いていることを検査する。
SELECT count(DISTINCT prefecture) AS prefecture_count
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
HAVING count(DISTINCT prefecture) <> 47
    OR count(*) FILTER (WHERE source_sha256 IS NULL) > 0
