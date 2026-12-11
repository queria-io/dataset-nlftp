-- 再利用条件を満たす都道府県だけを収録する。
SELECT DISTINCT z.prefecture_code
FROM {{ ref('mart_hazard_steep_slope_hazard_zones') }} AS z
LEFT JOIN {{ ref('raw_steep_slope_terms') }} AS t
    ON z.prefecture_code = t.prefecture_code
WHERE t.reusable IS DISTINCT FROM TRUE
