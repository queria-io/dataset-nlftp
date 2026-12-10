-- 全国の保存地区は 100 件を超えるポリゴンで、行政区域コードを引けない行や
-- ポリゴンでない行があると地図にも結合にも使えない。件数の欠落と合わせて検査する。
SELECT count(*) AS row_count
FROM {{ ref('mart_zoning_historic_districts') }}
HAVING count(*) < 100
    OR count(*) FILTER (
        WHERE geometry IS NULL
            OR ST_GeometryType(geometry) NOT IN ('POLYGON', 'MULTIPOLYGON')
            OR prefecture IS NULL
            OR selected_date IS NULL
            OR area_ha IS NULL
    ) > 0
