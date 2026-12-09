-- 浸水継続時間ランクは 1〜7 の固定のコードリストなので、ラベルに引けないコードは
-- 現れないはず。区分の追加や原典の値の揺れをそのまま公開しないために止める。
SELECT duration_rank, count(*) AS row_count
FROM {{ ref('mart_hazard_flood_duration_areas') }}
WHERE duration_label IS NULL
GROUP BY duration_rank
