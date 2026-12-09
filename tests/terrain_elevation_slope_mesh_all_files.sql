-- 標高・傾斜度メッシュは 1 次メッシュ単位の zip 176 ファイルから作る。変換済みの
-- parquet はスキップされるため、一部しか落ちていない状態でも行数が減るだけで
-- ビルドは通ってしまう。取得したファイルが 176 そろっていることを検査する
SELECT count(*) AS file_count
FROM {{ ref('mart_terrain_source_file') }}
HAVING count(*) <> 176
