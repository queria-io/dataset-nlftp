-- 農業地域は都道府県単位の zip 46 ファイル（岡山県を除く）から作る。変換済み parquet は
-- スキップされるため、一部の県しか落ちていない状態でも行数が減るだけでビルドは通ってしまう。
-- どちらの層にも 46 都道府県が揃っていること、利用条件で除いた岡山県（33）が
-- 混ざっていないこと、すべての行に取得元のファイルが付いていることを検査する。
SELECT z.zone_code, count(DISTINCT t.prefecture_code) AS prefecture_count
FROM (VALUES (5), (6)) AS z (zone_code)
LEFT JOIN {{ ref('mart_landuse_agricultural_areas') }} AS t ON t.zone_code = z.zone_code
GROUP BY z.zone_code
HAVING count(DISTINCT t.prefecture_code) <> 46
    OR count(*) FILTER (WHERE t.prefecture_code = '33' OR t.source_sha256 IS NULL) > 0
