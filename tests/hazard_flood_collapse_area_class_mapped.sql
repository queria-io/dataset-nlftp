-- 危険区域区分は 1（氾濫流）と 2（河岸侵食）の固定のコードリストなので、
-- ラベルに引けないコードは現れないはず。値の揺れをそのまま公開しないために止める。
SELECT hazard_class, count(*) AS row_count
FROM {{ ref('mart_hazard_flood_collapse_areas') }}
WHERE hazard_label IS NULL
GROUP BY hazard_class
